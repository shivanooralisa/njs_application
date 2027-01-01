import 'package:flutter/material.dart';

class NjsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onPoinTap;
  const NjsAppBar({super.key, required this.onPoinTap});

  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF7F4EF),
      foregroundColor: const Color(0xFF1E1D1B),
      elevation: 0,
      title: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'lib/img/njs.png',
              width: 34,
              height: 34,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.storefront, color: Color(0xFF1B4332)),
            ),
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('NJS Zone',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              Text('Cabang Banjarmasin',
                  style: TextStyle(fontSize: 11, color: Color(0xFF7A7267))),
            ],
          ),
        ],
      ),
      actions: [
        ActionChip(
          onPressed: onPoinTap,
          backgroundColor: const Color(0xFF1E1D1B),
          side: const BorderSide(color: Color(0xFFC59B5F)),
          avatar: const Icon(Icons.workspace_premium,
              color: Color(0xFFE3C082), size: 16),
          label: const Text('1.250 Poin',
              style: TextStyle(color: Color(0xFFF7F4EF), fontSize: 11)),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}