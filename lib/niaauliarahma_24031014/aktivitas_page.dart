import 'package:flutter/material.dart';
import '../jesensutiyono_24031036/qr_page.dart';
import 'pembayaran_page.dart';

class AktivitasPage extends StatefulWidget {
  const AktivitasPage({super.key});

  @override
  State<AktivitasPage> createState() => _AktivitasPageState();
}

class _AktivitasPageState extends State<AktivitasPage> {
  bool _gymDibatalkan = false;
  bool _cafeDibatalkan = false;

  @override
  Widget build(BuildContext context) {
    const primaryBrown = Color(0xFF9B2F00);
    const tealAccent = Color(0xFF006A63);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Aktivitas Berjalan',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // 1. Car Wash - Sedang Berjalan
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Car Wash • Bay 2 (Dibilas)',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    _statusChip('Sedang Berjalan', primaryBrown),
                  ],
                ),
                const SizedBox(height: 4),
                const Text('Toyota Raize • B 1842 KJP • #NJS-20270101-09'),
                const SizedBox(height: 12),
                const LinearProgressIndicator(value: 0.75, color: primaryBrown),
                const SizedBox(height: 8),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Antre → Salju → Bilas → Selesai', style: TextStyle(fontSize: 12)),
                    Text(
                      '12 mnt lagi',
                      style: TextStyle(fontWeight: FontWeight.bold, color: tealAccent),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => _bukaStruk(context, 'Car Wash • Bay 2', 'Rp 65.000'),
                    child: const Text('Detail Struk'),
                  ),
                ),
              ],
            ),
          ),
        ),

        // 2. Mini Gym - Menunggu Check-in
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.fitness_center, color: primaryBrown),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Sesi Mini Gym Reguler',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    _statusChip(
                      _gymDibatalkan ? 'Dibatalkan' : 'Menunggu Check-in',
                      _gymDibatalkan ? Colors.grey : const Color(0xFFB25E00),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text('17:00 – 18:30 • Loker #14'),
                const SizedBox(height: 10),
                if (!_gymDibatalkan)
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      FilledButton.tonal(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const QrPage()),
                        ),
                        child: const Text('QR Akses'),
                      ),
                      TextButton(
                        onPressed: () => _bukaStruk(context, 'Mini Gym • Loker #14', 'Rp 45.000'),
                        child: const Text('Detail Struk'),
                      ),
                      TextButton(
                        onPressed: () => _infoSnack(context, 'Jadwal sesi diubah ke 18:30 – 20:00'),
                        child: const Text('Ubah Jadwal'),
                      ),
                      TextButton(
                        onPressed: () => setState(() => _gymDibatalkan = true),
                        child: const Text('Batalkan', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  )
                else
                  const Text(
                    'Sesi dibatalkan. Refund/poin diproses kasir.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
              ],
            ),
          ),
        ),

        // 3. Cafe - Disiapkan
        Card(
          margin: const EdgeInsets.only(bottom: 20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.local_cafe, color: primaryBrown),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Cafe #C-204',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    _statusChip(
                      _cafeDibatalkan ? 'Dibatalkan' : 'Disiapkan',
                      _cafeDibatalkan ? Colors.grey : tealAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text('Iced Oat Latte • Pickup #3 • Est. ~5 mnt'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    TextButton(
                      onPressed: () => _bukaStruk(context, 'Cafe #C-204 • Pickup #3', 'Rp 32.000'),
                      child: const Text('Detail Struk'),
                    ),
                    if (!_cafeDibatalkan)
                      TextButton(
                        onPressed: () => setState(() => _cafeDibatalkan = true),
                        child: const Text('Batalkan', style: TextStyle(color: Colors.red)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Riwayat Selesai (ringkas)
        const Text(
          'Riwayat Selesai',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const Icon(Icons.check_circle, color: tealAccent),
            title: const Text('Car Wash • Cuci Salju Express'),
            subtitle: const Text('Selesai • 28 Des 2026 • #NJS-20261228-04'),
            trailing: TextButton(
              onPressed: () => _bukaStruk(context, 'Car Wash (28 Des)', 'Rp 65.000'),
              child: const Text('Struk'),
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.check_circle, color: tealAccent),
            title: const Text('Cafe #C-188 • Oat Latte & Protein Bowl'),
            subtitle: const Text('Diambil • 28 Des 2026 • Pickup #1'),
            trailing: TextButton(
              onPressed: () => _bukaStruk(context, 'Cafe #C-188 (28 Des)', 'Rp 32.000 + Rp 48.000'),
              child: const Text('Struk'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  void _bukaStruk(BuildContext context, String item, String nominal) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Detail Struk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Layanan: $item'),
            Text('Nominal: $nominal'),
            const Text('Status Pembayaran: Lunas'),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PembayaranPage()));
                },
                child: const Text('Lihat Ringkasan Pembayaran'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _infoSnack(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }
}