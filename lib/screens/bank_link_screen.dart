import 'package:flutter/material.dart';
import '../services/razorpay_service.dart';

class BankLinkScreen extends StatelessWidget {
  const BankLinkScreen({super.key}); 
  
  void _fetchTransactions(BuildContext context) async {
    try {
      List<Map<String, dynamic>> transactions = await RazorpayService.fetchTransactions();
       if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fetched ${transactions.length} transactions!")));
    } catch (e) {
       if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error fetching transactions")));
    }
  }

  @override
  Widget build(BuildContext context) {                                 
    return Scaffold(
      appBar: AppBar(title: Text("Link Bank Account")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _fetchTransactions(context),
          child: Text("Fetch Transactions"),
        ),
      ),
    );
  }
}
