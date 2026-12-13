import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../models/kalender_model.dart';
import '../services/kalender_service.dart';

class KalenderPage extends StatefulWidget {
  const KalenderPage({super.key});

  @override
  State<KalenderPage> createState() => _KalenderPageState();
}

class _KalenderPageState extends State<KalenderPage> {
  late Future<KalenderModel> _kalenderFuture;

  @override
  void initState() {
    super.initState();
    _kalenderFuture = KalenderService.fetchToday();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Kalender Hijriah',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: AppColors.violet,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<KalenderModel>(
        future: _kalenderFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: AppColors.violet));
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Gagal memuat kalender.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
                    onPressed: () {
                      setState(() {
                        _kalenderFuture = KalenderService.fetchToday();
                      });
                    },
                    child: const Text('Coba Lagi', style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            );
          }

          final kalender = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildDateCard(
                  title: 'Kalender Masehi',
                  date: kalender.ceToday,
                  day: kalender.ceDayName,
                  icon: Icons.calendar_today_rounded,
                  color: Colors.blue.shade600,
                  bgColor: Colors.blue.shade50,
                ),
                const SizedBox(height: 20),
                _buildDateCard(
                  title: 'Kalender Hijriah',
                  date: kalender.hijrToday,
                  day: kalender.hijrDayName,
                  icon: Icons.mosque_rounded,
                  color: AppColors.violet,
                  bgColor: AppColors.lavender,
                ),
                const SizedBox(height: 30),
                // Info tambahan
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.amber.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber.shade800),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Tanggal Hijriah ini dihitung otomatis berdasarkan standar Kementerian Agama Republik Indonesia.',
                          style: TextStyle(fontSize: 12, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDateCard({
    required String title,
    required String date,
    required String day,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        children: [
          Icon(icon, size: 48, color: color),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            date,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              day,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color),
            ),
          ),
        ],
      ),
    );
  }
}