class Logement {
  final String id;
  final String code;
  final String adresse;
  final double loyer;
  final String statut;

  Logement({
    required this.id,
    required this.code,
    required this.adresse,
    required this.loyer,
    required this.statut,
  });

  factory Logement.fromJson(Map<String, dynamic> json) {
    return Logement(
      id: json['id'],
      code: json['code'],
      adresse: json['adresse'],
      loyer: (json['loyer'] as num).toDouble(),
      statut: json['statut'],
    );
  }
}
