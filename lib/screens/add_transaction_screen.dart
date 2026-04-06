import 'dart:math';

import 'package:finance_companion/models/transaction_model.dart';
import 'package:finance_companion/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _amountcontroller = TextEditingController();
  final _notecontroller = TextEditingController();
  String _type = "Expense";
  String _category = "Food";

  void _saveTransaction() {
    if (_amountcontroller.text.isEmpty) return;

    final txn = TransactionModel(
      id: Random().nextDouble().toString(),
      amount: double.parse(_amountcontroller.text),
      type: _type,
      category: _category,
      date: DateTime.now(),
      note: _notecontroller.text,
    );

    context.read<TransactionProvider>().addTransaction(txn);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Transaction")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input Amount
            TextField(
              controller: _amountcontroller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Drop down for Income or Expense
            DropdownButtonFormField<String>(
              value: _type,
              decoration: const InputDecoration(
                labelText: "Type",
                border: OutlineInputBorder(),
              ),
              items: [
                "Income",
                "Expense",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (val) => setState(() => _type = val!),
            ),

            const SizedBox(height: 20),

            // Input for side notes
            TextField(
              controller: _notecontroller,
              decoration: const InputDecoration(
                labelText: "Note",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Dropdown for category
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
              items: [
                "Food",
                "Shopping",
                "Travel",
                "Salary",
                "Other",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (val) => setState(() => _category = val!),
            ),

            const SizedBox(height: 20),

            // Elevated button for add transaction screen
            ElevatedButton(
              onPressed: _saveTransaction,
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
