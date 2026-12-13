import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/sholat_model.dart';
import '../services/notification_service.dart';
import '../services/sholat_service.dart';

class JadwalSholatPage extends StatefulWidget {
  const JadwalSholatPage({super.key});

  @override
  State<JadwalSholatPage> createState() => _JadwalSholatPageState();
}

class _JadwalSholatPageState extends State<JadwalSholatPage> {
  // Definisi warna sesuai laporan UTS
  final Color primaryColor = const Color(0xFF7440C4);
  final Color darkPurple = const Color(0xFF4F2896);
  final Color peachColor = const Color(0xFFFFB48B);
  final Color lightLavender = const Color(0xFFF3ECFB);

  final TextEditingController _searchController = TextEditingController();
  List<KotaModel> _hasilPencarian = [];
  SholatModel? _jadwalSholat;
  bool _isLoading = false;
  bool _isSearching = false;

  Future<void> _cariKota() async {
    final keyword = _searchController.text.trim();
    if (keyword.isEmpty) return;

    setState(() {
      _isLoading = true;
      _jadwalSholat = null;
      _hasilPencarian = [];
    });

    final hasil = await SholatService.cariKota(keyword);

    setState(() {
      _hasilPencarian = hasil;
      _isLoading = false;
      _isSearching = true;
    });
  }

  Future<void> _pilihKota(KotaModel kota) async {
    setState(() {
      _isLoading = true;
      _isSearching = false;
      _searchController.text = kota.lokasi;
    });

    final jadwal = await SholatService.getJadwalHariIni(kota.id);

    setState(() {
      _jadwalSholat = jadwal;
      _isLoading = false;
    });
  }

  // Widget Card untuk menampilkan waktu sholat (Tema Ungu/Peach)
  Widget _buildWaktuSholat(String nama, String waktu, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: lightLavender, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 24),
          const SizedBox(width: 16),
          Text(
            nama,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: darkPurple,
            ),
          ),
          const Spacer(),
          Text(
            waktu,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const SizedBox(width: 8),
          // 👇 TOMBOL LONCENG UNTUK ALARM 👇
          IconButton(
            icon: const Icon(Icons.alarm_add_rounded, color: Colors.amber, size: 22),
            tooltip: 'Setel Alarm $nama',
            onPressed: () {
              int notifId = nama.hashCode;

              NotificationService.scheduleNotification(
                id: notifId,
                title: 'Waktu Sholat $nama',
                body: 'Telah masuk waktu sholat $nama untuk wilayah Anda.',
                timeString: waktu,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Alarm $nama berhasil disetel untuk jam $waktu'),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Jadwal Sholat',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: _searchController,
              style: GoogleFonts.poppins(),
              decoration: InputDecoration(
                hintText: 'Cari Kota (contoh: Kediri)',
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                filled: true,
                fillColor: lightLavender.withOpacity(0.5),
                suffixIcon: IconButton(
                  icon: Icon(Icons.search, color: primaryColor),
                  onPressed: _cariKota,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => _cariKota(),
            ),
            const SizedBox(height: 16),

            // Loading Indicator (Sesuai gaya UTS)
            if (_isLoading)
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  children: [
                    CircularProgressIndicator(color: primaryColor),
                    const SizedBox(height: 16),
                    Text('Memuat data...', style: GoogleFonts.poppins(color: primaryColor)),
                  ],
                ),
              ),

            // Hasil Pencarian Kota
            if (_isSearching && !_isLoading)
              Expanded(
                child: _hasilPencarian.isEmpty
                    ? Center(child: Text('Kota tidak ditemukan.', style: GoogleFonts.poppins()))
                    : ListView.builder(
                  itemCount: _hasilPencarian.length,
                  itemBuilder: (context, index) {
                    final kota = _hasilPencarian[index];
                    return ListTile(
                      leading: Icon(Icons.location_city, color: primaryColor),
                      title: Text(kota.lokasi, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                      onTap: () => _pilihKota(kota),
                    );
                  },
                ),
              ),

            // Tampilan Jadwal Sholat
            if (_jadwalSholat != null && !_isLoading && !_isSearching)
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Kartu Header (Mirip kartu "Terakhir Dibaca" di UTS)
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [primaryColor, darkPurple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${_jadwalSholat!.kabko}',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white
                              ),
                            ),
                            Text(
                              _jadwalSholat!.prov,
                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _jadwalSholat!.tanggal,
                                style: GoogleFonts.poppins(fontSize: 12, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Daftar Waktu Sholat
                      _buildWaktuSholat('Imsak', _jadwalSholat!.imsak, Icons.alarm),
                      _buildWaktuSholat('Subuh', _jadwalSholat!.subuh, Icons.wb_twilight),
                      _buildWaktuSholat('Terbit', _jadwalSholat!.terbit, Icons.wb_sunny),
                      _buildWaktuSholat('Dhuha', _jadwalSholat!.dhuha, Icons.wb_sunny_outlined),
                      _buildWaktuSholat('Dzuhur', _jadwalSholat!.dzuhur, Icons.wb_sunny),
                      _buildWaktuSholat('Ashar', _jadwalSholat!.ashar, Icons.cloud),
                      _buildWaktuSholat('Maghrib', _jadwalSholat!.maghrib, Icons.nights_stay),
                      _buildWaktuSholat('Isya', _jadwalSholat!.isya, Icons.dark_mode),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}