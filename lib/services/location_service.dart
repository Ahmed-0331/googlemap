import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<void> requestPermission() async {
    await Geolocator.requestPermission();
  }

  static Future<Position> getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
