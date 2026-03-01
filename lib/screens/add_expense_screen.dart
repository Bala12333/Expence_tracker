import 'package:flutter/material.dart';
import '../services/expense_service.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});
  @override
  AddExpenseScreenState createState() => AddExpenseScreenState();
}

class AddExpenseScreenState extends State<AddExpenseScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedCategory = "Food";

  void _saveExpense() {
    ExpenseService.addExpense(
      _titleController.text,
      double.parse(_amountController.text),
      _selectedCategory,
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Expense")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: _titleController,
                decoration: InputDecoration(labelText: "Title")),
            TextField(
                controller: _amountController,
                decoration: InputDecoration(labelText: "Amount"),
                keyboardType: TextInputType.number),
            DropdownButton<String>(
              value: _selectedCategory,
              onChanged: (value) => setState(() => _selectedCategory = value!),
              items: ["Food", "Transport", "Shopping", "Bills", "Others"]
                  .map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
            ),
            SizedBox(height: 20),
            ElevatedButton(
                onPressed: _saveExpense, child: Text("Save Expense")),
          ],
        ),
      ),
    );
  }
}
