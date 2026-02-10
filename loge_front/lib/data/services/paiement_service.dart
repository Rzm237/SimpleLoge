import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/paiement.dart';
import '../../core/constants/api_endpoints.dart';

class PaiementService {

  static Future<List<Paiement>> fetchPaiements() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.paiements),
    );

    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Paiement.fromJson(e)).toList();
    } else {
      throw Exception("Erreur lors du chargement des paiements");
    }
  }

  static Future<void> marquerCommePaye(String paiementId) async {
    final response = await http.put(
      Uri.parse("${ApiEndpoints.paiements}/$paiementId/payer"),
    );
    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");
    if (response.statusCode != 200) {
      throw Exception("Impossible de marquer le paiement comme payé");
    }
  }
}
