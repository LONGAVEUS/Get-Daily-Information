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

    final bool askWeather = _hasKeyword(text, Keywords.weather);

    if (askWeather) {
      final String cityDistrict = _extractWeatherLocation(text);

      if (cityDistrict.isEmpty) {
        responses.add(await _weatherService.getWeatherInfo(userInput: text));
      } else {
        responses.add(
          await _weatherService.getWeatherByCityDistrict(
            cityDistrict,
            userInput: text,
          ),
        );
      }
    }

    bool askLocation = _hasKeyword(text, Keywords.location);
    bool askRoad =
        _hasKeyword(text, Keywords.road) &&
        !(askWeather &&
            text.contains("di jalan") &&
            !text.contains("jalan apa") &&
            !text.contains("nama jalan"));
    bool askBuilding = _hasKeyword(text, Keywords.building);

    if (askLocation || askRoad || askBuilding) {
      Map<String, String> dataLokasi = await _locationService.getCityName();

      if (dataLokasi.containsKey('error')) {
        responses.add(dataLokasi['error']!);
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
                lowerNamaJalan.startsWith("jalan ") ||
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
    if (_hasKeyword(text, Keywords.date) || _hasYearNumber(text)) {
      responses.add(_timeService.getCurrentDate(userInput: text));
    }

    if (_hasKeyword(text, Keywords.time)) {
      responses.add(_timeService.getCurrentTime(userInput: text));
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
      return responses.join(' ');
    }
  }

  String _extractWeatherLocation(String text) {
    final String cleaned = text
        .replaceAll('keadaan langit', ' ')
        .replaceAll('?', '')
        .replaceAll(',', '')
        .replaceAll('.', '')
        .replaceAll("'", '');

    final List<String> words = cleaned.split(' ');
    final List<String> cityWords = [];

    for (final String word in words) {
      final bool isIgnored =
          Keywords.weather.contains(word) ||
          Keywords.weatherIgnoreWords.contains(word);

      if (word.isNotEmpty && !isIgnored) {
        cityWords.add(word);
      }
    }

    return cityWords.join(' ');
  }

  bool _hasKeyword(String text, List<String> keywords) {
    final String cleaned = text
        .replaceAll('?', ' ')
        .replaceAll(',', ' ')
        .replaceAll('.', ' ');

    final String normalized = cleaned
        .split(' ')
        .where((word) => word.isNotEmpty)
        .join(' ');

    final String paddedText = ' $normalized ';

    return keywords.any((keyword) => paddedText.contains(' $keyword '));
  }

  bool _hasYearNumber(String text) {
    final String cleaned = text
        .replaceAll('?', ' ')
        .replaceAll(',', ' ')
        .replaceAll('.', ' ');

    for (final String word in cleaned.split(' ')) {
      final int? number = int.tryParse(word);
      if (number != null && number >= 1900 && number <= 2100) {
        return true;
      }
    }

    return false;
  }
}
