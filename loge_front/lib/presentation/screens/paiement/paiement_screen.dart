import 'package:flutter/material.dart';
import '../../../data/models/paiement.dart';
import '../../widgets/paiement_card.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../../data/services/paiement_service.dart';

class PaiementsScreen extends StatefulWidget {
  const PaiementsScreen({super.key});

  @override
  State<PaiementsScreen> createState() => _PaiementsScreenState();
}

class _PaiementsScreenState extends State<PaiementsScreen> {
  late Future<List<Paiement>> paiementsFuture;

  @override
  void initState() {
    super.initState();
    paiementsFuture = PaiementService.fetchPaiements();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        title: const Text("Paiements"),
        leading: const Icon(Icons.receipt_long),
      ),
      body: SafeArea(
        child: FutureBuilder<List<Paiement>>(
          future: paiementsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return const Center(child: Text("Erreur lors du chargement"));
            }

            final paiements = snapshot.data!;

            final payes =
            paiements.where((p) => p.statut == "PAYE").toList();
            final impayes =
            paiements.where((p) => p.statut == "IMPAYE").toList();

            final totalPayes =
            payes.fold<int>(0, (sum, p) => sum + p.montant);
            final totalImpayes =
            impayes.fold<int>(0, (sum, p) => sum + p.montant);

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                /// 🔹 STATS
                Row(
                  children: [
                    _statCard(
                      title: "Payés",
                      montant: "${totalPayes}€",
                      sousTitre: "${payes.length} paiements",
                      couleur: Colors.green,
                      icon: Icons.check_circle,
                    ),
                    const SizedBox(width: 12),
                    _statCard(
                      title: "Impayés",
                      montant: "${totalImpayes}€",
                      sousTitre: "${impayes.length} paiements",
                      couleur: Colors.red,
                      icon: Icons.warning,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                /// 🔹 LISTE DES PAIEMENTS
                ...paiements.map((p) {
                  return PaiementCard(
                    paiement: p,
                    onMarquerPaye: p.statut == "IMPAYE"
                        ? () async {
                      await PaiementService.marquerCommePaye(p.id);
                      setState(() {
                        paiementsFuture =
                            PaiementService.fetchPaiements();
                      });
                    }
                        : null,
                  );
                }).toList(),
              ],
            );
          },
        ),
      )
    );
  }

  Widget _statCard({
    required String title,
    required String montant,
    required String sousTitre,
    required Color couleur,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 140,
        decoration: BoxDecoration(
          color: couleur,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: Colors.white),
            Text(title, style: const TextStyle(color: Colors.white)),
            Text(
              montant,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(sousTitre,
                style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
