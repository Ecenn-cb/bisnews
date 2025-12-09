import 'package:bisnewsapp/firebase_options.dart';
import 'package:bisnewsapp/provider/berita_provider.dart';
import 'package:bisnewsapp/views/halaman_login.dart';
import 'package:bisnewsapp/views/halaman_utama.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    return ChangeNotifierProvider(
      create: (_) => BeritaProvider(), // ✅ PROVIDER BERITA
      child: MaterialApp(
        title: 'BisNews Berita',
        debugShowCheckedModeBanner: false,

        // ✅ HALAMAN AWAL
        home: const Homepage(),

        // ✅ OPTIONAL ROUTES
        routes: {
          '/home': (context) => const Homepage(),
          '/login': (context) => const LoginPage(),
        },
      ),
    );
  }
}
