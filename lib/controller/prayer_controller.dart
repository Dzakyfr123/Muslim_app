import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class PrayerController extends GetxController {
  final prayerTimes = <String, String>{}.obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final locationName = ''.obs;
  final currentDate = ''.obs;
  final nextPrayer = ''.obs;
  final nextPrayerTime = ''.obs;
  final countdown = ''.obs;

  final List<String> prayerNames = [
    'Subuh', 'Terbit', 'Dzuhur', 'Ashar', 'Maghrib', 'Isya'
  ];

  final Map<String, String> prayerIcons = {
    'Subuh': '🌙',
    'Terbit': '🌅',
    'Dzuhur': '☀️',
    'Ashar': '🌤️',
    'Maghrib': '🌇',
    'Isya': '🌃',
  };

  @override
  void onInit() {
    super.onInit();
    currentDate.value = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(DateTime.now());
    fetchPrayerTimes();
    _startCountdown();
  }

  Future<void> fetchPrayerTimes({double? lat, double? lng}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Default to Jakarta if no location provided
      double latitude = lat ?? -6.2088;
      double longitude = lng ?? 106.8456;

      String date = DateFormat('dd-MM-yyyy').format(DateTime.now());

      final response = await http.get(
        Uri.parse(
          'https://api.aladhan.com/v1/timings/$date?latitude=$latitude&longitude=$longitude&method=20',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];

        prayerTimes.value = {
          'Subuh': timings['Fajr'] ?? '--:--',
          'Terbit': timings['Sunrise'] ?? '--:--',
          'Dzuhur': timings['Dhuhr'] ?? '--:--',
          'Ashar': timings['Asr'] ?? '--:--',
          'Maghrib': timings['Maghrib'] ?? '--:--',
          'Isya': timings['Isha'] ?? '--:--',
        };

        // Clean time format (remove timezone info if present)
        prayerTimes.forEach((key, value) {
          if (value.contains(' ')) {
            prayerTimes[key] = value.split(' ')[0];
          }
        });

        _updateNextPrayer();
      } else {
        errorMessage.value = 'Gagal memuat jadwal sholat';
        _setDefaultTimes();
      }
    } catch (e) {
      errorMessage.value = 'Tidak ada koneksi internet';
      _setDefaultTimes();
    } finally {
      isLoading.value = false;
    }
  }

  void _setDefaultTimes() {
    prayerTimes.value = {
      'Subuh': '04:30',
      'Terbit': '05:50',
      'Dzuhur': '12:00',
      'Ashar': '15:15',
      'Maghrib': '17:55',
      'Isya': '19:10',
    };
    _updateNextPrayer();
  }

  void _updateNextPrayer() {
    DateTime now = DateTime.now();
    
    for (String name in prayerNames) {
      String? timeStr = prayerTimes[name];
      if (timeStr == null || timeStr == '--:--') continue;

      List<String> parts = timeStr.split(':');
      if (parts.length != 2) continue;

      DateTime prayerTime = DateTime(
        now.year, now.month, now.day,
        int.parse(parts[0]), int.parse(parts[1]),
      );

      if (prayerTime.isAfter(now)) {
        nextPrayer.value = name;
        nextPrayerTime.value = timeStr;
        return;
      }
    }

    // If all prayers have passed, show next day's Subuh
    nextPrayer.value = 'Subuh';
    nextPrayerTime.value = prayerTimes['Subuh'] ?? '04:30';
  }

  void _startCountdown() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      _updateCountdown();
      return true;
    });
  }

  void _updateCountdown() {
    if (nextPrayerTime.value.isEmpty || nextPrayerTime.value == '--:--') return;

    DateTime now = DateTime.now();
    List<String> parts = nextPrayerTime.value.split(':');
    if (parts.length != 2) return;

    DateTime target = DateTime(
      now.year, now.month, now.day,
      int.parse(parts[0]), int.parse(parts[1]),
    );

    if (target.isBefore(now)) {
      target = target.add(const Duration(days: 1));
    }

    Duration diff = target.difference(now);
    int hours = diff.inHours;
    int minutes = diff.inMinutes % 60;
    int seconds = diff.inSeconds % 60;

    countdown.value = '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String getGreeting() {
    int hour = DateTime.now().hour;
    if (hour < 4) return 'Selamat Malam';
    if (hour < 10) return 'Selamat Pagi';
    if (hour < 15) return 'Selamat Siang';
    if (hour < 18) return 'Selamat Sore';
    return 'Selamat Malam';
  }
}
