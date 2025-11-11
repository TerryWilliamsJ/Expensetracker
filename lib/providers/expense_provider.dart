import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../models/category.dart';
import '../services/hive_service.dart';
import 'package:uuid/uuid.dart';

final expenseProvider = StateNotifierProvider<ExpenseNotifier, List<Expense>>((
  ref,
) {
  return ExpenseNotifier();
});

class ExpenseNotifier extends StateNotifier<List<Expense>> {
  ExpenseNotifier() : super([]) {
    _loadExpenses();
  }

  void _loadExpenses() {
    state = HiveService.getAllExpenses();
  }

  void addExpense(double amount, Category category, String description) {
    const uuid = Uuid();
    final expense = Expense(
      id: uuid.v4(),
      amount: amount,
      category: category,
      date: DateTime.now(),
      description: description,
    );
    HiveService.addExpense(expense);
    state = [...state, expense];
  }

  void updateExpense(Expense updatedExpense) {
    HiveService.updateExpense(updatedExpense);
    state = state
        .map((e) => e.id == updatedExpense.id ? updatedExpense : e)
        .toList();
  }

  void deleteExpense(String id) {
    HiveService.deleteExpense(id);
    state = state.where((e) => e.id != id).toList();
  }

  List<Expense> getExpensesByCategory(Category category) {
    return state.where((e) => e.category == category).toList();
  }

  double getTotalSpending() {
    return state.fold(0, (sum, e) => sum + e.amount);
  }

  double getSpendingByCategory(Category category) {
    return getExpensesByCategory(category).fold(0, (sum, e) => sum + e.amount);
  }

  Map<Category, double> getCategorySpending() {
    final Map<Category, double> spending = {};
    for (var category in Category.values) {
      spending[category] = getSpendingByCategory(category);
    }
    return spending;
  }

  List<Expense> getExpensesThisMonth() {
    final now = DateTime.now();
    return state
        .where((e) => e.date.month == now.month && e.date.year == now.year)
        .toList();
  }

  double getMonthlySpending() {
    return getExpensesThisMonth().fold(0, (sum, e) => sum + e.amount);
  }

  // Insights
  String getFoodSpendingInsight() {
    final thisWeek = getExpensesThisWeek();
    final lastWeek = getExpensesLastWeek();
    final thisWeekFood = thisWeek
        .where((e) => e.category == Category.food)
        .fold(0.0, (sum, e) => sum + e.amount);
    final lastWeekFood = lastWeek
        .where((e) => e.category == Category.food)
        .fold(0.0, (sum, e) => sum + e.amount);
    if (lastWeekFood == 0) return 'Start tracking your food expenses!';
    final percentage =
        ((thisWeekFood - lastWeekFood) / lastWeekFood * 100).round();
    if (percentage > 0) {
      return 'Your food spending is up $percentage% this week';
    } else {
      return 'Your food spending is down ${-percentage}% this week';
    }
  }

  List<Expense> getExpensesThisWeek() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return state.where((e) => e.date.isAfter(startOfWeek)).toList();
  }

  List<Expense> getExpensesLastWeek() {
    final now = DateTime.now();
    final startOfLastWeek = now.subtract(Duration(days: now.weekday + 6));
    final endOfLastWeek = now.subtract(Duration(days: now.weekday - 1));
    return state
        .where(
          (e) =>
              e.date.isAfter(startOfLastWeek) && e.date.isBefore(endOfLastWeek),
        )
        .toList();
  }
}
