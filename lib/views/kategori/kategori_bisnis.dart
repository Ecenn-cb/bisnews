import 'package:bisnewsapp/provider/berita_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widget/berita_item.dart';

class KategoriBisnis extends StatelessWidget {
  const KategoriBisnis({super.key});

  @override
  Widget build(BuildContext context) {
    final berita =
        context.watch<BeritaProvider>().beritaByKategori("Bisnis");

    return Scaffold(
      appBar: AppBar(title: const Text("Kategori Bisnis")),
      body: berita.isEmpty
          ? const Center(child: Text("Belum ada berita bisnis"))
          : ListView.builder(
              itemCount: berita.length,
              itemBuilder: (context, index) {
                return BeritaItem(berita: berita[index]);
              },
            ),
    );
  }
}
