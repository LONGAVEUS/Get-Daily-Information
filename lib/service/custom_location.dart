class CustomLocation {
  final String road;
  final String building;
  final String area;
  final String full;
  final double latitude;
  final double longitude;
  final double radiusMeter;

  const CustomLocation({
    required this.road,
    required this.building,
    required this.area,
    required this.full,
    required this.latitude,
    required this.longitude,
    this.radiusMeter = 50,
  });
}

class CustomLocations {
  static const List<CustomLocation> list = [

    CustomLocation(
      road: 'Jalan Pantai Gading',
      building: 'Perumahan Pantai Gading',
      area: 'Tanjung Buntung',
      full:
          'Anda saat ini berada di Jalan Pantai Gading, area Perumahan Pantai Gading, wilayah Tanjung Buntung, Kota Batam.',
      latitude: 1.16405763227,
      longitude: 104.036777616,
      radiusMeter: 50,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Gedung Auditorium Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Gedung Auditorium Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11852678204,
      longitude: 104.048355371,
      radiusMeter: 15,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Perpustakaan Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Perpustakaan Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11862935698,
      longitude: 104.048892483,
      radiusMeter: 25,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Gedung Utama Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Gedung Utama Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.118422,
      longitude: 104.048541,
      radiusMeter: 30,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Gedung Technopreneur Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Gedung Technopreneur Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11924413615,
      longitude: 104.047940969,
      radiusMeter: 35,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Tower A Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Tower A Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11859248364,
      longitude: 104.047321379,
      radiusMeter: 35,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Asrama Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Asrama Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11798373816,
      longitude: 104.04835403,
      radiusMeter: 30,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Hanggar Amto Polibatam Aero Training Centre',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Hanggar Amto Polibatam Aero Training Centre, area Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11786574343,
      longitude: 104.04707998,
      radiusMeter: 40,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Geomatics Engineering Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Geomatics Engineering Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11914759504,
      longitude: 104.049915075,
      radiusMeter: 15,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Polibatam Teaching Factory Manufacturing of Electronics',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Polibatam Teaching Factory Manufacturing of Electronics, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11932995046,
      longitude: 104.049818516,
      radiusMeter: 18,
    ),
    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Apartemen Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Apartemen Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11961421035,
      longitude: 104.049676359,
      radiusMeter: 25,
    ),

    CustomLocation(
      road: 'Jalan Ahmad Yani',
      building: 'Politeknik Negeri Batam',
      area: 'Kota Batam',
      full:
          'Anda saat ini berada di area Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11872120513,
      longitude: 104.048455954,
      radiusMeter: 200,
    ),
  ];

  static const Map<String, Map<String, double>> weatherLocations = {
    'bengkong': {'lat': 1.1583, 'lon': 104.0345},
    'bengkong laut': {'lat': 1.1561, 'lon': 104.0398},
    'bengkong indah': {'lat': 1.1485, 'lon': 104.0275},
    'bengkong sadai': {'lat': 1.1483, 'lon': 104.0429},
    'sadai': {'lat': 1.1483, 'lon': 104.0429},
    'bengkong harapan': {'lat': 1.1552, 'lon': 104.0349},
    'bengkong pertiwi': {'lat': 1.1530, 'lon': 104.0340},
    'bengkong langit': {'lat': 1.1590, 'lon': 104.0360},
    'bengkong baru': {'lat': 1.1499, 'lon': 104.0275},
    'bengkong kolam': {'lat': 1.1485, 'lon': 104.0375},
    'bengkong palapa': {'lat': 1.1605, 'lon': 104.0355},
    'bengkong nusantara': {'lat': 1.1535, 'lon': 104.0375},
    'tanjung buntung': {'lat': 1.1650, 'lon': 104.0365},
    'cahaya garden': {'lat': 1.1627, 'lon': 104.0432},
    'bengkong polisi': {'lat': 1.1485, 'lon': 104.0370},
    'punggur': {'lat': 1.0365, 'lon': 104.1320},
    'telaga punggur': {'lat': 1.0365, 'lon': 104.1320},
  };
}