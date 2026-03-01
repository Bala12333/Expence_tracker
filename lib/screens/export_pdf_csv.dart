// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pdfwidgets;
import "package:pdf/pdf.dart";
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:csv/csv.dart';
import '../services/expense_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});
  Future<void> exportToPDF() async {
    final pdf = pdfwidgets.Document();
    final expenses = await ExpenseService.getExpenses().first;
    pdf.addPage(
      pdfwidgets.Page(
        build: (context) => pdfwidgets.Column(
          children: expenses.docs.map((doc) {
            return pdfwidgets.Text("${doc["title"]}: ₹${doc["amount"]}");
          }).toList(),
        ),
      ),
    );
    final directory = await getApplicationDocumentsDirectory();
    final file = File("${directory.path}/expenses.pdf");
    await file.writeAsBytes(await pdf.save());
  }

  Future<void> exportToCSV() async {
    final expenses = await ExpenseService.getExpenses().first;
    List<List<String>> csvData = [
      ["Title", "Amount", "Category", "Date"],
      ...expenses.docs.map((doc) => [
            doc["title"],
            doc["amount"].toString(),
            doc["category"],
            doc["date"]
          ])
    ];
    String csv = const ListToCsvConverter().convert(csvData);
    final directory = await getApplicationDocumentsDirectory();
    final file = File("${directory.path}/expenses.csv");
    await file.writeAsString(csv);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Export Data")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
                onPressed: exportToPDF, child: Text("Export as PDF")),
            ElevatedButton(
                onPressed: exportToCSV, child: Text("Export as CSV")),
          ],
        ),
      ),
    );
  }
}
