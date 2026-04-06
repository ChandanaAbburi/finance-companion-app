import 'package:finance_companion/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = context.watch<TransactionProvider>().transactions;

    double income = 0;
    double expense = 0;

    for (var txn in transactions) {
      if (txn.type == "Income") {
        income += txn.amount;
      } else {
        expense += txn.amount;
      }
    }

    double balance = income - expense;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Dashboard",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              // Balance card
              Card(
                child: ListTile(
                  title: const Text("Current Balance"),
                  subtitle: Text(
                    "₹$balance",
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Income & Expense row
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [const Text("Income"), Text("₹$income")],
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [const Text("Expense"), Text("₹$expense")],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Simple insight
              Text(
                balance >= 0
                    ? "Good job! you're saving money 🎉"
                    : "Warning : Expenses are higher than income  🎉",
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
