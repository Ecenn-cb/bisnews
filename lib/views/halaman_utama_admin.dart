import 'package:bisnewsapp/views/halaman_kategori.dart';
import 'package:bisnewsapp/views/halaman_kelola_berita.dart';
import 'package:bisnewsapp/widget/new_list.dart';
import 'package:flutter/material.dart';
import 'halaman_login.dart';

class HalamanUtamaAdmin extends StatefulWidget {
  const HalamanUtamaAdmin({super.key});

  @override
  State<HalamanUtamaAdmin> createState() => _HalamanUtamaAdminState();
}

class _HalamanUtamaAdminState extends State<HalamanUtamaAdmin> {
  int _selectedIndex = 0;

  // ✅ HALAMAN ADMIN
  final List<Widget> _pages = const [
    NewsList(), // Dashboard
    HalamanKategori(),
    HalamanKelolaBerita(),
  ];

  void _logoutAdmin() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BisNews - Admin"),
        actions: [
          TextButton.icon(
            onPressed: _logoutAdmin,
            icon: const Icon(Icons.logout, color: Colors.black),
            label: const Text(
              "Logout",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),

      // ✅ ISI HALAMAN
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // ✅ NAVIGASI BAWAH ADMIN
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Kategori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit),
            label: 'Kelola Berita',
          ),
        ],
      ),
    );
  }
}
