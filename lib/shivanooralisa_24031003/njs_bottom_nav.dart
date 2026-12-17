import 'package:flutter/material.dart';

class NjsBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const NjsBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF9B2F00),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Layanan'),
        BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Aktivitas'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Member'),
      ],
    );
  }
}