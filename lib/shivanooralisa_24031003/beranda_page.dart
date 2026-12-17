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
      padding: const EdgeInsets.all(16),
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, User',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF261814),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Mau pilih layanan apa hari ini?',
                  style: TextStyle(fontSize: 13, color: Color(0xFF59413A)),
                ),
              ],
            ),
            Text(
              'Buka s/d 22.00',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF006A63),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // 3 Kartu Layanan — sudah pakai gambar dari lib/img/
        _kartuLayanan(
          judul: 'Mini Gym',
          sub: 'lihat paket coaching gym or personal trainer',
          gambar: 'lib/img/gym.png',
          iconCadangan: Icons.fitness_center,
          warna: const Color(0xFF9B2F00),
          bg: const Color(0xFFFFE9E3),
          onTap: onKeLayanan,
        ),
        const SizedBox(height: 12),
        _kartuLayanan(
          judul: 'Cafe & Protein',
          sub: 'Daftar menu',
          gambar: 'lib/img/cafe.png',
          iconCadangan: Icons.local_cafe,
          warna: const Color(0xFF006A63),
          bg: const Color(0xFFDFF7F4),
          onTap: onKeLayanan,
        ),
        const SizedBox(height: 12),
        _kartuLayanan(
          judul: 'Car Wash',
          sub: 'Lihat paket',
          gambar: 'lib/img/carwash.png',
          iconCadangan: Icons.local_car_wash,
          warna: const Color(0xFF1D4ED8),
          bg: const Color(0xFFE0ECFF),
          onTap: onKeLayanan,
        ),
      ],
    );
  }

  Widget _kartuLayanan({
    required String judul,
    required String sub,
    required String gambar,
    required IconData iconCadangan,
    required Color warna,
    required Color bg,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE1BFB5)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            gambar,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 56,
              height: 56,
              color: bg,
              child: Icon(iconCadangan, color: warna, size: 26),
            ),
          ),
        ),
        title: Text(
          judul,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF261814),
          ),
        ),
        subtitle: Text(
          sub,
          style: const TextStyle(fontSize: 13, color: Color(0xFF59413A)),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 16,
          color: Color(0xFF59413A),
        ),
      ),
    );
  }
}