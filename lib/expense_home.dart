import 'package:flutter/material.dart';
// Import the expense model
// ignore: unused_import
import 'widgets/expense_chart.dart';
import 'package:cloud_firestore/cloud_firestore.dart';



class ExpenseHomePage extends StatefulWidget {
  const ExpenseHomePage({super.key});

  @override
  ExpenseHomePageState createState() => ExpenseHomePageState();
}

class ExpenseHomePageState extends State<ExpenseHomePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedCategory = "Food"; // Default category

  List<Map<String, dynamic>> _expenses = []; // Store expenses locally

  @override
  void initState() {
    super.initState();
    _fetchExpenses(); // Fetch expenses when the app starts
  }

  // Fetch expenses from Firebase Firestore
  void _fetchExpenses() async {
    FirebaseFirestore.instance.collection("expenses").snapshots().listen((snapshot) {
      setState(() {
        _expenses = snapshot.docs.map((doc) => {
          "id": doc.id,
          "title": doc["title"],
          "amount": doc["amount"],
          "category": doc["category"],
          "date": doc["date"]
        }).toList();
      });
    });
  }

  // Add new expense to Firebase Firestore
  void _addExpense() async {
    if (_titleController.text.isEmpty || _amountController.text.isEmpty) return;

    DocumentReference doc = await FirebaseFirestore.instance.collection("expenses").add({
      "title": _titleController.text,
      "amount": double.parse(_amountController.text),
      "category": _selectedCategory,
      "date": DateTime.now().toIso8601String(),
    });

    setState(() {
      _expenses.add({
        "id": doc.id,
        "title": _titleController.text,
        "amount": double.parse(_amountController.text),
        "category": _selectedCategory,
        "date": DateTime.now().toIso8601String(),
      });
    });

    _titleController.clear();
    _amountController.clear();
  }

  // Delete an expense from Firebase Firestore
  void _deleteExpense(String id) async {
    await FirebaseFirestore.instance.collection("expenses").doc(id).delete();
    setState(() {
      _expenses.removeWhere((expense) => expense["id"] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Expense Tracker")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: _amountController,
                  decoration: InputDecoration(labelText: "Amount"),
                  keyboardType: TextInputType.number,
                ),
                DropdownButton<String>(
                  value: _selectedCategory,
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedCategory = newValue!;
                    });
                  },
                  items: <String>["Food", "Transport", "Shopping", "Bills", "Others"]
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
                SizedBox(height: 10),
                ElevatedButton(onPressed: _addExpense, child: Text("Add Expense")),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (context, index) {
                final expense = _expenses[index];
                return Card(
                  child: ListTile(
                    title: Text(expense["title"]),
                    subtitle: Text("₹${expense["amount"]} - ${expense["category"]}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteExpense(expense["id"]),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
