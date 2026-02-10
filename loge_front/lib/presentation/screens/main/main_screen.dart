import 'package:flutter/material.dart';
import '../logement/logement_list_screen.dart';
import '../paiement/paiement_screen.dart';
import '../locataire/locataire_screen.dart';
import '../../widgets/floating_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    LogementsScreen(),
    LocatairesScreen(),
    PaiementsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      /// 🧱 CONTENU DYNAMIQUE
      body: _screens[_currentIndex],

      /// ⬇️ NAVIGATION
      bottomNavigationBar: FloatingNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
