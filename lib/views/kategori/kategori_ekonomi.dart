import 'package:bisnewsapp/provider/berita_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widget/berita_item.dart';

class KategoriEkonomi extends StatelessWidget {
  const KategoriEkonomi({super.key});

  @override
  Widget build(BuildContext context) {
    final berita =
        context.watch<BeritaProvider>().beritaByKategori("Ekonomi");

    return Scaffold(
      appBar: AppBar(title: const Text("Kategori Ekonomi")),
      body: berita.isEmpty
          ? const Center(child: Text("Belum ada berita ekonomi"))
          : ListView.builder(
              itemCount: berita.length,
              itemBuilder: (context, index) {
                return BeritaItem(berita: berita[index]);
              },
            ),
    );
  }
}
