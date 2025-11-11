import 'package:hive/hive.dart';
import '../models/expense.dart';
import '../models/category.dart';

class HiveService {
  static const String expenseBoxName = 'expenses';

  static Future<void> init() async {
    Hive.registerAdapter(ExpenseAdapter());
    Hive.registerAdapter(CategoryAdapter());
    await Hive.openBox<Expense>(expenseBoxName);
  }

  static Box<Expense> getExpenseBox() {
    return Hive.box<Expense>(expenseBoxName);
  }

  static Future<void> addExpense(Expense expense) async {
    final box = getExpenseBox();
    await box.put(expense.id, expense);
  }

  static Future<void> updateExpense(Expense expense) async {
    final box = getExpenseBox();
    await box.put(expense.id, expense);
  }

  static Future<void> deleteExpense(String id) async {
    final box = getExpenseBox();
    await box.delete(id);
  }

  static List<Expense> getAllExpenses() {
    final box = getExpenseBox();
    return box.values.toList();
  }
}
