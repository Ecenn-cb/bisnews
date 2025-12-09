class Berita {
  final String namaBerita;
  final String? deskripsiBerita;
  final String? isiBerita;
  final String? fotoBerita;
  final String? sumber;
  final String? tanggal;
  final String? urlBerita;
  final String kategori; // ✅ PENTING

  Berita({
    required this.namaBerita,
    required this.kategori,
    this.deskripsiBerita,
    this.isiBerita,
    this.fotoBerita,
    this.sumber,
    this.tanggal,
    this.urlBerita,
  });

  factory Berita.fromJson(Map<String, dynamic> json) {
    return Berita(
      namaBerita: json['title'] ?? "Tanpa Judul",
      deskripsiBerita: json['description'],
      isiBerita: json['content'],
      fotoBerita: json['urlToImage'],
      sumber: json['source']?['name'],
      tanggal: json['publishedAt'],
      urlBerita: json['url'],
      kategori: json['kategori'] ?? "Umum",
    );
  }
}
