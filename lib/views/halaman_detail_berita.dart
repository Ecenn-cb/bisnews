import 'package:flutter/material.dart';
import 'package:bisnewsapp/models/berita_model.dart';

class HalamanDetailBerita extends StatelessWidget {
  final Berita berita;

  const HalamanDetailBerita({
    super.key,
    required this.berita,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Berita"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // FOTO BERITA
            berita.fotoBerita != null
                ? Image.network(
                    berita.fotoBerita!,
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 220,
                        child: Center(child: Icon(Icons.broken_image)),
                      );
                    },
                  )
                : const SizedBox(
                    height: 220,
                    child: Center(child: Icon(Icons.image)),
                  ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // JUDUL
                  Text(
                    berita.namaBerita,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // SOURCE & DATE
                  Text(
                    "${berita.sumber ?? 'Unknown'} • ${berita.tanggal ?? ''}",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // DESKRIPSI
                  Text(
                    berita.deskripsiBerita ?? "-",
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ISI BERITA
                  Text(
                    berita.isiBerita ?? "",
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
