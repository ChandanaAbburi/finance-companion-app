import 'package:finance_companion/screens/goal_screen.dart';
import 'package:finance_companion/screens/home_screen.dart';
import 'package:finance_companion/screens/insights_screen.dart';
import 'package:finance_companion/screens/transaction_screen.dart';
import 'package:flutter/material.dart';

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int _index = 0;

  final screens = [
    const HomeScreen(),
    const TransactionScreen(),
    const InsightsScreen(),
    const GoalScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (val) => setState(() => _index = val),

        backgroundColor: Colors.white, // background color
        selectedItemColor: Colors.green, //active icon
        unselectedItemColor: Colors.grey, //inactive icon

        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Transactions",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Insights",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: "Goals"),
        ],
      ),
    );
  }
}
