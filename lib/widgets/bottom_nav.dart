import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/history_screen.dart';
import '../screens/report_screen.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (i) async {
        if (i == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        } else if (i == 1) {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HistoryScreen()),
          );

          if (result == true) {
            (context as Element).markNeedsBuild(); // refresh HomeScreen
          }
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ReportScreen()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home), label: "Budget"),
        BottomNavigationBarItem(
            icon: Icon(Icons.history), label: "History"),
      ],
    );
  }
}