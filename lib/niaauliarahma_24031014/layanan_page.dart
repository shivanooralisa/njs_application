import 'package:flutter/material.dart';
import 'pembayaran_page.dart';

class LayananPage extends StatefulWidget {
  const LayananPage({super.key});

  @override
  State<LayananPage> createState() => _LayananPageState();
}

class _LayananPageState extends State<LayananPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    const primaryBrown = Color(0xFF9B2F00);
    const tealAccent = Color(0xFF006A63);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Pesan & Booking',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),

        // Info jadwal / kendaraan singkat
        const Row(
          children: [
            Icon(Icons.event_available, size: 16, color: tealAccent),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                'Sesi 17:00 • Toyota Raize • B 1842 KJP',
                style: TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Tab layanan
        Row(
          children: [
            _btnTab(0, 'Mini Gym'),
            const SizedBox(width: 8),
            _btnTab(1, 'Cafe'),
            const SizedBox(width: 8),
            _btnTab(2, 'Car Wash'),
          ],
        ),
        const SizedBox(height: 14),

        // Catatan pesanan / member / promo aktif
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3EE),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: primaryBrown.withValues(alpha: 0.25)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Promo Aktif: Diskon Paket Terpadu -Rp 27.000 • Sisa Poin: 120 pts',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryBrown),
              ),
              SizedBox(height: 2),
              Text(
                'Catatan: less sugar untuk kopi • bawa sepatu gym & handuk sendiri.',
                style: TextStyle(fontSize: 12, color: Colors.black87),
              ),
            ],
          ),
        ),

        if (_tab == 0) ...[
          _itemCard('Sesi Mini Gym Reguler', '17:00 – 18:30 • Sisa 4 slot • Loker #14', 'Rp 45.000'),
          _itemCard('Sesi + Personal Trainer', 'Pendampingan 60 mnt', 'Rp 140.000'),
        ],
        if (_tab == 1) ...[
          _itemCard('Iced Oat Latte', 'Double shot arabika • 120 kkal • Pickup #3', 'Rp 32.000'),
          _itemCard('Protein Bowl', '38g Protein', 'Rp 48.000'),
        ],
        if (_tab == 2) ...[
          _itemCard('Cuci Salju Express + Vakum', 'Toyota Raize • Est. 25 mnt', 'Rp 65.000'),
        ],

        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3C2D28),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
          ),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PembayaranPage()),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('3 Item • Gym + Oat Latte + Car Wash'),
              Text(
                'Rp 115.000',
                style: TextStyle(color: Color(0xFFFFB59D), fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _btnTab(int i, String text) {
    final active = _tab == i;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: active ? const Color(0xFF9B2F00) : Colors.white,
          foregroundColor: active ? Colors.white : Colors.black,
        ),
        onPressed: () => setState(() => _tab = i),
        child: Text(text),
      ),
    );
  }

  Widget _itemCard(String title, String sub, String price) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        trailing: Text(
          price,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF9B2F00)),
        ),
      ),
    );
  }
}