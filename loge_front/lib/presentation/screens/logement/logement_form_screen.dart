import 'package:flutter/material.dart';
import '../../../data/services/logement_service.dart';


class AddLogementScreen extends StatefulWidget {
  const AddLogementScreen({super.key});

  @override
  State<AddLogementScreen> createState() => _AddLogementScreenState();
}

class _AddLogementScreenState extends State<AddLogementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _adresseController = TextEditingController();
  final _loyerController = TextEditingController();


  String _status = "Disponible";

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
        title: const Text("Ajouter un logement"),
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
                    "Remplissez les informations du logement",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Nom logement
                  _label("Nom ou code du logement"),
                  _input(
                    controller: _codeController,
                    hint: "Ex: Appartement A1",
                    icon: Icons.home_rounded,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Champ requis" : null,
                  ),

                  const SizedBox(height: 16),

                  /// Adresse
                  _label("Adresse"),
                  _input(
                    controller: _adresseController,
                    hint: "Ex: 123 Rue de la Paix, Paris",
                    icon: Icons.location_on_outlined,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Champ requis" : null,
                  ),

                  const SizedBox(height: 16),

                  /// Loyer
                  _label("Loyer mensuel"),
                  TextFormField(
                    controller: _loyerController,
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Champ requis" : null,
                    decoration: InputDecoration(
                      hintText: "1200",
                      prefixIcon:
                      const Icon(Icons.attach_money_rounded),
                      suffixText: "€ / mois",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// Statut
                  _label("Statut du logement"),
                  DropdownButtonFormField<String>(
                    value: _status,
                    decoration: InputDecoration(
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          SizedBox(width: 12),
                          Icon(Icons.check_circle, color: Colors.green),
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: "Disponible",
                        child: Text("Disponible"),
                      ),
                      DropdownMenuItem(
                        value: "Occupé",
                        child: Text("Occupé"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _status = value!;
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
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {

                          final success = await LogementService.createLogement(
                            code: _codeController.text,
                            adresse: _adresseController.text,
                            loyer: int.parse(_loyerController.text),
                            statut: _status == "Disponible" ? "DISPONIBLE" : "OCCUPE",
                          );

                          if (success) {
                            Navigator.pop(context, true); // ← important
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Erreur lors de l'ajout du logement")),
                            );
                          }
                        }
                      },
                      child: const Text(
                        "Enregistrer",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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