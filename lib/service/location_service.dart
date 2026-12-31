import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'custom_location.dart';
import 'package:flutter/foundation.dart';

class LocationService {
  Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Izin Akses Lokasi di Tolak Oleh Pengguna.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Izin Akses Lokasi di Tolak Secara Permanen, Aplikasi Tidak Dapat Mengakses Lokasi.',
      );
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<Map<String, String>> getCityName() async {
    try {
      Position position = await getCurrentPosition();

      for (final loc in CustomLocations.list) {
        double jarak = Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          loc.latitude,
          loc.longitude,
        );

        if (jarak <= loc.radiusMeter) {
          return {
            'road': loc.road,
            'building': loc.building,
            'area': loc.area,
            'full': loc.full,
            'rawAddress': '${loc.road} ${loc.building} ${loc.area} ${loc.full}',
          };
        }
      }

      final url = Uri.https('nominatim.openstreetmap.org', '/reverse', {
        'format': 'json',
        'lat': position.latitude.toString(),
        'lon': position.longitude.toString(),
        'zoom': '18',
        'addressdetails': '1',
      });

      final response = await http
          .get(url, headers: {'User-Agent': 'NetraApp/1.0'})
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['address'] != null) {
          final address = data['address'];

          String namaJalan = (address['road'] ?? address['pedestrian'] ?? "")
              .toString()
              .trim();
          String bangunan =
              (address['building'] ??
                      address['amenity'] ??
                      address['tourism'] ??
                      "")
                  .toString()
                  .trim();
          String daerah =
              (address['neighbourhood'] ??
                      address['village'] ??
                      address['suburb'] ??
                      address['city_district'] ??
                      address['city'] ??
                      address['town'] ??
                      "")
                  .toString()
                  .trim();

          List<String> bagianLokasi = [];
          if (namaJalan.isNotEmpty) {
            bagianLokasi.add(namaJalan);
          }
          if (bangunan.isNotEmpty) {
            bagianLokasi.add("dekat atau di dalam area $bangunan");
          }
          if (daerah.isNotEmpty) {
            bagianLokasi.add("wilayah $daerah");
          }

          String fullLocation = bagianLokasi.isEmpty
              ? "Maaf, detail lokasi Anda belum terpetakan."
              : "Anda saat ini berada di ${bagianLokasi.join(', ')}.";

          final List<String> semuaAlamat = [
            namaJalan,
            bangunan,
            (address['neighbourhood'] ?? '').toString().trim(),
            (address['village'] ?? '').toString().trim(),
            (address['suburb'] ?? '').toString().trim(),
            (address['city_district'] ?? '').toString().trim(),
            (address['city'] ?? '').toString().trim(),
            (address['town'] ?? '').toString().trim(),
            (address['county'] ?? '').toString().trim(),
            (address['state'] ?? '').toString().trim(),
          ].where((item) => item.isNotEmpty).toList();

          return {
            'road': namaJalan,
            'building': bangunan,
            'area': daerah,
            'full': fullLocation,
            'rawAddress': semuaAlamat.join(' '),
          };
        } else {
          return {'error': 'Detail lokasi tidak ditemukan di peta.'};
        }
      } else {
        return {'error': 'Gagal terhubung ke server peta.'};
      }
    } catch (e) {
      debugPrint('=== ERROR LOKASI: $e ===');
      return {
        'error': 'Gagal mengambil lokasi, pastikan GPS dan Internet aktif.',
      };
    }
  }

  Future<Map<String, double>?> getCoordinatesByCityDistrict(
    String cityDistrict,
  ) async {
    final String target = _bersihkanAwalanWilayah(
      cityDistrict.trim().toLowerCase(),
    );

    if (target.length < 3) {
      return null;
    }

    if (CustomLocations.weatherLocations.containsKey(target)) {
      return CustomLocations.weatherLocations[target];
    }

    try {
      final url = Uri.https('nominatim.openstreetmap.org', '/search', {
        'format': 'json',
        'q': '$cityDistrict, Indonesia',
        'limit': '5',
        'countrycodes': 'id',
        'addressdetails': '1',
      });

      final response = await http
          .get(url, headers: {'User-Agent': 'NetraApp/1.0'})
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        return null;
      }

      final data = json.decode(response.body);
      if (data is! List || data.isEmpty) {
        return null;
      }

      const List<String> validClasses = ['boundary', 'place', 'landuse'];
      const List<String> validTypes = [
        'administrative',
        'state',
        'county',
        'municipality',
        'city',
        'town',
        'suburb',
        'quarter',
        'neighbourhood',
        'residential',
        'village',
      ];

      final List<String> targetWords = target.split(' ');

      for (final item in data) {
        final String itemClass = (item['class'] ?? '').toString().toLowerCase();
        final String itemType = (item['type'] ?? '').toString().toLowerCase();
        final String displayName = (item['display_name'] ?? '')
            .toString()
            .toLowerCase();

        final String namaAsli = (item['name'] ?? displayName.split(',')[0])
            .toString()
            .trim()
            .toLowerCase();
        final String namaUtama = _bersihkanAwalanWilayah(namaAsli);

        final bool isWilayahValid =
            validClasses.contains(itemClass) && validTypes.contains(itemType);

        final List<String> namaWords = namaUtama.split(' ');
        final bool semuaKataCocok =
            targetWords.length >= 2 &&
            targetWords.every((kata) => namaWords.contains(kata));

        final bool namaCocok = (namaUtama == target) || semuaKataCocok;

        if (isWilayahValid && namaCocok) {
          return {
            'lat': double.parse(item['lat'].toString()),
            'lon': double.parse(item['lon'].toString()),
          };
        }
      }

      return null;
    } catch (e) {
      debugPrint('=== ERROR PENCARIAN KOTA: $e ===');
      return null;
    }
  }

  String _bersihkanAwalanWilayah(String nama) {
    const List<String> awalan = [
      'kota ',
      'kabupaten ',
      'kecamatan ',
      'kelurahan ',
      'perumahan ',
      'komplek ',
      'provinsi ',
    ];

    for (final String prefix in awalan) {
      if (nama.startsWith(prefix)) {
        return nama.substring(prefix.length).trim();
      }
    }

    return nama;
  }
}
