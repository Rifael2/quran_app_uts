import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kalender_model.dart';

class KalenderService {
  static const String baseUrl = 'https://api.myquran.com/v3/cal/today';

  static Future<KalenderModel> fetchToday() async {
    final response = await http.get(Uri.parse('$baseUrl?adj=0&tz=Asia%2FJakarta'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return KalenderModel.fromJson(data['data']);
    } else {
      throw Exception('Gagal memuat data kalender');
    }
  }
}