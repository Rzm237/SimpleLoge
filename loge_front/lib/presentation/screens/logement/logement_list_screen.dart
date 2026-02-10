import 'package:flutter/material.dart';
import '../../widgets/property_card.dart';
import '../../widgets/floating_nav_bar.dart';
import '../../../data/services/logement_service.dart';
import '../../../data/models/logement.dart';
import 'logement_form_screen.dart';


class LogementsScreen extends StatefulWidget {
  const LogementsScreen({super.key});

  @override
  State<LogementsScreen> createState() => _LogementsScreenState();
}

class _LogementsScreenState extends State<LogementsScreen> {
  int _currentIndex = 0;

  late Future<List<Logement>> logementsFuture;

  @override
  void initState() {
    super.initState();
    logementsFuture = LogementService.fetchLogements();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E40AF),
        title: const Text("Mes logements"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1E40AF),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddLogementScreen(),
            ),
          );

          // 🔄 Rafraîchir la liste après ajout
          if (result == true) {
            setState(() {
              logementsFuture = LogementService.fetchLogements();
            });
          }
        },
        child: const Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      body: SafeArea(
        child: FutureBuilder<List<Logement>>(
          future: logementsFuture,
          builder: (context, snapshot) {

            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return const Center(
                child: Text("Erreur lors du chargement des logements"),
              );
            }

            final logements = snapshot.data!;
            final total = logements.length;
            final disponibles =
                logements.where((l) => l.statut == "DISPONIBLE").length;
            final occupes = total - disponibles;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// 🔹 Résumé dynamique
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E40AF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Total des logements",
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        total.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text("Disponibles : $disponibles",
                              style: const TextStyle(color: Colors.white)),
                          const SizedBox(width: 20),
                          Text("Occupés : $occupes",
                              style: const TextStyle(color: Colors.white)),
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// 🔹 Liste dynamique
                ...logements.map((logement) {
                  return PropertyCard(
                    title: logement.code,
                    address: logement.adresse,
                    price: logement.loyer,
                    available: logement.statut == "DISPONIBLE",
                  );
                }).toList(),

                const SizedBox(height: 80),
              ],
            );
          },
        ),
      ),
    );
  }
}
