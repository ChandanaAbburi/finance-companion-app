import 'package:finance_companion/providers/transaction_provider.dart';
import 'package:finance_companion/screens/home_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TransactionProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Finance Companion',
        theme: ThemeData(primarySwatch: Colors.green),
        home: const HomeWrapper(),
      ),
    );
  }
}
