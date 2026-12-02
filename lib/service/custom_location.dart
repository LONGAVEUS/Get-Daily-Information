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
      building: 'Gedung Utama Politeknik Negeri Batam',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Gedung Utama Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
      latitude: 1.11859516067,
      longitude: 104.04851371,
      radiusMeter: 12,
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
      building: 'Hanggar AMTO Polibatam Aero Training Centre',
      area: 'Politeknik Negeri Batam, Kota Batam',
      full:
          'Anda saat ini berada di Hanggar AMTO Polibatam Aero Training Centre, area Politeknik Negeri Batam, Jalan Ahmad Yani, Kota Batam.',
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
}