import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../model/expense.dart';
import '../main.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {

  void showOptions(Expense e) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text("Edit"),
                onTap: () {
                  Navigator.pop(context);
                  editExpense(e);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text("Delete"),
                onTap: () {
                  Navigator.pop(context);
                  confirmDelete(e);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void confirmDelete(Expense e) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Expense"),
          content: const Text("Are you sure you want to delete this?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                AppData.removeExpense(e); // 🔥 FIXED

                setState(() {}); // refresh list UI
                Navigator.pop(context);
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void editExpense(Expense e) async {
    final amountController =
        TextEditingController(text: e.amount.toString());
    final descriptionController =
        TextEditingController(text: e.description);

    String selectedCategory = e.category;
    DateTime selectedDate = e.date;

    final categories = ["Food", "Transport", "Bills", "Shopping", "Others"];

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: const Text("Edit Expense"),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: "Amount"),
                    ),
                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      initialValue: selectedCategory,
                      items: categories
                          .map((c) => DropdownMenuItem(
                                value: c,
                                child: Text(c),
                              ))
                          .toList(),
                      onChanged: (v) {
                        setModalState(() {
                          selectedCategory = v!;
                        });
                      },
                      decoration: const InputDecoration(labelText: "Category"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: descriptionController,
                      decoration:
                          const InputDecoration(labelText: "Description"),
                    ),

                    const SizedBox(height: 10),

                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                        );

                        if (picked != null) {
                          setModalState(() {
                            selectedDate = picked;
                          });
                        }
                      },
                      child: Text(
                        "Date: ${selectedDate.month}/${selectedDate.day}/${selectedDate.year}",
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    final index = AppData.expenses.indexOf(e);

                    if (index != -1) {
                      AppData.updateExpense(
                        index,
                        Expense(
                          description: descriptionController.text,
                          amount: double.parse(amountController.text),
                          category: selectedCategory,
                          date: selectedDate,
                        ),
                      );
                    }

                    setState(() {}); // refresh UI
                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  List<Widget> _buildGroupedHistory() {
    Map<String, List<Expense>> grouped = {};

    for (var e in AppData.expenses) {
      grouped.putIfAbsent(e.category, () => []);
      grouped[e.category]!.add(e);
    }

    return grouped.entries.map((entry) {
      final category = entry.key;
      final items = entry.value;

      return Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primaryColor, width: 1.5),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    category,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Icon(Icons.receipt_long,
                      color: Colors.white, size: 18),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.white,
              child: Column(
                children: items.map((e) {
                  final date =
                      "${e.date.month.toString().padLeft(2, '0')}/"
                      "${e.date.day.toString().padLeft(2, '0')}/"
                      "${e.date.year.toString().substring(2)}";

                  return InkWell(
                    onTap: () => showOptions(e),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "₱${e.amount.toStringAsFixed(0)} - ${e.description.isEmpty ? "No description" : e.description}",
                            ),
                          ),
                          Text(
                            date,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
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
          child: Container(height: 2, color: primaryColor),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: AppData.expenses.isEmpty
              ? const Center(child: Text("No expenses yet"))
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: _buildGroupedHistory(),
                ),
        ),
      ),
    );
  }
}