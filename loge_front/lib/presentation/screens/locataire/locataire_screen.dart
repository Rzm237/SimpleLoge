import 'package:flutter/material.dart';
import '../../../data/models/locataire.dart';
import '../../../data/services/locataire_service.dart';
import '../../widgets/locataire_card.dart';
import 'locataire_form_screen.dart';


class LocatairesScreen extends StatefulWidget {
  const LocatairesScreen({super.key});

  @override
  State<LocatairesScreen> createState() => _LocatairesScreenState();
}

class _LocatairesScreenState extends State<LocatairesScreen> {
  late Future<List<Locataire>> futureLocataires;

  @override
  void initState() {
    super.initState();
    futureLocataires = LocataireService.fetchLocataires();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      /// 🔷 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        title: const Text("Locataires"),
        leading: const Icon(Icons.group),
      ),

      body: SafeArea(
        child: Column(
          children: [
            /// 🔷 CARD STATISTIQUE
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              height: size.height * 0.17,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E40AF), Color(0xFF2563EB)],
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Total des locataires",
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 8),

                      /// ⬇️ TOTAL VIA FUTUREBUILDER
                      FutureBuilder<List<Locataire>>(
                        future: futureLocataires,
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) {
                            return const Text(
                              "...",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          }

                          return Text(
                            snapshot.data!.length.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const Icon(Icons.people, color: Colors.white54, size: 48),
                ],
              ),
            ),

            /// 👥 LISTE DES LOCATAIRES
            Expanded(
              child: FutureBuilder<List<Locataire>>(
                future: futureLocataires,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "Erreur : ${snapshot.error}",
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  final locataires = snapshot.data!;

                  if (locataires.isEmpty) {
                    return const Center(
                      child: Text("Aucun locataire trouvé"),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: locataires.length,
                    itemBuilder: (context, index) {
                      return LocataireCard(
                        locataire: locataires[index],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// ➕ AJOUT
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2563EB),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddLocataireScreen(),
            ),
          );

          // 🔄 Rafraîchir la liste après ajout
          if (result == true) {
            setState(() {
              futureLocataires = LocataireService.fetchLocataires();
            });
          }
        },
        child: const Icon(Icons.add),
      )
    );
  }
}
