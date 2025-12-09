import 'package:bisnewsapp/views/halaman_utama.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'halaman_login.dart';

class HalamanUser extends StatelessWidget {
  const HalamanUser({super.key});

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    // Setelah logout, kembali ke halaman login
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const Homepage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profil User'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue.shade300,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Detail Akun",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            Text("Email: ${user?.email ?? '-'}",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),

            Text("Nama: ${user?.displayName ?? 'Tidak ada nama'}",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),

            Text("UID: ${user?.uid}",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () => _logout(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                ),
                child: Text(
                  "Logout",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
