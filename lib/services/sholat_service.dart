import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/sholat_model.dart';

class SholatService {
  static const String baseUrl = 'https://api.myquran.com/v3/sholat';

  // 1. Fungsi untuk mencari kota berdasarkan keyword
  static Future<List<KotaModel>> cariKota(String keyword) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/kabkota/cari/$keyword'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List<dynamic> listData = data['data'];
        return listData.map((e) => KotaModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error cari kota: $e');
      return [];
    }
  }

  // 2. Fungsi untuk mengambil jadwal sholat hari ini berdasarkan ID Kota
  static Future<SholatModel?> getJadwalHariIni(String idKota) async {
    try {
      final response = await http.get(
          Uri.parse('$baseUrl/jadwal/$idKota/today?tz=Asia%2FJakarta'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Mengambil objek 'data' dari respons
        return SholatModel.fromJson(data['data']);
      }
      return null;
    } catch (e) {
      print('Error get jadwal: $e');
      return null;
    }
  }
}