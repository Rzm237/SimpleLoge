import 'package:flutter/material.dart';
import '../../../data/services/locataire_service.dart';
import '../../../data/services/logement_service.dart';
import '../../../data/models/logement.dart';


class AddLocataireScreen extends StatefulWidget {
  const AddLocataireScreen({super.key});

  @override
  State<AddLocataireScreen> createState() => _AddLocataireScreenState();
}

class _AddLocataireScreenState extends State<AddLocataireScreen> {
  final _formKey = GlobalKey<FormState>();
  final nomController = TextEditingController();
  final telephoneController = TextEditingController();

  List<Logement> logements = [];
  Logement? selectedLogement;

  // String _status = "Disponible";

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadLogements();
  }

  Future<void> loadLogements() async {
    final data = await LogementService.fetchLogements();
    setState(() {
      logements = data;
    });
  }

  Future<void> submit() async {
    if (!_formKey.currentState!.validate() || selectedLogement == null) {
      return;
    }

    setState(() => isLoading = true);

    try {
      await LocataireService.createLocataire(
        nom: nomController.text,
        telephone: telephoneController.text,
        logementId: selectedLogement!.id,
      );

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E40AF),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Ajouter un locataire"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Remplissez les informations du locataire",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Nom locataire
                  _label("Nom du locataire"),
                  _input(
                    controller: nomController,
                    hint: "Nom",
                    icon: Icons.person,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Champ requis" : null,
                  ),

                  const SizedBox(height: 16),

                  /// Adresse
                  _label("Telephone du locataire"),
                  _input(
                    controller: telephoneController,
                    hint: "Telephone",
                    icon: Icons.phone,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Champ requis" : null,
                  ),

                  const SizedBox(height: 16),



                  /// Statut
                  _label("Logement du locataire"),
                  DropdownButtonFormField<Logement>(
                    decoration: InputDecoration(
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          SizedBox(width: 12),
                          Icon(Icons.home_filled, color: Colors.green),
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      labelText: "Logement",
                    ),
                    items: logements
                        .map(
                          (logement) => DropdownMenuItem(
                        value: logement,
                        child: Text(logement.code),
                      ),
                    )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedLogement = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 28),

                  /// Enregistrer
                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E40AF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed:  isLoading ? null : submit,
                      child: isLoading
                        ? const CircularProgressIndicator()
                          : const Text("Enregistrer"),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// Annuler
                  SizedBox(
                    height: 52,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "Annuler",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      )
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _input({
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}