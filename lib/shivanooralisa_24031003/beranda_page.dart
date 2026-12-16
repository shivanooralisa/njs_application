import 'package:flutter/material.dart';
import '../niaauliarahma_24031014/pembayaran_page.dart';

class BerandaPage extends StatefulWidget {
  final VoidCallback onKeLayanan;
  final VoidCallback onKeAktivitas;
  const BerandaPage({
    super.key,
    required this.onKeLayanan,
    required this.onKeAktivitas,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  bool _adaAktivitasBerjalan = false;
  String _judulAktivitas = '';
  String _detailAktivitas = '';

  void _jalankanPaketHemat() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PembayaranPage()),
    );

    setState(() {
      _adaAktivitasBerjalan = true;
      _judulAktivitas = 'Paket 3-in-1 • Bay 2 (Diproses)';
      _detailAktivitas = 'Gym + Oat Latte + Cuci Raize • Est. 12 mnt';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Halo, User', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Buka 08.00 s/d 22.00', style: TextStyle(color: Color(0xFF006A63), fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: _adaAktivitasBerjalan
              ? ListTile(
                  onTap: widget.onKeAktivitas,
                  leading: const Icon(Icons.autorenew, color: Color(0xFF006A63)),
                  title: Text(_judulAktivitas, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(_detailAktivitas),
                  trailing: const Icon(Icons.chevron_right),
                )
              : ListTile(
                  onTap: widget.onKeLayanan,
                  leading: const Icon(Icons.hourglass_empty, color: Colors.grey),
                  title: const Text(
                    'Belum ada aktivitas berjalan',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
                  ),
                  subtitle: const Text('Pilih layanan atau paket di bawah untuk memulai'),
                  trailing: const Icon(Icons.add_circle_outline, color: Color(0xFF9B2F00)),
                ),
        ),
        const SizedBox(height: 20),
        const Text('Pilih Layanan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            onTap: widget.onKeLayanan,
            leading: const Icon(Icons.fitness_center, color: Color(0xFF9B2F00)),
            title: const Text('Mini Gym'),
            subtitle: const Text('Sesi 90 mnt • Mulai Rp 45.000'),
            trailing: const Icon(Icons.chevron_right),
          ),
        ),
        Card(
          child: ListTile(
            onTap: widget.onKeLayanan,
            leading: const Icon(Icons.local_cafe, color: Color(0xFF006A63)),
            title: const Text('Cafe & Protein'),
            subtitle: const Text('Kopi & bowl • Mulai Rp 28.000'),
            trailing: const Icon(Icons.chevron_right),
          ),
        ),
        Card(
          child: ListTile(
            onTap: widget.onKeLayanan,
            leading: const Icon(Icons.local_car_wash, color: Color(0xFF006A63)),
            title: const Text('Car Wash'),
            subtitle: const Text('Cuci salju • Mulai Rp 65.000'),
            trailing: const Icon(Icons.chevron_right),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF3C2D28),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Paket Hemat 3-in-1', style: TextStyle(color: Color(0xFFFFB59D), fontSize: 12)),
                  Text('Gym + Kopi + Cuci Mobil', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text('Rp 115.000', style: TextStyle(color: Color(0xFFFFB59D), fontWeight: FontWeight.bold)),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9B2F00),
                  foregroundColor: Colors.white,
                ),
                onPressed: _jalankanPaketHemat,
                child: const Text('Pesan Paket'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}