import 'package:loge_front/data/models/Locataire.dart';

import 'logement.dart';

class Paiement {
  final String id;
  final DateTime mois;
  final int montant;
  final String statut;
  final Logement logement;
  final Locataire locataire;

  Paiement({
    required this.id,
    required this.mois,
    required this.montant,
    required this.statut,
    required this.logement,
    required this.locataire
  });

  factory Paiement.fromJson(Map<String, dynamic> json) {
    return Paiement(
      id: json['id'] ?? '',
      mois: DateTime.parse(json['mois']),
      montant: json['montant'] ?? 0,
      statut: json['statut'],
      logement: Logement.fromJson(json['logement'] ?? {}),
      locataire: Locataire.fromJson(json['locataire'] ?? {}),
    );
  }

  /// 🔥 RÈGLE MÉTIER
  bool get estPaye => montant >= logement.loyer;
}
