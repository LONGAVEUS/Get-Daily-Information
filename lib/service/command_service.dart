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

    if (Keywords.weather.any((keyword) => text.contains(keyword))) {
      String weatherInfo = await _weatherService.getWeatherInfo();
      return weatherInfo;
    }

    else if (Keywords.road.any((keyword) => text.contains(keyword))) {
      Map<String, String> dataLokasi = await _locationService.getCityName();

      if (dataLokasi.containsKey('error')) {
        return dataLokasi['error']!;
      }

      String namaJalan = dataLokasi['road'] ?? "";
      if (namaJalan.isEmpty) {
        return "Maaf, nama jalan di lokasi ini belum terpetakan.";
      }

      String lowerJalan = namaJalan.toLowerCase();
      bool sudahAdaJenisJalan = lowerJalan.startsWith("jalan ") ||
          lowerJalan.startsWith("jl.") ||
          lowerJalan.startsWith("jl ") ||
          lowerJalan.startsWith("gang ") ||
          lowerJalan.startsWith("gg.") ||
          lowerJalan.startsWith("gg ");

      return sudahAdaJenisJalan
          ? "Anda berada di $namaJalan."
          : "Anda berada di Jalan $namaJalan.";
    }

    else if (Keywords.building.any((keyword) => text.contains(keyword))) {
      Map<String, String> dataLokasi = await _locationService.getCityName();

      if (dataLokasi.containsKey('error')) {
        return dataLokasi['error']!;
      }

      String bangunanTerdekat = dataLokasi['building'] ?? "";
      if (bangunanTerdekat.isEmpty) {
        return "Maaf, tidak ada bangunan yang terdeteksi di dekat Anda.";
      }

      return "Anda berada di dekat atau di dalam area $bangunanTerdekat.";
    }

    else if (Keywords.location.any((keyword) => text.contains(keyword))) {
      Map<String, String> dataLokasi = await _locationService.getCityName();

      if (dataLokasi.containsKey('error')) {
        return dataLokasi['error']!;
      }

      return dataLokasi['full']!;
    }

    else if (Keywords.time.any((keyword) => text.contains(keyword))) {
      return _timeService.getCurrentTime();
    }

    else if (Keywords.date.any((keyword) => text.contains(keyword))) {
      return _timeService.getCurrentDate();
    }

    else if (text.contains("perintah") ||
        text.contains("bantuan") ||
        text.contains("apa saja") ||
        text.contains("informasi apa") ||
        text.contains("bisa apa") ||
        text.contains("tanya apa")) {
      return "Anda bisa menanyakan informasi umum seperti hari, tanggal, jam, cuaca, dan lokasi Anda saat ini.";
    }

    else {
      return 'Maaf, saya tidak mengerti perintah "$text".';
    }
  }
}