import 'package:flutter/material.dart';
import '../../../data/models/paiement.dart';

class PaiementCard extends StatelessWidget {
  final Paiement paiement;
  final VoidCallback? onMarquerPaye;

  const PaiementCard({
    super.key,
    required this.paiement,
    this.onMarquerPaye,
  });

  @override
  Widget build(BuildContext context) {
    final estPaye = paiement.statut == "PAYE";

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: estPaye ? Colors.transparent : Colors.red.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              CircleAvatar(
                backgroundColor:
                estPaye ? Colors.green.shade100 : Colors.red.shade100,
                child: Icon(
                  estPaye ? Icons.check : Icons.warning,
                  color: estPaye ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      paiement.logement.code,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      paiement.locataire.nom,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Chip(
                label: Text(estPaye ? "Payé" : "Impayé"),
                backgroundColor: estPaye
                    ? Colors.green.shade100
                    : Colors.red.shade100,
              ),
            ],
          ),

          const Divider(height: 24),

          /// DÉTAILS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_month, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    "${paiement.mois.month}/${paiement.mois.year}",
                  ),
                ],
              ),
              Text(
                "${paiement.montant}€",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),

          if (!estPaye) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onMarquerPaye,
              child: const Text("Marquer comme payé"),
            ),
          ],
        ],
      ),
    );
  }
}
