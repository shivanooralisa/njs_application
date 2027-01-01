import 'package:flutter/material.dart';

class KasirPage extends StatefulWidget {
  const KasirPage({super.key});

  @override
  State<KasirPage> createState() => _KasirPageState();
}

class _KasirPageState extends State<KasirPage> {
  int _pos = 1; 

  final List<_CafeOrder> _cafeOrders = [
    _CafeOrder(
      code: 'Order #C-204 • Pickup #3',
      items: 'Oat Latte (Less Ice) & Protein Bowl',
      status: 'Diproses',
      action: 'Siap Diambil',
    ),
    _CafeOrder(
      code: 'Order #C-205 • Dine-in',
      items: 'Kopi Gula Aren & Croissant',
      status: 'Menunggu',
      action: 'Mulai Buat',
    ),
  ];

  void _advanceCafeOrder(int index) {
    setState(() {
      final order = _cafeOrders[index];
      if (order.action == 'Mulai Buat') {
        order.status = 'Diproses';
        order.action = 'Siap Diambil';
      } else if (order.action == 'Siap Diambil') {
        order.status = 'Siap Diambil';
        order.action = 'Selesai';
      } else {
        order.status = 'Selesai';
        order.action = 'Arsip';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${order.code} → ${order.status}'),
          duration: const Duration(seconds: 1),
        ),
      );
    });
  }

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
            _taskCard(
              'Bay 2 • Sedang Dibilas',
              'Toyota Raize • B 1842 KJP',
              'Tandai Selesai',
              () {},
            ),
            _taskCard(
              'Bay 3 • Antrean #2',
              'Honda HR-V • B 9021 TRK',
              'Mulai Cuci',
              () {},
            ),
          ],
          if (_pos == 1) ...[
            for (int i = 0; i < _cafeOrders.length; i++)
              _taskCard(
                '${_cafeOrders[i].code} • ${_cafeOrders[i].status}',
                _cafeOrders[i].items,
                _cafeOrders[i].action,
                () => _advanceCafeOrder(i),
              ),
          ],
          if (_pos == 2)
            _taskCard(
              'Sesi 17:00 – 18:30',
              '12 / 16 Member Hadir',
              'Scan Member',
              () {},
            ),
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

  Widget _taskCard(
    String status,
    String title,
    String btn,
    VoidCallback onPressed,
  ) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(status),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF9B2F00),
            foregroundColor: Colors.white,
          ),
          onPressed: onPressed,
          child: Text(btn),
        ),
      ),
    );
  }
}

class _CafeOrder {
  _CafeOrder({
    required this.code,
    required this.items,
    required this.status,
    required this.action,
  });

  final String code;
  final String items;
  String status;
  String action;
}