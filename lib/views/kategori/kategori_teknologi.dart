import 'package:bisnewsapp/provider/berita_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widget/berita_item.dart';

class KategoriTeknologi extends StatelessWidget {
  const KategoriTeknologi({super.key});

  @override
  Widget build(BuildContext context) {
    final berita =
        context.watch<BeritaProvider>().beritaByKategori("Teknologi");

    return Scaffold(
      appBar: AppBar(title: const Text("Kategori Teknologi")),
      body: berita.isEmpty
          ? const Center(child: Text("Belum ada berita teknologi"))
          : ListView.builder(
              itemCount: berita.length,
              itemBuilder: (context, index) {
                return BeritaItem(berita: berita[index]);
              },
            ),
    );
  }
}
