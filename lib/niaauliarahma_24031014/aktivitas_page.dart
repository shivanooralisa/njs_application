import 'package:flutter/material.dart';
import '../jesensutiyono_24031036/qr_page.dart';

class AktivitasPage extends StatelessWidget {
  const AktivitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Aktivitas Berjalan', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Car Wash • Bay 2 (Dibilas)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const Text('Toyota Raize • B 1842 KJP'),
                const SizedBox(height: 12),
                const LinearProgressIndicator(value: 0.75, color: Color(0xFF9B2F00)),
                const SizedBox(height: 8),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Antre → Salju → Bilas → Selesai', style: TextStyle(fontSize: 12)),
                    Text('12 mnt lagi', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF006A63))),
                  ],
                ),
              ],
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.fitness_center, color: Color(0xFF9B2F00)),
            title: const Text('Sesi Mini Gym (Check-in)'),
            subtitle: const Text('17:00 – 18:30 • Loker #14'),
            trailing: OutlinedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QrPage())),
              child: const Text('QR Akses'),
            ),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.local_cafe, color: Color(0xFF9B2F00)),
            title: Text('Cafe #C-204 (Disiapkan)'),
            subtitle: Text('Oat Latte & Protein Bowl • Pickup #3'),
            trailing: Text('~5 mnt', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}
