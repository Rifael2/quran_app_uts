import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart'; // Sementara dimatikan
import '../core/theme.dart';
import '../models/husna_model.dart';
import '../services/husna_service.dart';

class AsmaulHusnaPage extends StatefulWidget {
  const AsmaulHusnaPage({super.key});

  @override
  State<AsmaulHusnaPage> createState() => _AsmaulHusnaPageState();
}

class _AsmaulHusnaPageState extends State<AsmaulHusnaPage> {
  late Future<List<HusnaModel>> _husnaFuture;

  @override
  void initState() {
    super.initState();
    _husnaFuture = HusnaService.fetchAsmaulHusna();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Asmaul Husna',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: AppColors.violet,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<HusnaModel>>(
        future: _husnaFuture,
        builder: (context, snapshot) {
          // 1. Kondisi Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.violet),
            );
          }

          // 2. Kondisi Error
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Gagal memuat data.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
                    onPressed: () {
                      setState(() {
                        _husnaFuture = HusnaService.fetchAsmaulHusna();
                      });
                    },
                    child: const Text('Coba Lagi', style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            );
          }

          // 3. Kondisi Sukses
          final listHusna = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: listHusna.length,
            itemBuilder: (context, index) {
              final husna = listHusna[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.lavender, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.violet.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Badge Angka
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.lavender,
                      child: Text(
                        '${husna.id}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Teks Latin & Arti
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            husna.latin,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.deepPurple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            husna.indo,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Teks Arab
                    Text(
                      husna.arab,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.violet,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}