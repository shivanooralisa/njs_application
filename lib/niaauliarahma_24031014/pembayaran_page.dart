import 'package:flutter/material.dart';

class PembayaranPage extends StatefulWidget {
  final VoidCallback? onSelesaiBayar;

  const PembayaranPage({super.key, this.onSelesaiBayar});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  int _metode = 0;

  @override
  Widget build(BuildContext context) {
    const primaryBrown = Color(0xFF9B2F00);
    const tealAccent = Color(0xFF006A63);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F6),
        foregroundColor: Colors.black,
        title: const Text('Detail Pembayaran'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Identitas transaksi
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Invoice', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      Text('#NJS-20270101-09', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Tanggal & Jam', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      Text('1 Jan 2027 • 10:04 WIB', style: TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const Text('Ringkasan Pesanan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                ListTile(
                  title: Text('Sesi Mini Gym Reguler (17:00 – 18:30)'),
                  trailing: Text('Rp 45.000'),
                ),
                ListTile(
                  title: Text('Iced Oat Latte'),
                  trailing: Text('Rp 32.000'),
                ),
                ListTile(
                  title: Text('Cuci Salju Express + Vakum • Raize'),
                  trailing: Text('Rp 65.000'),
                ),
                Divider(),
                ListTile(
                  title: Text('Diskon Paket Terpadu'),
                  trailing: Text('-Rp 27.000', style: TextStyle(color: tealAccent)),
                ),
                ListTile(
                  title: Text('Total Tagihan', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Text(
                    'Rp 115.000',
                    style: TextStyle(fontWeight: FontWeight.bold, color: primaryBrown),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Metode Pembayaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          RadioListTile<int>(
            value: 0,
            groupValue: _metode,
            activeColor: primaryBrown,
            onChanged: (v) => setState(() => _metode = v!),
            title: const Text('QRIS Instan'),
            subtitle: const Text('Bebas biaya admin'),
          ),
          RadioListTile<int>(
            value: 1,
            groupValue: _metode,
            activeColor: primaryBrown,
            onChanged: (v) => setState(() => _metode = v!),
            title: const Text('Bayar di Kasir'),
            subtitle: const Text('Tunai atau EDC saat tiba'),
          ),
          const SizedBox(height: 8),

          // Petunjuk sesuai metode terpilih
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F6F6),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black12),
            ),
            child: _metode == 0
                ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Petunjuk QRIS Instan', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Kode Bayar: QRIS-NJS-0109 • Batas waktu: 10 menit.'),
                      Text('Scan kode di aplikasi e-wallet/m-banking sebelum menekan Bayar.'),
                    ],
                  )
                : const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Petunjuk Bayar di Kasir', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Tunjukkan #NJS-20270101-09 dan konfirmasi di meja staf (Budi).'),
                      Text('Antrean Car Wash & Cafe diproses setelah pembayaran tercatat.'),
                    ],
                  ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBrown,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () => _tampilkanKonfirmasi(context),
          child: const Text('Bayar Rp 115.000'),
        ),
      ),
    );
  }

  void _tampilkanKonfirmasi(BuildContext context) {
    final metodeLabel = _metode == 0 ? 'QRIS Instan' : 'Bayar di Kasir';
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Pesanan Masuk Antrean'),
        content: Text(
          'Invoice #NJS-20270101-09 ($metodeLabel) sudah tercatat. '
          'Silakan pantau progres Car Wash, Gym, dan Cafe di tab Aktivitas.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogCtx);
              Navigator.pop(context);
              widget.onSelesaiBayar?.call();
            },
            child: const Text('Ke Aktivitas'),
          ),
        ],
      ),
    );
  }
}