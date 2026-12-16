import 'package:flutter/material.dart';

class QrPage extends StatelessWidget {
  const QrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F6),
        foregroundColor: Colors.black,
        title: const Text('QR Check-in'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: const Color(0xFF3C2D28), borderRadius: BorderRadius.circular(16)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('1 QR untuk Semua Layanan', style: TextStyle(color: Color(0xFFFFB59D))),
                const Text('Gym, Cafe & Car Wash', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: const Icon(Icons.qr_code_2, size: 160),
                ),
                const SizedBox(height: 16),
                const Text('NJS-2026-0841', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const Text(
                  'Tunjukkan di gate gym, kasir cafe, atau bay cuci',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
