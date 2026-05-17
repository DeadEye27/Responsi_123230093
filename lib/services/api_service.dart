import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class ApiService {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1/filter.php?c=';

  static Future<List<ArticleModel>> fetchData(String menu) async {
    String foodCategory = '';

    if (menu == 'Beef') {
      foodCategory = 'Beef';
    } else if (menu == 'Chicken') {
      foodCategory = 'Chicken';
    } else {
      foodCategory = 'Pork';
    }

    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$foodCategory'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(response.body);
      List results = data['meals'];

      return results
          .map((e) => ArticleModel.fromJson(e))
          .toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}