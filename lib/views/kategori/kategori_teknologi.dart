import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class KategoriTeknologi extends StatelessWidget {
  const KategoriTeknologi({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil berita kategori Teknologi langsung dari Firestore
    final Stream<QuerySnapshot<Map<String, dynamic>>> beritaStream =
        FirebaseFirestore.instance
            .collection('berita')
            .where('kategori', isEqualTo: 'Teknologi')
            .orderBy('tanggal', descending: true)
            .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Kategori Teknologi")),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: beritaStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Belum ada berita teknologi"));
          }

          final beritaList = snapshot.data!.docs;

          return ListView.builder(
            itemCount: beritaList.length,
            itemBuilder: (context, index) {
              final doc = beritaList[index];
              final data = doc.data();

              final judul = data['namaBerita'] ?? data['judul'] ?? 'Tidak ada judul';
              final deskripsi = data['deskripsiBerita'] ?? data['deskripsi'] ?? '';
              final kategori = data['kategori'] ?? 'Teknologi';

              DateTime tanggal;
              if (data['tanggal'] != null && data['tanggal'] is Timestamp) {
                tanggal = (data['tanggal'] as Timestamp).toDate();
              } else {
                tanggal = DateTime.now();
              }

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(
                    judul,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Text(
                        deskripsi.length > 100
                            ? '${deskripsi.substring(0, 100)}...'
                            : deskripsi,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Chip(
                            label: Text(kategori),
                            backgroundColor: Colors.grey[200],
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "${tanggal.day}/${tanggal.month}/${tanggal.year}",
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
