import 'dart:convert';
import 'package:http/http.dart' as http;

class AICategorizationService {
  static const String apiKey = "your_openai_api_key";

  static Future<String> categorizeExpense(String description) async {
    final response = await http.post(
      Uri.parse("https://api.openai.com/v1/completions"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $apiKey",
      },
      body: jsonEncode({
        "model": "text-davinci-003",
        "prompt": "Categorize this expense: '$description'. Categories: Food, Travel, Shopping, Bills, Entertainment, Others.",
        "max_tokens": 10
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["choices"][0]["text"].trim();
    } else {
      return "Others";
    }
  }
}
