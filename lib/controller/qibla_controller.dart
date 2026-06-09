import 'dart:async';
import 'dart:math';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class QiblaController extends GetxController {
  final compassHeading = 0.0.obs;
  final qiblaBearing = 0.0.obs;
  final latitude = 0.0.obs;
  final longitude = 0.0.obs;
  final isLoading = true.obs;
  final hasCompass = true.obs;
  final hasPermission = true.obs;
  final errorMessage = ''.obs;

  StreamSubscription? _compassSubscription;

  // Ka'bah coordinates
  static const double kaabaLat = 21.4225;
  static const double kaabaLng = 39.8262;

  @override
  void onInit() {
    super.onInit();
    _initQibla();
  }

  Future<void> _initQibla() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Check if location service enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        errorMessage.value = 'Layanan lokasi tidak aktif.\nAktifkan GPS terlebih dahulu.';
        isLoading.value = false;
        return;
      }

      // Check permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          errorMessage.value = 'Izin lokasi ditolak';
          hasPermission.value = false;
          isLoading.value = false;
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        errorMessage.value = 'Izin lokasi ditolak permanen.\nAktifkan di pengaturan aplikasi.';
        hasPermission.value = false;
        isLoading.value = false;
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      // Calculate Qibla direction from user location
      qiblaBearing.value = _calculateQiblaDirection(
        position.latitude,
        position.longitude,
      );

      // Subscribe to compass events
      _compassSubscription = FlutterCompass.events?.listen((event) {
        if (event.heading != null) {
          compassHeading.value = event.heading!;
        }
      });

      // Check if compass is available
      if (_compassSubscription == null) {
        hasCompass.value = false;
        errorMessage.value = 'Kompas tidak tersedia pada perangkat ini';
      }

      isLoading.value = false;
    } catch (e) {
      errorMessage.value = 'Error: ${e.toString()}';
      isLoading.value = false;
    }
  }

  /// Calculates the bearing from user's position to Ka'bah
  double _calculateQiblaDirection(double userLat, double userLng) {
    double lat1 = userLat * pi / 180;
    double lng1 = userLng * pi / 180;
    double lat2 = kaabaLat * pi / 180;
    double lng2 = kaabaLng * pi / 180;

    double dLng = lng2 - lng1;

    double y = sin(dLng) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLng);

    double bearing = atan2(y, x);
    bearing = bearing * 180 / pi;
    bearing = (bearing + 360) % 360;

    return bearing;
  }

  /// Returns the Qibla direction relative to the device heading
  double get qiblaFromNorth {
    return (qiblaBearing.value - compassHeading.value + 360) % 360;
  }

  /// Check if user is facing Qibla (within 5 degrees tolerance)
  bool get isFacingQibla {
    double diff = qiblaFromNorth;
    return diff < 5 || diff > 355;
  }

  /// Calculate distance from user to Ka'bah in km using Haversine formula
  double get distanceToKaaba {
    if (latitude.value == 0 && longitude.value == 0) return 0;

    double lat1 = latitude.value * pi / 180;
    double lng1 = longitude.value * pi / 180;
    double lat2 = kaabaLat * pi / 180;
    double lng2 = kaabaLng * pi / 180;

    double dLat = lat2 - lat1;
    double dLng = lng2 - lng1;

    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLng / 2) * sin(dLng / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return 6371 * c;
  }

  Future<void> retry() async {
    await _initQibla();
  }

  @override
  void onClose() {
    _compassSubscription?.cancel();
    super.onClose();
  }
}
