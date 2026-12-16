import 'package:flutter/material.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  int _metode = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F6),
        foregroundColor: Colors.black,
        title: const Text('Detail Pembayaran'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Ringkasan Pesanan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                ListTile(title: Text('Mini Gym (17:00)'), trailing: Text('Rp 45.000')),
                ListTile(title: Text('Iced Oat Latte'), trailing: Text('Rp 32.000')),
                ListTile(title: Text('Cuci Salju • Raize'), trailing: Text('Rp 65.000')),
                Divider(),
                ListTile(
                  title: Text('Diskon Paket Terpadu'),
                  trailing: Text('-Rp 27.000', style: TextStyle(color: Color(0xFF006A63))),
                ),
                ListTile(
                  title: Text('Total Tagihan', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Text('Rp 115.000', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF9B2F00))),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Metode Pembayaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          RadioListTile(
            value: 0,
            groupValue: _metode,
            activeColor: const Color(0xFF9B2F00),
            onChanged: (v) => setState(() => _metode = v!),
            title: const Text('QRIS Instan'),
            subtitle: const Text('Bebas biaya admin'),
          ),
          RadioListTile(
            value: 1,
            groupValue: _metode,
            activeColor: const Color(0xFF9B2F00),
            onChanged: (v) => setState(() => _metode = v!),
            title: const Text('Bayar di Kasir'),
            subtitle: const Text('Tunai atau EDC saat tiba'),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF9B2F00),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text('Bayar Rp 115.000'),
        ),
      ),
    );
  }
}
