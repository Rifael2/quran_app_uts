import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../models/hadits_model.dart';
import '../services/hadits_service.dart';

class HaditsDetailPage extends StatefulWidget {
  final int haditsId;
  const HaditsDetailPage({super.key, required this.haditsId});

  @override
  State<HaditsDetailPage> createState() => _HaditsDetailPageState();
}

class _HaditsDetailPageState extends State<HaditsDetailPage> {
  late Future<HaditsModel> _future;

  @override
  void initState() {
    super.initState();
    _future = HaditsService.getHaditsDetail(widget.haditsId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detail Hadits', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.violet,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<HaditsModel>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: AppColors.violet));
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Gagal memuat detail hadits.'));
          }

          final hadits = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  hadits.arab,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 24, height: 2, color: AppColors.deepPurple),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
                  child: Text(hadits.indo, style: const TextStyle(fontSize: 14, height: 1.5)),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(8)),
                      child: Text(hadits.grade, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green.shade800)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(hadits.takhrij, style: const TextStyle(fontSize: 12, color: AppColors.muted))),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}