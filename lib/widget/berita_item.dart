import 'package:flutter/material.dart';
import '../models/berita_model.dart';

class BeritaItem extends StatelessWidget {
  final Berita berita;

  const BeritaItem({super.key, required this.berita});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: berita.fotoBerita != null
            ? Image.network(
                berita.fotoBerita!,
                width: 80,
                fit: BoxFit.cover,
              )
            : Container(
                width: 80,
                color: Colors.grey[300],
                child: const Icon(Icons.article),
              ),
        title: Text(
          berita.namaBerita,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          berita.deskripsiBerita ?? "",
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
