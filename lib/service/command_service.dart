import 'time_service.dart';
import 'location_service.dart';
import 'weather_service.dart';
import 'keyword.dart';

class CommandService {
  final TimeService _timeService = TimeService();
  final LocationService _locationService = LocationService();
  final WeatherService _weatherService = WeatherService();

  Future<String> generateResponse(String userInput) async {
    String text = userInput.toLowerCase().trim();

    if (text.isEmpty) {
      return "Suara tidak terdengar, silakan ketuk layar lagi.";
    }

    List<String> responses = [];

    if (Keywords.weather.any((Keyword) => text.contains(Keyword))) {
      String cityDistrict = text
          .replaceAll("cuaca", "")
          .replaceAll("di", "")
          .replaceAll("sekarang", "")
          .replaceAll("hari ini", "")
          .replaceAll("bagaimana", "")
          .replaceAll("gimana", "")
          .trim();

      if (cityDistrict.isEmpty) {
        responses.add(await _weatherService.getWeatherInfo());
      } else {
        responses.add(
          await _weatherService.getWeatherByCityDistrict(cityDistrict),
        );
      }
    }

    bool askLocation = Keywords.location.any(
      (keyword) => text.contains(keyword),
    );
    bool askRoad = Keywords.road.any((keyword) => text.contains(keyword));
    bool askBuilding = Keywords.building.any(
      (keyword) => text.contains(keyword),
    );

    if (askLocation || askRoad || askBuilding) {
      Map<String, String> dataLokasi = await _locationService.getCityName();

      if (dataLokasi.containsKey(Error)) {
        responses.add(dataLokasi['Error']!);
      } else {
        if (askLocation) {
          responses.add(dataLokasi['full']!);
        }
        if (askRoad) {
          String namaJalan = dataLokasi['road'] ?? "Null";
          if (namaJalan.isEmpty || namaJalan == "Null") {
            responses.add("Maaf, nama jalan di lokasi ini belum terpetakan.");
          } else {
            String lowerNamaJalan = namaJalan.toLowerCase();
            bool sudahAdaJenisJalan =
                lowerNamaJalan.startsWith("Jalan ") ||
                lowerNamaJalan.startsWith("jl.") ||
                lowerNamaJalan.startsWith("jl ") ||
                lowerNamaJalan.startsWith("gang ") ||
                lowerNamaJalan.startsWith("gg.") ||
                lowerNamaJalan.startsWith("gg ");

            responses.add(
              sudahAdaJenisJalan
                  ? "Anda berada di $namaJalan."
                  : "Anda berada di Jalan $namaJalan.",
            );
          }
        }
        if (askBuilding) {
          String bangunan = dataLokasi['building'] ?? "Null";
          if (bangunan.isEmpty || bangunan == "Null") {
            responses.add(
              "Maaf, tidak ada bangunan spesifik yang terdeteksi di dekat Anda.",
            );
          } else {
            responses.add("Anda berada di dekat atau di dalam area $bangunan.");
          }
        }
      }
    }
    if (Keywords.date.any((keyword) => text.contains(keyword))) {
      responses.add(_timeService.getCurrentDate(userInput: text));
    }

    if (Keywords.time.any((keyword) => text.contains(keyword))) {
      responses.add(_timeService.getCurrentTime());
    }

    if (text.contains("perintah") ||
        text.contains("bantuan") ||
        text.contains("apa saja") ||
        text.contains("informasi apa") ||
        text.contains("bisa apa") ||
        text.contains("tanya apa")) {
      return "Anda bisa menanyakan informasi umum seperti hari, tanggal, jam, cuaca, dan lokasi Anda saat ini.";
    }

    if (responses.isEmpty) {
      return 'Maaf, saya tidak mengerti perintah "$text".';
    } else {
      return responses.join(". ");
    }
  }
}
