import 'package:http/http.dart' as http;
import 'dart:convert';
import 'location_service.dart';

class WeatherService {
  final LocationService _locationService = LocationService();

  Future<String> getWeatherInfo() async {
    try {
      var position = await _locationService.getCurrentPosition();
      return await _fetchWeatherData(
        position.latitude,
        position.longitude,
        'lokasi Anda',
      );
    } catch (e) {
      return 'Gagal mengambil lokasi. Pastikan GPS aktif.';
    }
  }

  Future<String> getWeatherByCityDistrict(String cityDistrict) async {
    var coordinates = await _locationService.getCoordinatesByCityDistrict(
      cityDistrict,
    );

    if (coordinates == null) {
      return "Maaf, saya tidak menemukan daerah bernama '$cityDistrict' di peta Indonesia.";
    }

    return await _fetchWeatherData(
      coordinates['lat']!,
      coordinates['lon']!,
      cityDistrict,
    );
  }

  Future<String> _fetchWeatherData(
    double lat,
    double lon,
    String locationName,
  ) async {
    try {
      final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true',
      );

      final response = await http.get(url).timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final weather = data['current_weather'];

        double temp = weather['temperature'];
        int code = weather['weathercode'];
        String condition = _translateWeatherCode(code);

        return "Cuaca di $locationName saat ini $condition dengan suhu ${temp.toStringAsFixed(1)}°C.";
      }
      return "Gagal mengambil data cuaca dari server.";
    } catch (e) {
      print('=== ERROR CUACA ASLI: $e ==='); 
      return "Terjadi kesalahan saat menghubungi server cuaca.";
    }
  }

  String _cekJawabanYaTidak(String userInput, int code, double temp) {
    String text = userInput.toLowerCase();

    bool pertanyaanTerbuka =
        text.contains("bagaimana") ||
        text.contains("gimana") ||
        text.contains("berapa") ||
        text.contains("atau");

    if (pertanyaanTerbuka) {
      return "";
    }

    if (text.contains("hujan") ||
        text.contains("gerimis") ||
        text.contains("badai")) {
      bool sedangHujan =
          (code >= 51 && code <= 67) ||
          (code >= 80 && code <= 82) ||
          (code >= 95 && code <= 99);
      return sedangHujan ? "Ya, " : "Tidak, ";
    }

    if (text.contains("cerah")) {
      bool sedangCerah = (code == 0 || code == 1);
      return sedangCerah ? "Ya, " : "Tidak, ";
    }

    if (text.contains("mendung") || text.contains("berawan")) {
      bool sedangMendung = (code == 2 || code == 3);
      return sedangMendung ? "Ya, " : "Tidak, ";
    }

    if (text.contains("kabut")) {
      return (code == 45) ? "Ya, " : "Tidak, ";
    }

    if (text.contains("panas")) {
      return (temp >= 30.0) ? "Ya, " : "Tidak, ";
    }

    if (text.contains("dingin")) {
      return (temp <= 24.0) ? "Ya, " : "Tidak, ";
    }

    return "";
  }

  String _translateWeatherCode(int code) {
    switch (code) {
      case 0:
        return "Cerah";
      case 1:
        return "Cerah Berawan";
      case 2:
        return "Berawan";
      case 3:
        return "Mendung";
      case 45:
        return "Berkabut";
      case 51:
      case 53:
      case 55:
        return "Gerimis";
      case 56:
      case 57:
        return "Hujan Beku";
      case 61:
        return "Hujan Ringan";
      case 63:
        return "Hujan";
      case 65:
        return "Hujan Lebat";
      case 66:
      case 67:
        return "Hujan Beku";
      case 71:
        return "Salju Ringan";
      case 73:
        return "Salju";
      case 75:
        return "Salju Lebat";
      case 77:
        return "Butiran Salju";
      case 80:
        return "Hujan Sesaat";
      case 81:
      case 82:
        return "Hujan Deras";
      case 85:
      case 86:
        return "Hujan Salju";
      case 95:
      case 96:
      case 97:
      case 99:
        return "Badai Petir";
      default:
        return "Cuaca tidak diketahui";
    }
  }
}
