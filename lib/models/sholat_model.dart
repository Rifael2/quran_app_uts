class SholatModel {
  final String kabko;
  final String prov;
  final String tanggal;
  final String imsak;
  final String subuh;
  final String terbit;
  final String dhuha;
  final String dzuhur;
  final String ashar;
  final String maghrib;
  final String isya;

  SholatModel({
    required this.kabko,
    required this.prov,
    required this.tanggal,
    required this.imsak,
    required this.subuh,
    required this.terbit,
    required this.dhuha,
    required this.dzuhur,
    required this.ashar,
    required this.maghrib,
    required this.isya,
  });

  factory SholatModel.fromJson(Map<String, dynamic> json) {
    // Mengambil data jadwal pertama (karena endpoint 'today' hanya mengembalikan 1 hari)
    final jadwalData = json['jadwal'] as Map<String, dynamic>;
    final firstDateKey = jadwalData.keys.first;
    final jadwalHariIni = jadwalData[firstDateKey];

    return SholatModel(
      kabko: json['kabko'] ?? '',
      prov: json['prov'] ?? '',
      tanggal: jadwalHariIni['tanggal'] ?? '',
      imsak: jadwalHariIni['imsak'] ?? '',
      subuh: jadwalHariIni['subuh'] ?? '',
      terbit: jadwalHariIni['terbit'] ?? '',
      dhuha: jadwalHariIni['dhuha'] ?? '',
      dzuhur: jadwalHariIni['dzuhur'] ?? '',
      ashar: jadwalHariIni['ashar'] ?? '',
      maghrib: jadwalHariIni['maghrib'] ?? '',
      isya: jadwalHariIni['isya'] ?? '',
    );
  }
}

class KotaModel {
  final String id;
  final String lokasi;

  KotaModel({required this.id, required this.lokasi});

  factory KotaModel.fromJson(Map<String, dynamic> json) {
    return KotaModel(
      id: json['id'] ?? '',
      lokasi: json['lokasi'] ?? '',
    );
  }
}