import 'package:flutter/material.dart';
import 'kasir_page.dart';

class MemberPage extends StatelessWidget {
  const MemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(radius: 26, child: Icon(Icons.person)),
          title: Text('Raka Pratama', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          subtitle: Text('NJS Gold Member • NJS-0841'),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF3C2D28), borderRadius: BorderRadius.circular(12)),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kartu Akses Terpadu', style: TextStyle(color: Color(0xFFFFB59D), fontSize: 12)),
                  Text('Gym, Cafe & Car Wash', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('1.250 Poin • Aktif s/d 30 Jan 2027', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
              Icon(Icons.qr_code_2, color: Colors.white, size: 60),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('Tukar Poin NJS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Card(
          child: ListTile(
            title: const Text('Gratis Kopi Gula Aren'),
            subtitle: const Text('300 Poin'),
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF9B2F00), foregroundColor: Colors.white),
              onPressed: () {},
              child: const Text('Tukar'),
            ),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Diskon 50% Cuci Salju'),
            subtitle: const Text('500 Poin'),
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF9B2F00), foregroundColor: Colors.white),
              onPressed: () {},
              child: const Text('Tukar'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KasirPage())),
          icon: const Icon(Icons.storefront),
          label: const Text('Buka Mode Kasir & Staf'),
        ),
      ],
    );
  }
}
