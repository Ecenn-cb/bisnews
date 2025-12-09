import 'package:bisnewsapp/provider/berita_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widget/berita_item.dart';

class KategoriKesehatan extends StatelessWidget {
  const KategoriKesehatan({super.key});

  @override
  Widget build(BuildContext context) {
    final berita =
        context.watch<BeritaProvider>().beritaByKategori("Kesehatan");

    return Scaffold(
      appBar: AppBar(title: const Text("Kategori Kesehatan")),
      body: berita.isEmpty
          ? const Center(child: Text("Belum ada berita kesehatan"))
          : ListView.builder(
              itemCount: berita.length,
              itemBuilder: (context, index) {
                return BeritaItem(berita: berita[index]);
              },
            ),
    );
  }
}
