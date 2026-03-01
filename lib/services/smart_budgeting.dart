import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';

class SmartBudgetingService {
  static const String apiKey = "your_openai_api_key";

  static Future<String> generateBudgetAdvice() async {
    final expenses = await FirebaseFirestore.instance.collection("expenses").get();
    double totalSpent = expenses.docs.fold(0, (total, doc) => total + doc["amount"]);
    final response = await http.post(
      Uri.parse("https://api.openai.com/v1/completions"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $apiKey",
      },
      body: jsonEncode({
        "model": "text-davinci-003",
        "prompt": "Based on a total expense of ₹$totalSpent, suggest budget improvements and savings strategies.",
        "max_tokens": 100
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["choices"][0]["text"].trim();
    } else {
      return "Unable to generate budget insights at this time.";
    }
  }
}

