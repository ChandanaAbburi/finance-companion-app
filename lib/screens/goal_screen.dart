import 'package:finance_companion/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GoalScreen extends StatelessWidget {
  const GoalScreen({super.key});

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

    double savings = income - expense;
    double goal = 10000;
    double progress = (savings / goal).clamp(0, 1);

    return Scaffold(
      appBar: AppBar(title: const Text("Savings Goal")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Goal : $goal"),

          const SizedBox(height: 5),

          Text("Savings : $savings"),

          const SizedBox(height: 10),

          Column(
            children: [
              Text(
                "Saving Progress",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 20,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation(Colors.green),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text("${(progress * 100).toStringAsFixed(0)}% completed"),

              const SizedBox(height: 10),

              Text(
                progress >= 1 ? "Goal Achieved 🎉" : "Keep going 💪",
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
