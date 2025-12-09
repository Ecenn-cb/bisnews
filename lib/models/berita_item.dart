import 'package:bisnewsapp/models/berita_kategori.dart';
import 'package:flutter/material.dart';

class BeritaItem extends StatelessWidget {
  final BeritaKategori berita;

  const BeritaItem({super.key, required this.berita});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        title: Text(
          berita.judul,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            Text(
              berita.deskripsi.length > 100
                  ? '${berita.deskripsi.substring(0, 100)}...'
                  : berita.deskripsi,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(
                  label: Text(berita.kategori),
                  backgroundColor: Colors.grey[200],
                ),
                const SizedBox(width: 10),
                Text(
                  "${berita.tanggal.day}/${berita.tanggal.month}/${berita.tanggal.year}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        onTap: () {
          // Navigasi ke detail berita
        },
      ),
    );
  }
}