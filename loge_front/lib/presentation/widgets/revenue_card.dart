import 'package:flutter/material.dart';

class RevenueCard extends StatelessWidget {
  const RevenueCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _box(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Revenus du mois",
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          const Text("7050€",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Collecté: 4450€"),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0.63,
            backgroundColor: Colors.grey.shade200,
            color: Colors.green,
          ),
          const SizedBox(height: 8),
          const Text("2600€ en attente", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  BoxDecoration _box() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
        ),
      ],
    );
  }
}
