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
  ];
}