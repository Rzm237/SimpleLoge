import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: const Color(0xFF2563EB),
      onTap: onTap,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Logements"),
        BottomNavigationBarItem(icon: Icon(Icons.group), label: "Locataires"),
        BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: "Paiements"),
      ],
    );
  }
}
