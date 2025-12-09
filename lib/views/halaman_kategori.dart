import 'package:flutter/material.dart';
import 'kategori/kategori_bisnis.dart';
import 'kategori/kategori_ekonomi.dart';
import 'kategori/kategori_teknologi.dart';
import 'kategori/kategori_kesehatan.dart';

class HalamanKategori extends StatelessWidget {
  const HalamanKategori({super.key});

  final List<Map<String, dynamic>> kategoriList = const [
    {
      "nama": "Bisnis",
      "icon": Icons.business_center,
    },
    {
      "nama": "Teknologi",
      "icon": Icons.computer,
    },
    {
      "nama": "Ekonomi",
      "icon": Icons.attach_money,
    },
    {
      "nama": "Kesehatan",
      "icon": Icons.health_and_safety,
    },
  ];

  void _navigateToKategori(BuildContext context, String namaKategori) {
    Widget halaman;

    switch (namaKategori) {
      case "Bisnis":
        halaman = const KategoriBisnis();
        break;
      case "Ekonomi":
        halaman = const KategoriEkonomi();
        break;
      case "Teknologi":
        halaman = const KategoriTeknologi();
        break;
      case "Kesehatan":
        halaman = const KategoriKesehatan();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => halaman),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kategori Berita"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kategoriList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final kategori = kategoriList[index];

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              _navigateToKategori(context, kategori['nama']);
            },
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    kategori['icon'],
                    size: 50,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    kategori['nama'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
