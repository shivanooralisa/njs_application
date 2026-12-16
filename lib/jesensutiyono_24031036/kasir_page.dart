import 'package:flutter/material.dart';

class KasirPage extends StatefulWidget {
  const KasirPage({super.key});

  @override
  State<KasirPage> createState() => _KasirPageState();
}

class _KasirPageState extends State<KasirPage> {
  int _pos = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C2D28),
        foregroundColor: Colors.white,
        title: const Text('NJS Staf • Budi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              _tabBtn(0, 'Car Wash'),
              const SizedBox(width: 8),
              _tabBtn(1, 'Cafe'),
              const SizedBox(width: 8),
              _tabBtn(2, 'Mini Gym'),
            ],
          ),
          const SizedBox(height: 16),
          if (_pos == 0) ...[
            _taskCard('Bay 2 • Sedang Dibilas', 'Toyota Raize • B 1842 KJP', 'Tandai Selesai'),
            _taskCard('Bay 3 • Antrean #2', 'Honda HR-V • B 9021 TRK', 'Mulai Cuci'),
          ],
          if (_pos == 1) _taskCard('Order #C-204 • Pickup #3', 'Oat Latte & Protein Bowl', 'Siap Diambil'),
          if (_pos == 2) _taskCard('Sesi 17:00 – 18:30', '12 / 16 Member Hadir', 'Scan Member'),
        ],
      ),
    );
  }

  Widget _tabBtn(int i, String text) {
    final active = _pos == i;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: active ? const Color(0xFF9B2F00) : Colors.white,
          foregroundColor: active ? Colors.white : Colors.black,
        ),
        onPressed: () => setState(() => _pos = i),
        child: Text(text),
      ),
    );
  }

  Widget _taskCard(String status, String title, String btn) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(status),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF9B2F00), foregroundColor: Colors.white),
          onPressed: () {},
          child: Text(btn),
        ),
      ),
    );
  }
}
