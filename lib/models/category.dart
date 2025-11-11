import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 1)
enum Category {
  @HiveField(0)
  food,
  @HiveField(1)
  travel,
  @HiveField(2)
  bills,
  @HiveField(3)
  entertainment,
  @HiveField(4)
  shopping,
  @HiveField(5)
  health,
  @HiveField(6)
  education,
  @HiveField(7)
  other,
}

extension CategoryExtension on Category {
  String get displayName {
    switch (this) {
      case Category.food:
        return 'Food';
      case Category.travel:
        return 'Travel';
      case Category.bills:
        return 'Bills';
      case Category.entertainment:
        return 'Entertainment';
      case Category.shopping:
        return 'Shopping';
      case Category.health:
        return 'Health';
      case Category.education:
        return 'Education';
      case Category.other:
        return 'Other';
    }
  }

  String get icon {
    switch (this) {
      case Category.food:
        return '🍔';
      case Category.travel:
        return '✈️';
      case Category.bills:
        return '💡';
      case Category.entertainment:
        return '🎬';
      case Category.shopping:
        return '🛒';
      case Category.health:
        return '🏥';
      case Category.education:
        return '📚';
      case Category.other:
        return '📦';
    }
  }
}
