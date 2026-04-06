import 'package:finance_companion/models/transaction_model.dart';
import 'package:finance_companion/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(transaction.category),
        subtitle: Text(transaction.note),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("₹${transaction.amount}"),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<TransactionProvider>().deleteTransaction(
                  transaction.id,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
