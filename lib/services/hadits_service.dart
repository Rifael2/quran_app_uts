import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/hadits_model.dart';

class HaditsService {
  static const String baseUrl = 'https://api.myquran.com/v3/hadis/enc';

  // 1. Ambil Hadits Acak
  static Future<HaditsModel> fetchRandomHadits() async {
    final response = await http.get(Uri.parse('$baseUrl/random'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return HaditsModel.fromJson(data['data']);
    }
    throw Exception('Gagal memuat hadits acak');
  }

  // 2. Cari Hadits berdasarkan Keyword
  static Future<List<HaditsSearchModel>> cariHadits(String keyword) async {
    final response = await http.get(Uri.parse('$baseUrl/search/$keyword?page=1&limit=20'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> listData = data['data']['hadis'];
      return listData.map((e) => HaditsSearchModel.fromJson(e)).toList();
    }
    throw Exception('Gagal mencari hadits');
  }

  // 3. Ambil Detail Hadits berdasarkan ID (untuk halaman detail)
  static Future<HaditsModel> getHaditsDetail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/show/$id'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return HaditsModel.fromJson(data['data']);
    }
    throw Exception('Gagal memuat detail hadits');
  }
}