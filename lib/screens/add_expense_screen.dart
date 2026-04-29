import 'package:flutter/material.dart';
import '../model/expense.dart';
import '../main.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final descriptionController = TextEditingController();
  final amountController = TextEditingController();

  String? selectedCategory;
  DateTime? selectedDate;

  final categories = ["Food", "Transport", "Bills", "Shopping", "Others"];


  Future<void> pickDate() async {
  final picked = await showDatePicker(
    context: context,
    initialDate: selectedDate ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime.now(),
  );

  if (picked != null) {
    setState(() {
      selectedDate = picked;
    });
  }
}

  void submit() {
    if (amountController.text.isEmpty ||
        selectedCategory == null) {
      return;
    }

    final expense = Expense(
      description: descriptionController.text.trim(),
      amount: double.parse(amountController.text),
      category: selectedCategory!,
      date: selectedDate ?? DateTime.now(),
    );

    Navigator.pop(context, expense);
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
          child: Container(
            height: 2,
            color: primaryColor,
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 20),

                        const Text(
                          "Add Expense",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 20),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: amountController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: "Amount",
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        DropdownButtonFormField<String>(
                          initialValue: selectedCategory,
                          items: categories
                              .map((e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            setState(() {
                              selectedCategory = v;
                            });
                          },
                          decoration: const InputDecoration(
                            labelText: "Category",
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: descriptionController,
                          decoration: const InputDecoration(
                            labelText: "Description (optional)",
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          readOnly: true,
                          onTap: pickDate,
                          controller: TextEditingController(
                            text: selectedDate == null
                              ? ""
                              : "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}",
                          ),
                          decoration: const InputDecoration(
                            labelText: "Date",
                            hintText: "Select purchase date",
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                        ),

                        const SizedBox(height: 30),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: submit,
                            child: const Text(
                              "Add Expense",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Cancel", 
                            style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}