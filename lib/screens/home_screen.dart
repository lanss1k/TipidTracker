import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../model/expense.dart';
import 'add_expense_screen.dart';
import '../widgets/bottom_nav.dart';
import 'report_screen.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  void addExpense() async {
    final result = await Navigator.push<Expense>(
      context,
      MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
    );

    if (result != null) {
      AppData.addExpense(result); // 🔥 FIXED (no setState needed)
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: AppData.notifier,
      builder: (context, _, _) {

        final spent = AppData.totalSpent;
        final remaining = AppData.remaining;
        final budget = AppData.budget;

        final progress =
            budget == 0 ? 0.0 : (spent / budget).clamp(0.0, 1.0);

        final bool showWarning =
            remaining <= (budget * 0.2);

        return Scaffold(
          bottomNavigationBar: const BottomNav(),
          appBar: AppBar(
            title: Row(
              children: [
                Image.asset('assets/logo.png', height: 32),
                const SizedBox(width: 10),
                const Text(
                  "TipidTracker",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(2),
              child: Container(
                height: 2,
                color: primaryColor,
              ),
            ),
          ),

          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _row("Budget:", budget),
                      _row("Spent:", spent),
                      _row(
                        "Remaining:",
                        remaining,
                        valueColor: remaining < 0
                            ? Colors.red
                            : Colors.green,
                      ),
                      const SizedBox(height: 15),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade300,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: addExpense,
                        child: const Text("Add Expense"),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ReportScreen(),
                            ),
                          );
                        },
                        child: const Text("Report"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                if (showWarning)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: remaining < 0
                          ? Colors.red
                          : Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      remaining < 0
                          ? "Overspending: ₱${remaining.abs().toStringAsFixed(2)} over budget!"
                          : "Warning: Budget is running low!",
                      style: const TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _row(String label, double value,
      {Color valueColor = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            "₱ ${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}