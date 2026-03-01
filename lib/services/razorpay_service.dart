import 'dart:convert';
import 'package:http/http.dart' as http;

class RazorpayService {
  static const String _apiKey = "rzp_test_Weo7McbGZunuJ0";
  static const String _apiSecret = "Bw2RYHbqVkdFvovqarX5OJbr";

  static Future<List<Map<String, dynamic>>> fetchTransactions() async {
    final response = await http.get(
      Uri.parse("https://api.razorpay.com/v1/transactions"),
      headers: {
        "Authorization": "Basic ${base64Encode(utf8.encode("$_apiKey:$_apiSecret"))}",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data["items"]);
    } else {
      throw Exception("Failed to fetch transactions");
    }
  }
}
