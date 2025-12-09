import 'package:cloud_firestore/cloud_firestore.dart';

class BeritaKategori {
  final String id;
  final String judul;
  final String deskripsi;
  final String kategori;
  final DateTime tanggal;
  final String? gambarUrl;

  BeritaKategori({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    required this.tanggal,
    this.gambarUrl,
  });

  factory BeritaKategori.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data()!;
    
    print('DEBUG - Data from Firestore: $data');
    
    // Tanggal handling
    DateTime tanggal;
    try {
      if (data['tanggal'] != null) {
        if (data['tanggal'] is Timestamp) {
          tanggal = (data['tanggal'] as Timestamp).toDate();
        } else {
          print('DEBUG - tanggal is not Timestamp: ${data['tanggal']}');
          tanggal = DateTime.now();
        }
      } else {
        tanggal = DateTime.now();
      }
    } catch (e) {
      print('DEBUG - Error parsing tanggal: $e');
      tanggal = DateTime.now();
    }
    
    return BeritaKategori(
      id: snapshot.id,
      judul: data['namaBerita']?.toString() ?? 
            data['judul']?.toString() ?? 
            'Judul Tidak Tersedia',
      deskripsi: data['deskripsiBerita']?.toString() ?? 
                 data['deskripsi']?.toString() ?? 
                 data['konten']?.toString() ?? 
                 'Deskripsi tidak tersedia',
      kategori: data['kategori']?.toString() ?? 'Bisnis',
      tanggal: tanggal,
      gambarUrl: data['gambarUrl']?.toString() ?? 
                data['fotoBerita']?.toString() ?? 
                data['urlGambar']?.toString(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'namaBerita': judul,
      'deskripsiBerita': deskripsi,
      'kategori': kategori,
      'tanggal': Timestamp.fromDate(tanggal),
      if (gambarUrl != null) 'gambarUrl': gambarUrl,
    };
  }
}