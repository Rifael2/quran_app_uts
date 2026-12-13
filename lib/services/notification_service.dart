import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/material.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  // 1. Inisialisasi Plugin
  static Future<void> init() async {
    try {
      tz.initializeTimeZones();
      tz.setLocalLocation(tz.getLocation('Asia/Jakarta'));

      const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

      const InitializationSettings initializationSettings =
      InitializationSettings(android: initializationSettingsAndroid);

      await _notificationsPlugin.initialize(initializationSettings);

      // Jangan await permintaan izin jika di emulator sering hang
      _notificationsPlugin
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();

    } catch (e) {
      debugPrint("❌ Gagal init notif: $e");
    }
  }

  // 2. Fungsi untuk Menjadwalkan Notifikasi
  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required String timeString, // Format: "HH:mm"
  }) async {
    try {
      final parts = timeString.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      final now = tz.TZDateTime.now(tz.local);
      var scheduledDate = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      const AndroidNotificationDetails androidDetails =
      AndroidNotificationDetails(
        'sholat_channel_id',
        'Jadwal Sholat',
        channelDescription: 'Pengingat waktu sholat',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
      );

      const NotificationDetails platformDetails =
      NotificationDetails(android: androidDetails);

      // ✅ PERBAIKAN: Gunakan androidScheduleMode
      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        platformDetails,
        // Coba ubah mode penjadwalan menjadi alarmClock atau inexactAllowWhileIdle
        androidScheduleMode: AndroidScheduleMode.alarmClock,
        // Jika masih gagal, Anda bisa mencoba: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
      );

      debugPrint('Notifikasi $title dijadwalkan pada $scheduledDate');
    } catch (e) {
      debugPrint('Gagal menjadwalkan notifikasi: $e');
    }
  }
}