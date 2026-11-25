import 'time_service.dart';
import 'location_service.dart';
import 'weather_service.dart';
import 'keyword.dart';

class CommandService {
  final TimeService _timeService = TimeService();
  final LocationService _locationService = LocationService();
  final WeatherService _weatherService = WeatherService();

  Future<String> generateResponse(String userInput) async {
    String text = userInput.toLowerCase();

    if (Keywords.weather.any((keyword) => text.contains(keyword))) {
      String weatherInfo = await _weatherService.getWeatherInfo();
      return weatherInfo;
    }

    else if (Keywords.location.any((keyword) => text.contains(keyword))) {
      Map<String, String> dataLokasi = await _locationService.getCityName();
      
      if (dataLokasi.containsKey('error')) {
        return dataLokasi['error']!;
      }
      
      return dataLokasi['full']!;    
    }

    else if (Keywords.road.any((keyword) => text.contains(keyword))) {
      Map<String, String> dataLokasi = await _locationService.getCityName();
      String namaJalan = dataLokasi['road'] ?? "yang belum terpetakan namanya";
      return "Anda berada di jalan $namaJalan";
    }

    else if (Keywords.building.any((keyword) => text.contains(keyword))) {
      Map<String, String> dataLokasi = await _locationService.getCityName();
      String bangunanTerdekat = dataLokasi['building'] ?? "yang belum terpetakan namanya";
      return "Anda Berada di Gedung $bangunanTerdekat";
    }

    else if (Keywords.date.any((keyword) => text.contains(keyword))) {
      return _timeService.getCurrentDate();
    }

    else if (Keywords.time.any((keyword) => text.contains(keyword))) {
      return _timeService.getCurrentTime();
    }
  
    else if (text.contains("perintah") || text.contains("bantuan") || text.contains("apa saja") 
        || text.contains("informasi apa") || text.contains("bisa apa") || text.contains("tanya apa")) {
      return "Anda bisa menanyakan informasi umum seperti hari, tanggal, jam, cuaca, dan lokasi Anda saat ini.";
    }
    
    else if (text.trim().isEmpty) {
      return "Suara tidak terdengar, silakan ketuk layar lagi.";
    } 

    else {
      return 'Maaf, saya tidak mengerti perintah "$text".';
    }
  }
}