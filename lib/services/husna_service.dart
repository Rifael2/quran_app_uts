import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/husna_model.dart';

class HusnaService {
  static const String baseUrl = 'https://api.myquran.com/v3/husna';

  static Future<List<HusnaModel>> fetchAsmaulHusna() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> listData = data['data'];
      return listData.map((e) => HusnaModel.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat data Asmaul Husna');
    }
  }
}