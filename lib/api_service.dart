import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://alvj75.pythonanywhere.com";

  static Future<Map<String, dynamic>> predecir(
    Map<String, dynamic> datos,
  ) async {
    final url = Uri.parse('$baseUrl/predict');
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(datos),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error del servidor: ${response.statusCode}");
    }
  }
}
