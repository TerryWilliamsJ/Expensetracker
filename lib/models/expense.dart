import 'package:hive/hive.dart';
import 'category.dart';

part 'expense.g.dart';

@HiveType(typeId: 0)
class Expense extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final Category category;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final String description;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'category': category.name,
      'date': date.toIso8601String(),
      'description': description,
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      amount: json['amount'],
      category: Category.values.firstWhere((e) => e.name == json['category']),
      date: DateTime.parse(json['date']),
      description: json['description'],
    );
  }
}
