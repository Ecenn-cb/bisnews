import 'dart:async';
import 'package:bisnewsapp/views/halaman_utama.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Homepage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            // =============================
            //   GAMBAR SPLASH KAMU
            // =============================
            Image.asset(
              'assets/CropLogoBisnews.png',   // << ganti sesuai nama file
              width: 300,
              height: 300,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 30),

            const CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}
