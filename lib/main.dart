import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'pages/welcome_page.dart';
import 'services/notification_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. LANGSUNG JALANKAN APLIKASI (Jangan pakai await di sini)
  runApp(const QuranApp());

  // 2. Inisialisasi notifikasi secara diam-diam di belakang layar setelah aplikasi terbuka
  //Future.delayed(const Duration(seconds: 2), () {
    //NotificationService.init().catchError((e) {
      //debugPrint("⚠️ Gagal inisialisasi notif: $e");
    //});
  //});
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quran App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const WelcomePage(), // Atau MainShell(), sesuaikan dengan punya Anda
    );
  }
}