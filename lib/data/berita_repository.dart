import '../models/berita_kategori.dart';

class BeritaRepository {
  static final List<BeritaKategori> beritaList = [];

  static List<BeritaKategori> getByKategori(String kategori) {
    return beritaList
        .where((b) => b.kategori == kategori)
        .toList();
  }
}
