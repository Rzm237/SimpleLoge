import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_endpoints.dart';
import '../models/logement.dart';

class LogementService {
  static Future<List<Logement>> fetchLogements() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.logements),
      headers: {
        "Content-Type": "application/json",
      },
    );

    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Logement.fromJson(e)).toList();
    } else {
      throw Exception("Erreur API: ${response.statusCode}");
    }
  }


  static Future<bool> createLogement({
    required String code,
    required String adresse,
    required int loyer,
    required String statut,
  }) async {
    final response = await http.post(
      Uri.parse(ApiEndpoints.logements),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "code": code,
        "adresse": adresse,
        "loyer": loyer,
        "statut": statut.toUpperCase(), // DISPONIBLE / OCCUPE
      }),
    );

    return response.statusCode == 200 || response.statusCode == 201;
  }

}

