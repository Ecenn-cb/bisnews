import 'package:bisnewsapp/firebase_options.dart';
import 'package:bisnewsapp/views/halaman_login.dart';
import 'package:bisnewsapp/views/halaman_utama.dart';
import 'package:bisnewsapp/views/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const BisNews());
}

class BisNews extends StatelessWidget {
  const BisNews({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BisNews Berita',
      debugShowCheckedModeBanner: false,

      // Halaman awal saat aplikasi dibuka
      home: const SplashScreen(),

      // Routes opsional
      routes: {
        '/home': (context) => const Homepage(),
        '/login': (context) => const LoginPage(),
      },

      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
