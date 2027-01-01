import 'package:flutter/material.dart';
import 'shivanooralisa_24031003/njs_appbar.dart';
import 'shivanooralisa_24031003/njs_bottom_nav.dart';
import 'shivanooralisa_24031003/beranda_page.dart';
import 'niaauliarahma_24031014/layanan_page.dart';
import 'niaauliarahma_24031014/aktivitas_page.dart';
import 'jesensutiyono_24031036/member_page.dart';
import 'jesensutiyono_24031036/qr_page.dart';

void main() => runApp(const NjsZoneApp());

class NjsZoneApp extends StatelessWidget {
  const NjsZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NJS Zone',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F4EF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B4332),
          primary: const Color(0xFF1B4332),
          secondary: const Color(0xFFC59B5F),
        ),
      ),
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
      body: IndexedStack(index: _index, children: pages),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1B4332),
        foregroundColor: const Color(0xFFF5E6C8),
        shape: const CircleBorder(side: BorderSide(color: Color(0xFFC59B5F))),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const QrPage()),
        ),
        child: const Icon(Icons.qr_code_scanner_rounded),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: NjsBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}