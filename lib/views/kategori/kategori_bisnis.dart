import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class KategoriBisnis extends StatelessWidget {
  const KategoriBisnis({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil semua berita dulu, tanpa where
    final Stream<QuerySnapshot<Map<String, dynamic>>> beritaStream =
        FirebaseFirestore.instance
            .collection('berita')
            .orderBy('tanggal', descending: true)
            .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text("Kategori Bisnis")),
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
            return const Center(child: Text("Belum ada berita"));
          }

          // Filter berita kategori "Bisnis" di Flutter
          final beritaList = snapshot.data!.docs.where((doc) {
            final data = doc.data();
            return (data['kategori'] ?? '') == 'Bisnis';
          }).toList();

          if (beritaList.isEmpty) {
            return const Center(child: Text("Belum ada berita bisnis"));
          }

          return ListView.builder(
            itemCount: beritaList.length,
            itemBuilder: (context, index) {
              final doc = beritaList[index];
              final dataMap = doc.data();

              final judul = dataMap['namaBerita'] ?? dataMap['judul'] ?? 'Tidak ada judul';
              final deskripsi = dataMap['deskripsiBerita'] ?? dataMap['deskripsi'] ?? '';
              final kategori = dataMap['kategori'] ?? 'Bisnis';

              DateTime tanggal;
              if (dataMap['tanggal'] != null && dataMap['tanggal'] is Timestamp) {
                tanggal = (dataMap['tanggal'] as Timestamp).toDate();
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
