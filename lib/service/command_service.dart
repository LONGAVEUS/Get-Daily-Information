import 'time_service.dart';
import 'location_service.dart';
import 'weather_service.dart';
import 'keyword.dart';

class CommandService {
  final TimeService _timeService = TimeService();
  final LocationService _locationService = LocationService();
  final WeatherService _weatherService = WeatherService();

  Future<String> generateResponse(String userInput) async {
    final String text = userInput.toLowerCase().trim();

    if (text.isEmpty) {
      return "Suara tidak terdengar, silakan ketuk layar lagi.";
    }

    if (text.contains("perintah") ||
        text.contains("bantuan") ||
        text.contains("apa saja") ||
        text.contains("informasi apa") ||
        text.contains("bisa apa") ||
        text.contains("tanya apa")) {
      if (_hasKeyword(text, Keywords.outOfScopeLocation)) {
        return "Maaf, saya hanya bisa membaca lokasi Anda saat ini, bukan daftar tempat di sekitar atau jarak ke lokasi lain.";
      }
      return "Anda bisa menanyakan informasi umum seperti hari, tanggal, jam, cuaca, dan lokasi Anda saat ini.";
    }

    if (_hasKeyword(text, Keywords.outOfScopeLocation)) {
      return "Maaf, saya hanya bisa membaca lokasi Anda saat ini, bukan daftar tempat di sekitar atau jarak ke lokasi lain.";
    }

    final List<String> responses = [];

    final bool askWeather = _hasKeyword(text, Keywords.weather);
    final bool askDate =
        _hasKeyword(text, Keywords.date) || _hasYearNumber(text);
    final bool askTime = _hasKeyword(text, Keywords.time);
    final bool askOtherFeature = askWeather || askDate || askTime;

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

    final bool askRoad =
        _hasKeyword(text, Keywords.road) &&
        !(askWeather &&
            text.contains("di jalan") &&
            !text.contains("jalan apa") &&
            !text.contains("nama jalan"));

    final bool askBuilding =
        _hasKeyword(text, Keywords.building) ||
        (!askOtherFeature && _hasKeyword(text, Keywords.locationBuildingHints));

    final bool askLocationKeyword =
        _hasKeyword(text, Keywords.location) ||
        (!askOtherFeature &&
            _hasKeyword(text, const [
              "apakah ini",
              "ini wilayah",
              "ini daerah",
              "ini area",
              "saya berada",
              "aku berada",
            ]));

    final bool askExplicitLocation = _hasKeyword(text, const [
      "lokasi",
      "dimana",
      "di mana",
      "posisi",
      "alamat",
      "tempat",
    ]);

    final bool askLocation = (askRoad || askBuilding)
        ? askExplicitLocation
        : askLocationKeyword;

    if (askLocation || askRoad || askBuilding) {
      final Map<String, String> dataLokasi = await _locationService
          .getCityName();

      if (dataLokasi.containsKey('error')) {
        responses.add(dataLokasi['error']!);
      } else {
        final bool pertanyaanTerbukaLokasi = _hasKeyword(text, const [
          "mana",
          "dimana",
          "di mana",
          "apa",
          "atau",
          "sebutkan",
          "tunjukkan",
        ]);

        final String tebakanLokasi = _extractLocationGuess(text);
        final bool modeYaTidakLokasi =
            !askOtherFeature &&
            !pertanyaanTerbukaLokasi &&
            tebakanLokasi.isNotEmpty;

        if (askLocation) {
          final String fullLokasi = dataLokasi['full']!;
          if (modeYaTidakLokasi) {
            final String sumberWilayah = dataLokasi['rawAddress'] ?? fullLokasi;
            final bool cocok = _mengandungFrasa(sumberWilayah, tebakanLokasi);
            responses.add(cocok ? "Ya, $fullLokasi" : "Tidak, $fullLokasi");
          } else {
            responses.add(fullLokasi);
          }
        }

        if (askRoad) {
          final String namaJalan = dataLokasi['road'] ?? "Null";
          if (namaJalan.isEmpty || namaJalan == "Null") {
            responses.add("Maaf, nama jalan di lokasi ini belum terpetakan.");
          } else {
            final String lowerNamaJalan = namaJalan.toLowerCase();
            final bool sudahAdaJenisJalan =
                lowerNamaJalan.startsWith("jalan ") ||
                lowerNamaJalan.startsWith("jl.") ||
                lowerNamaJalan.startsWith("jl ") ||
                lowerNamaJalan.startsWith("gang ") ||
                lowerNamaJalan.startsWith("gg.") ||
                lowerNamaJalan.startsWith("gg ");

            final String kalimatJalan = sudahAdaJenisJalan
                ? "Anda berada di $namaJalan."
                : "Anda berada di Jalan $namaJalan.";

            if (modeYaTidakLokasi) {
              final bool cocok = _mengandungFrasa(namaJalan, tebakanLokasi);
              responses.add(
                cocok ? "Ya, $kalimatJalan" : "Tidak, $kalimatJalan",
              );
            } else {
              responses.add(kalimatJalan);
            }
          }
        }

        if (askBuilding) {
          final String bangunan = dataLokasi['building'] ?? "Null";
          if (bangunan.isEmpty || bangunan == "Null") {
            if (modeYaTidakLokasi) {
              final String fullLokasi = dataLokasi['full']!;
              final String sumber = dataLokasi['rawAddress'] ?? fullLokasi;
              final bool cocok = _mengandungFrasa(sumber, tebakanLokasi);
              responses.add(cocok ? "Ya, $fullLokasi" : "Tidak, $fullLokasi");
            } else {
              responses.add(
                "Maaf, tidak ada bangunan spesifik yang terdeteksi di dekat Anda.",
              );
            }
          } else {
            final String kalimatBangunan =
                "Anda berada di dekat atau di dalam area $bangunan.";
            if (modeYaTidakLokasi) {
              final String sumberBangunan =
                  "$bangunan ${dataLokasi['area'] ?? ''}";
              final bool cocok = _mengandungFrasa(
                sumberBangunan,
                tebakanLokasi,
              );
              responses.add(
                cocok ? "Ya, $kalimatBangunan" : "Tidak, $kalimatBangunan",
              );
            } else {
              responses.add(kalimatBangunan);
            }
          }
        }
      }
    }

    if (askDate) {
      responses.add(_timeService.getCurrentDate(userInput: text));
    }

    if (askTime) {
      responses.add(_timeService.getCurrentTime(userInput: text));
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

  String _extractLocationGuess(String text) {
    final String normalized = _normalisasiLokasi(text);
    final List<String> words = normalized.split(' ');
    final List<String> placeWords = [];

    for (final String word in words) {
      if (word.isNotEmpty && !Keywords.locationIgnoreWords.contains(word)) {
        placeWords.add(word);
      }
    }

    return _bersihkanAwalanWilayah(placeWords.join(' '));
  }

  String _normalisasiLokasi(String text) {
    final String cleaned = text
        .toLowerCase()
        .replaceAll('?', ' ')
        .replaceAll(',', ' ')
        .replaceAll('.', ' ')
        .replaceAll("'", '');

    String padded =
        ' ${cleaned.split(' ').where((w) => w.isNotEmpty).join(' ')} ';

    Keywords.locationAliases.forEach((alias, namaResmi) {
      padded = padded.replaceAll(' $alias ', ' $namaResmi ');
    });

    return padded.trim();
  }

  String _bersihkanAwalanWilayah(String nama) {
    const List<String> awalan = [
      'kota ',
      'kabupaten ',
      'kecamatan ',
      'kelurahan ',
      'provinsi ',
    ];

    for (final String prefix in awalan) {
      if (nama.startsWith(prefix)) {
        return nama.substring(prefix.length).trim();
      }
    }

    return nama;
  }

  bool _mengandungFrasa(String sumber, String target) {
    final String sumberBersih = _normalisasiLokasi(sumber);
    final String targetBersih = _normalisasiLokasi(target);

    if (targetBersih.isEmpty) {
      return false;
    }

    if (' $sumberBersih '.contains(' $targetBersih ')) {
      return true;
    }
    final String sumberTanpaSpasi = sumberBersih.replaceAll(' ', '');
    final String targetTanpaSpasi = targetBersih.replaceAll(' ', '');

    return targetTanpaSpasi.length >= 5 &&
        sumberTanpaSpasi.contains(targetTanpaSpasi);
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
