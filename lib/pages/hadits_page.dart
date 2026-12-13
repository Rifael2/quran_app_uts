import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../models/hadits_model.dart';
import '../services/hadits_service.dart';
import 'hadits_detail_page.dart';

class HaditsPage extends StatefulWidget {
  const HaditsPage({super.key});

  @override
  State<HaditsPage> createState() => _HaditsPageState();
}

class _HaditsPageState extends State<HaditsPage> {
  final TextEditingController _searchController = TextEditingController();
  late Future<HaditsModel> _randomFuture;
  Future<List<HaditsSearchModel>>? _searchFuture;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _randomFuture = HaditsService.fetchRandomHadits();
  }

  void _lakukanPencarian(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _isSearching = false;
        _searchFuture = null;
      });
      return;
    }
    setState(() {
      _isSearching = true;
      _searchFuture = HaditsService.cariHadits(query.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Ensiklopedia Hadits', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.violet,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Kolom Pencarian
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onSubmitted: _lakukanPencarian,
              decoration: InputDecoration(
                hintText: 'Cari hadits (misal: niat, kiamat)...',
                prefixIcon: const Icon(Icons.search, color: AppColors.violet),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, color: AppColors.muted),
                  onPressed: () {
                    _searchController.clear();
                    _lakukanPencarian('');
                  },
                ),
                filled: true,
                fillColor: AppColors.lavender,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
          ),

          // Tampilan Konten (Pencarian atau Acak)
          Expanded(
            child: _isSearching
                ? _buildHasilPencarian()
                : _buildHaditsAcak(),
          ),
        ],
      ),
    );
  }

  Widget _buildHaditsAcak() {
    return FutureBuilder<HaditsModel>(
      future: _randomFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: AppColors.violet));
        }
        if (snapshot.hasError) {
          return const Center(child: Text('Gagal memuat hadits.'));
        }
        final hadits = snapshot.data!;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Hadits Acak Hari Ini', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepPurple)),
              const SizedBox(height: 16),
              Text(hadits.arab, textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 24, height: 2, color: AppColors.deepPurple)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
                child: Text(hadits.indo, style: const TextStyle(fontSize: 14, height: 1.5)),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => setState(() => _randomFuture = HaditsService.fetchRandomHadits()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.violet,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text('Hadits Acak Lagi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHasilPencarian() {
    return FutureBuilder<List<HaditsSearchModel>>(
      future: _searchFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: AppColors.violet));
        }
        if (snapshot.hasError) {
          return const Center(child: Text('Gagal mencari hadits.'));
        }
        final list = snapshot.data ?? [];
        if (list.isEmpty) {
          return const Center(child: Text('Hadits tidak ditemukan.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: AppColors.lavender,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                title: Text(item.text, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, color: AppColors.deepPurple)),
                subtitle: item.focus.isNotEmpty
                    ? Text('...${item.focus.first}...', style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic))
                    : null,
                trailing: const Icon(Icons.chevron_right, color: AppColors.violet),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HaditsDetailPage(haditsId: item.id)),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}