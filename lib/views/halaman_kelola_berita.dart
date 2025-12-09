import 'package:bisnewsapp/models/berita_kategori.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HalamanKelolaBerita extends StatefulWidget {
  const HalamanKelolaBerita({super.key});

  @override
  State<HalamanKelolaBerita> createState() => _HalamanKelolaBeritaState();
}

class _HalamanKelolaBeritaState extends State<HalamanKelolaBerita> {
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  String _kategoriTerpilih = "Bisnis";

  final List<String> kategoriList = [
    "Bisnis",
    "Teknologi",
    "Ekonomi",
    "Kesehatan",
  ];

  void _resetForm() {
    _judulController.clear();
    _deskripsiController.clear();
    _kategoriTerpilih = "Bisnis";
  }

  Future<void> _simpanBerita({String? docId}) async {
    if (_judulController.text.isEmpty || _deskripsiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Form tidak boleh kosong")),
      );
      return;
    }

    final beritaRef = FirebaseFirestore.instance.collection('berita');

    if (docId == null) {
      // Tambah berita baru
      await beritaRef.add({
        'namaBerita': _judulController.text,
        'deskripsiBerita': _deskripsiController.text,
        'kategori': _kategoriTerpilih,
        'tanggal': Timestamp.now(),
      });
    } else {
      // Update berita
      await beritaRef.doc(docId).update({
        'namaBerita': _judulController.text,
        'deskripsiBerita': _deskripsiController.text,
        'kategori': _kategoriTerpilih,
      });
    }

    _resetForm();
    Navigator.pop(context);
  }

  void _tambahAtauEditBerita({BeritaKategori? berita}) {
    if (berita != null) {
      _judulController.text = berita.judul;
      _deskripsiController.text = berita.deskripsi;
      _kategoriTerpilih = berita.kategori;
    } else {
      _resetForm();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                berita == null ? "Tambah Berita" : "Edit Berita",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              TextField(
                controller: _judulController,
                decoration: const InputDecoration(labelText: "Judul Berita"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _deskripsiController,
                decoration:
                    const InputDecoration(labelText: "Deskripsi Berita"),
                maxLines: 3,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _kategoriTerpilih,
                items: kategoriList
                    .map(
                      (k) => DropdownMenuItem(
                        value: k,
                        child: Text(k),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _kategoriTerpilih = value!;
                  });
                },
                decoration: const InputDecoration(labelText: "Kategori"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _simpanBerita(docId: berita?.id),
                child: const Text("Simpan"),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _hapusBerita(String docId) async {
    await FirebaseFirestore.instance.collection('berita').doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    final Stream<QuerySnapshot<Map<String, dynamic>>> beritaStream =
        FirebaseFirestore.instance
            .collection('berita')
            .orderBy('tanggal', descending: true)
            .snapshots();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kelola Berita"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tambahAtauEditBerita(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: beritaStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("Belum ada berita"),
            );
          }

          final beritaList = snapshot.data!.docs.map((doc) {
            final data = doc.data();
            return BeritaKategori(
              id: doc.id,
              judul: data['namaBerita'] ?? '',
              deskripsi: data['deskripsiBerita'] ?? '',
              kategori: data['kategori'] ?? 'Umum',
              tanggal: data['tanggal'] != null
                  ? (data['tanggal'] as Timestamp).toDate()
                  : DateTime.now(),
              gambarUrl: data['gambarUrl'],
            );
          }).toList();

          return ListView.builder(
            itemCount: beritaList.length,
            itemBuilder: (context, index) {
              final berita = beritaList[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(berita.judul),
                  subtitle: Text(
                    "${berita.kategori}\n${berita.deskripsi}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _tambahAtauEditBerita(berita: berita),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _hapusBerita(berita.id),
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
