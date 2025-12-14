import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000';

  static Future<Map<String, dynamic>> predictOdds({
    required double homeStrength,
    required double awayStrength,
    required double homeGoals,
    required double awayGoals,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/predict'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'home_strength': homeStrength,
        'away_strength': awayStrength,
        'home_avg_goals': homeGoals,
        'away_avg_goals': awayGoals,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch odds');
    }
  }
}

