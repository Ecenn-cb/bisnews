import 'package:flutter/material.dart';
import '../models/berita_kategori.dart';

class HalamanKelolaBerita extends StatefulWidget {
  const HalamanKelolaBerita({super.key});

  @override
  State<HalamanKelolaBerita> createState() => _HalamanKelolaBeritaState();
}

class _HalamanKelolaBeritaState extends State<HalamanKelolaBerita> {
  final List<BeritaKategori> _listBerita = [];

  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();

  String _kategoriTerpilih = "Bisnis";
  int? _editIndex;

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
    _editIndex = null;
  }

  void _simpanBerita() {
    if (_judulController.text.isEmpty ||
        _deskripsiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Form tidak boleh kosong")),
      );
      return;
    }

    setState(() {
      if (_editIndex == null) {
        _listBerita.add(
          BeritaKategori(
            judul: _judulController.text,
            deskripsi: _deskripsiController.text,
            kategori: _kategoriTerpilih,
          ),
        );
      } else {
        _listBerita[_editIndex!] = BeritaKategori(
          judul: _judulController.text,
          deskripsi: _deskripsiController.text,
          kategori: _kategoriTerpilih,
        );
      }
    });

    _resetForm();
    Navigator.pop(context);
  }

  void _tambahAtauEditBerita({int? index}) {
    if (index != null) {
      final berita = _listBerita[index];
      _judulController.text = berita.judul;
      _deskripsiController.text = berita.deskripsi;
      _kategoriTerpilih = berita.kategori;
      _editIndex = index;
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
                _editIndex == null ? "Tambah Berita" : "Edit Berita",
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
                onPressed: _simpanBerita,
                child: const Text("Simpan"),
              ),
            ],
          ),
        );
      },
    );
  }

  void _hapusBerita(int index) {
    setState(() {
      _listBerita.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kelola Berita"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _tambahAtauEditBerita(),
        child: const Icon(Icons.add),
      ),

      body: _listBerita.isEmpty
          ? const Center(
              child: Text(
                "Belum ada berita",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: _listBerita.length,
              itemBuilder: (context, index) {
                final berita = _listBerita[index];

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
                          onPressed: () =>
                              _tambahAtauEditBerita(index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _hapusBerita(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
