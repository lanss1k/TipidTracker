import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../model/expense.dart';
import '../main.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String selectedFilter = "This Month";

  List<Expense> getFilteredExpenses() {
    final now = DateTime.now();

    return AppData.expenses.where((expense) {
      final date = expense.date;

      if (selectedFilter == "This Week") {
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
        return date.isAfter(startOfWeek.subtract(const Duration(days: 1)));
      }

      if (selectedFilter == "This Month") {
        return date.month == now.month && date.year == now.year;
      }

      if (selectedFilter == "This Year") {
        return date.year == now.year;
      }

      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: AppData.notifier,
      builder: (context, _, _) {

        final filtered = getFilteredExpenses();
        final totals = AppData.categoryTotalsFiltered(filtered);
        double totalAmount =
            totals.values.fold(0, (a, b) => a + b);

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Image.asset('assets/logo.png', height: 30),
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

          body: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 20),

                        const Text(
                          "Report",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: DropdownButton<String>(
                            value: selectedFilter,
                            isExpanded: true,
                            underline: const SizedBox(),
                            items: const [
                              DropdownMenuItem(
                                value: "This Week",
                                child: Text("This Week"),
                              ),
                              DropdownMenuItem(
                                value: "This Month",
                                child: Text("This Month"),
                              ),
                              DropdownMenuItem(
                                value: "This Year",
                                child: Text("This Year"),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                selectedFilter = value!;
                              });
                            },
                          ),
                        ),

                        const SizedBox(height: 30),

                        const Text(
                          "Category Breakdown",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),

                        const SizedBox(height: 10),

                        if (totals.isEmpty)
                          const Text("No data available"),

                        ...totals.entries.map((e) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(e.key),
                                Text("₱ ${e.value.toStringAsFixed(0)}"),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 15),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Total:",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "₱ ${totalAmount.toStringAsFixed(0)}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}