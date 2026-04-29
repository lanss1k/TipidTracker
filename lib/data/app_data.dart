import 'package:flutter/foundation.dart';
import '../model/expense.dart';

class AppData {
  static double budget = 0;
  static List<Expense> expenses = [];

  /// 🔥 NOTIFIER FOR AUTO UI UPDATE
  static ValueNotifier<int> notifier = ValueNotifier(0);

  static double get totalSpent {
    return expenses.fold(0, (sum, e) => sum + e.amount);
  }

  static double get remaining {
    return budget - totalSpent;
  }

  static void notify() {
    notifier.value++; // triggers rebuild everywhere
  }

  static void addExpense(Expense expense) {
    expenses.add(expense);
    notify();
  }

  static void removeExpense(Expense expense) {
    expenses.remove(expense);
    notify();
  }

  static void updateExpense(int index, Expense expense) {
    expenses[index] = expense;
    notify();
  }

  static Map<String, double> categoryTotalsFiltered(List<Expense> list) {
    Map<String, double> totals = {};

    for (var e in list) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amount;
    }

    return totals;
  }
}