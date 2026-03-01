import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseService {
  static Future<void> addExpense(String title, double amount, String category) async {
    await FirebaseFirestore.instance.collection("expenses").add({
      "title": title,
      "amount": amount,
      "category": category,
      "date": DateTime.now().toIso8601String(),
    });
  }

  static Stream<QuerySnapshot> getExpenses() {
    return FirebaseFirestore.instance.collection("expenses").snapshots();
  }

  static Future<void> deleteExpense(String id) async {
    await FirebaseFirestore.instance.collection("expenses").doc(id).delete();
  }
}
