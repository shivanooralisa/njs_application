import 'package:flutter/material.dart';

class BerandaPage extends StatelessWidget {
  final VoidCallback onKeLayanan, onKeAktivitas;
  const BerandaPage({super.key, required this.onKeLayanan, required this.onKeAktivitas});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
      children: [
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
              Text('Member Aktif • 08.00 – 22.00', style: TextStyle(color: Color(0xFFE3C082), fontSize: 11.5)),
              SizedBox(height: 6),
              Text('Halo, User', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
              Text('Siap nemenin rutinitasmu hari ini.', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('Pilih Layanan', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        _banner('Mini Gym', 'Latihan reguler & personal training', 'lib/img/gym.png'),
        _banner('Cafe & Protein', 'Minuman pilihan & menu tinggi protein', 'lib/img/cafe.png'),
        _banner('Car Wash', 'Cuci eksterior & vakum interior', 'lib/img/carwash.png'),
        const SizedBox(height: 6),
        ListTile(
          onTap: onKeAktivitas,
          tileColor: const Color(0xFF1E1D1B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: const Icon(Icons.schedule_rounded, color: Color(0xFFE3C082)),
          title: const Text('Cek Aktivitas Berjalan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFFE3C082)),
        ),
      ],
    );
  }

  Widget _banner(String judul, String sub, String img) {
    return GestureDetector(
      onTap: onKeLayanan,
      child: Container(
        height: 110,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [Colors.black.withOpacity(0.8), Colors.black.withOpacity(0.2)],
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(judul, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                    Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_rounded, color: Color(0xFFE3C082)),
            ],
          ),
        ),
      ),
    );
  }
}