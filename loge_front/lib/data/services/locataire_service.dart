import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_endpoints.dart';
import '../models/locataire.dart';

class LocataireService {
  static Future<List<Locataire>> fetchLocataires() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.locataires),
      headers: {
        "Content-Type": "application/json",
      },
    );

    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Locataire.fromJson(e)).toList();
    } else {
      throw Exception("Erreur lors du chargement des locataires");
    }
  }

  static Future<bool> createLocataire({
    required String nom,
    required String telephone,
    required String logementId,
  }) async {
    final response = await http.post(
      Uri.parse(ApiEndpoints.locataires),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "nom": nom,
        "telephone": telephone,
        "logementId": logementId
      }),
    );


    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");
    return response.statusCode == 200 || response.statusCode == 201;
  }
}
