import 'package:flutter/material.dart';
import '../models/berita_model.dart';

class BeritaProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _berita = [];
  // setiap item: { berita: Berita, kategori: String }

  void tambahBerita(Berita berita, String kategori) {
    _berita.add({
      'berita': berita,
      'kategori': kategori,
    });
    notifyListeners();
  }

  List<Berita> beritaByKategori(String kategori) {
    return _berita
        .where((item) => item['kategori'] == kategori)
        .map((item) => item['berita'] as Berita)
        .toList();
  }
}
