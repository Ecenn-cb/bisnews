import 'dart:convert';
import 'package:bisnewsapp/models/berita_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const _baseUrl =
      "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=5e6611415e4f4134bfd91b0324425dd3";

  Future<List<Berita>> fetchBerita() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);

        final List<dynamic> articles = jsonData["articles"] ?? [];

        return articles.map((item) => Berita.fromJson(item)).toList();
      } else {
        throw Exception("Gagal mengambil data berita");
      }
    } catch (e) {
      throw Exception("Failed to connect: $e");
    }
  }
}
