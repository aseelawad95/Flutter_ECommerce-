import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kashop/core/errors/server_exception.dart';

class LocationService {
  const LocationService();

  Future<Position> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationException(message: 'خدمة الموقع مغلقة، رجاءً فعّلها.');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw LocationException(message: 'تم رفض صلاحية الموقع.');
    }
    if (permission == LocationPermission.deniedForever) {
      throw LocationException(
        message: 'صلاحية الموقع مرفوضة نهائياً، فعّلها من الإعدادات.',
      );
    }

    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  Future<String> getAddressFromPosition(Position position) async {
    try {
      await setLocaleIdentifier('ar');

      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isEmpty) return 'موقع غير معروف';

      final place = placemarks.first;
      final parts = [place.subLocality, place.locality]
          .where((e) => e != null && e.isNotEmpty)
          .cast<String>();

      return parts.isEmpty ? 'موقع غير معروف' : parts.join('، ');
    } catch (_) {
      throw LocationException(message: 'ما قدرنا نحدد اسم المنطقة.');
    }
  }
}