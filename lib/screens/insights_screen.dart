import 'package:finance_companion/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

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

    Map<String, double> categoryMap = {};

    for (var txn in transactions) {
      if (txn.type == "Expense") {
        categoryMap[txn.category] =
            (categoryMap[txn.category] ?? 0) + txn.amount;
      }
    }

    String topCategory = "";
    double max = 0;

    categoryMap.forEach((key, value) {
      if (value > max) {
        max = value;
        topCategory = key;
      }
    });
    return Scaffold(
      appBar: AppBar(title: const Text("Insights")),
      body: Center(
        child: Column(
          children: [
            Text(
              topCategory.isEmpty
                  ? "No data yet"
                  : "Top spending : $topCategory (₹$max)",
            ),

            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: income,
                      color: Colors.green,
                      title: "₹${income.toInt()}",
                    ),
                    PieChartSectionData(
                      value: expense,
                      color: Colors.red,
                      title: "₹${expense.toInt()}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            Text(
              expense > income
                  ? "You're spending more than you earn ⚠️"
                  : "Great! You're saving money 🎉",
            ),
          ],
        ),
      ),
    );
  }
}
