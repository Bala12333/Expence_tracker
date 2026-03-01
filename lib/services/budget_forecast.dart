import 'package:cloud_firestore/cloud_firestore.dart';

class BudgetForecastService {
  static Future<double> predictNextMonthExpense() async {
    final db = FirebaseFirestore.instance;
    final snapshot = await db.collection("expenses").get();

    double totalExpense = 0;
    int daysTracked = 0;
    
    for (var doc in snapshot.docs) {
      totalExpense += doc["amount"];
      daysTracked += 1;
    }

    double dailyAvg = totalExpense / daysTracked;
    return dailyAvg * 30; // Predict next month's spending
  }
}
