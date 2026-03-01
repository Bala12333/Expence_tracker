
class Expense {
  String id;
  String title;
  double amount;
  String category;
  DateTime date;

  Expense({required this.id, required this.title, required this.amount, required this.category, required this.date});

  // Convert to Firebase format
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  // Convert from Firebase
  static Expense fromMap(String id, Map<String, dynamic> map) {
    return Expense(
      id: id,
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
    );
  }
}
