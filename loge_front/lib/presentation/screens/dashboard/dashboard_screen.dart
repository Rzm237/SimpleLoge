import 'package:flutter/material.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/activity_tile.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/quick_action_card.dart';
import '../../widgets/revenue_card.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1E3A8A),
        titleSpacing: 16,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Bonjour,", style: TextStyle(fontSize: 14)),
            Text("SimpleLoge", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          )
        ],
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// 📊 VUE D'ENSEMBLE
            const Text("Vue d'ensemble",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 400 ? 3 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: const [
                StatCard(
                  icon: Icons.home,
                  title: "Total logements",
                  valeur: "6",
                  sub: "2 disponibles",
                  color: Colors.blue,
                ),
                StatCard(
                  icon: Icons.check_circle,
                  title: "Occupés",
                  valeur: "4",
                  sub: "67% taux",
                  color: Colors.green,
                ),
                StatCard(
                  icon: Icons.group,
                  title: "Locataires",
                  valeur: "5",
                  sub: "Actifs",
                  color: Colors.indigo,
                ),
                StatCard(
                  icon: Icons.warning,
                  title: "Impayés",
                  valeur: "3",
                  sub: "2600€",
                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// 💰 REVENUS
            const RevenueCard(),

            const SizedBox(height: 20),

            /// ⚡ ACTIONS RAPIDES
            const Text("Actions rapides",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Row(
              children: const [
                QuickActionCard(icon: Icons.add_home, label: "Ajouter\nlogement"),
                QuickActionCard(icon: Icons.person_add, label: "Ajouter\nlocataire"),
                QuickActionCard(icon: Icons.payments, label: "Paiements"),
                QuickActionCard(icon: Icons.settings, label: "Paramètres"),
              ],
            ),

            const SizedBox(height: 20),

            /// 🔔 ACTIVITÉ
            const Text("Activité récente",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            const ActivityTile(
              icon: Icons.check_circle,
              color: Colors.green,
              title: "Paiement reçu",
              subtitle: "Loft D7 - 1450€",
              time: "2j",
            ),
            const ActivityTile(
              icon: Icons.group,
              color: Colors.blue,
              title: "Nouveau locataire",
              subtitle: "Claire Moreau - Loft D7",
              time: "5j",
            ),
            const ActivityTile(
              icon: Icons.warning,
              color: Colors.red,
              title: "Loyer en retard",
              subtitle: "Studio B3 - 650€",
              time: "1 sem",
            ),
          ],
        ),
      ),

      /// ⬇️ BOTTOM BAR
      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (index) {},
      ),
    );
  }
}
