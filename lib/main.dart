import 'package:flutter/material.dart';
import 'shivanooralisa_24031003/njs_appbar.dart';
import 'shivanooralisa_24031003/njs_bottom_nav.dart';
import 'shivanooralisa_24031003/beranda_page.dart';
import 'niaauliarahma_24031014/layanan_page.dart';
import 'niaauliarahma_24031014/aktivitas_page.dart';
import 'jesensutiyono_24031036/member_page.dart';
import 'jesensutiyono_24031036/qr_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFFFF8F6)),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      BerandaPage(
        onKeLayanan: () => setState(() => _index = 1),
        onKeAktivitas: () => setState(() => _index = 2),
      ),
      const LayananPage(),
      const AktivitasPage(),
      const MemberPage(),
    ];

    return Scaffold(
      appBar: NjsAppBar(onPoinTap: () => setState(() => _index = 3)),
      body: pages[_index],
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF9B2F00),
        foregroundColor: Colors.white,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const QrPage()),
        ),
        child: const Icon(Icons.qr_code_scanner),
      ),
      bottomNavigationBar: NjsBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}