import 'package:loge_front/data/models/logement.dart';

class Locataire {
  final String? id;
  final String nom;
  final String telephone;
  final Logement logement;

  Locataire({
    required this.id,
    required this.nom,
    required this.telephone,
    required this.logement,
  });

  factory Locataire.fromJson(Map<String, dynamic> json) {
    return Locataire(
      id: json['id'],
      nom: json['nom'],
      telephone: json['telephone'],
      logement: Logement.fromJson(json['logement'] ?? {}),
    );
  }
}
