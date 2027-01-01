import 'package:flutter/material.dart';

class BerandaPage extends StatelessWidget {
  final VoidCallback onKeLayanan;
  final VoidCallback onKeAktivitas;
  const BerandaPage({
    super.key,
    required this.onKeLayanan,
    required this.onKeAktivitas,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        // Hero Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1B4332),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFC59B5F)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Buka 08.00 – 22.00 • Gold Member',
                  style: TextStyle(color: Color(0xFFE3C082), fontSize: 11.5)),
              SizedBox(height: 8),
              Text('Halo, Shiva',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800)),
              SizedBox(height: 4),
              Text('Gym, Cafe, dan Car Wash dalam satu aplikasi.',
                  style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('Pilih Layanan',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),

        _card('Mini Gym', 'Sesi latihan & trainer', 'lib/img/gym.png',
            Icons.fitness_center, onKeLayanan),
        _card('Cafe & Protein', 'Kopi & protein bowl', 'lib/img/cafe.png',
            Icons.local_cafe, onKeLayanan),
        _card('Car Wash', 'Cuci salju & vakum', 'lib/img/carwash.png',
            Icons.local_car_wash, onKeLayanan),

        const SizedBox(height: 8),
        ListTile(
          onTap: onKeAktivitas,
          tileColor: const Color(0xFF1E1D1B),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: const Icon(Icons.schedule_rounded, color: Color(0xFFE3C082)),
          title: const Text('Cek Aktivitas Berjalan',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFFE3C082)),
        ),
      ],
    );
  }

  Widget _card(String judul, String sub, String img, IconData icon,
      VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6DFD3)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            img,
            width: 52,
            height: 52,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 52,
              height: 52,
              color: const Color(0xFFEEE9DF),
              child: Icon(icon, color: const Color(0xFF1B4332)),
            ),
          ),
        ),
        title: Text(judul,
            style: const TextStyle(
                fontWeight: FontWeight.w800, color: Color(0xFF1E1D1B))),
        subtitle: Text(sub,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF6B655B))),
        trailing: const Icon(Icons.chevron_right, color: Color(0xFF1E1D1B)),
      ),
    );
  }
}