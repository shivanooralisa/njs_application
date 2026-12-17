import 'package:flutter/material.dart';

class NjsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onPoinTap;
  const NjsAppBar({super.key, required this.onPoinTap});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFFFF8F6),
      foregroundColor: const Color(0xFF261814),
      elevation: 0,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('NJS Zone', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text('Kemang Hub', style: TextStyle(fontSize: 12, color: Colors.brown)),
        ],
      ),
      actions: [
        TextButton.icon(
          onPressed: onPoinTap,
          icon: const Icon(Icons.stars, color: Color(0xFF9B2F00), size: 18),
          label: const Text('1.250 Poin', style: TextStyle(color: Color(0xFF261814))),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }
}