import 'package:bisnewsapp/views/halaman_kategori.dart';
import 'package:bisnewsapp/views/halaman_login.dart';
import 'package:bisnewsapp/views/halaman_user.dart';
import 'package:bisnewsapp/widget/new_list.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = GlobalKey<RefreshIndicatorState>();
  bool _needsRefresh = false;
  int _selectedIndex = 0;

  void _handleUserButton() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
      setState(() {
        _needsRefresh = true;
      });
    } else {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const HalamanUser()),
      );
      setState(() {
        _needsRefresh = true;
      });
    }
  }

  void _triggerRefresh() {
    if (_refreshIndicatorKey.currentState != null) {
      _refreshIndicatorKey.currentState!.show();
    }
    setState(() {
      _needsRefresh = false;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_needsRefresh) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _triggerRefresh();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final username = user?.displayName ?? user?.email?.split('@')[0] ?? "Guest";

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Image.asset('../assets/CropLogoB.png'),
        ),
        title: const Text('BisNews'),
        actions: [
          TextButton.icon(
            onPressed: _handleUserButton,
            icon: const Icon(Icons.person),
            label: Text(username),
          ),
        ],
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          NewsList(),
          HalamanKategori(),
        ],
      ),
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) async{
          if(index == 2){
            final user = FirebaseAuth.instance.currentUser;

            if(user == null){
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            } else {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HalamanUser()),
              );
            }
            return;
          }

          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Kategori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Akun',
          ),
        ]
      ),
    );
  }
}