import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/expense_provider.dart';
import '../models/category.dart';

class PieChartWidget extends ConsumerStatefulWidget {
  const PieChartWidget({super.key});

  @override
  ConsumerState<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends ConsumerState<PieChartWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final expenseNotifier = ref.read(expenseProvider.notifier);
    final categorySpending = expenseNotifier.getCategorySpending();

    final sections = categorySpending.entries
        .map((entry) {
          final category = entry.key;
          final spending = entry.value;
          if (spending == 0) return null;

          return PieChartSectionData(
            color: _getCategoryColor(category),
            value: spending,
            title: '${category.displayName}\n\$${spending.toStringAsFixed(0)}',
            radius: 60 * _animation.value,
            titleStyle: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
            badgeWidget: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _animation.value,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: _getCategoryColor(category),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            badgePositionPercentageOffset: 1.2,
          );
        })
        .whereType<PieChartSectionData>()
        .toList();

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return PieChart(
          PieChartData(
            sections: sections,
            sectionsSpace: 2,
            centerSpaceRadius: 40,
            centerSpaceColor: Colors.white,
          ),
        );
      },
    );
  }

  Color _getCategoryColor(Category category) {
    switch (category) {
      case Category.food:
        return Colors.red;
      case Category.travel:
        return Colors.blue;
      case Category.bills:
        return Colors.green;
      case Category.entertainment:
        return Colors.purple;
      case Category.shopping:
        return Colors.orange;
      case Category.health:
        return Colors.pink;
      case Category.education:
        return Colors.teal;
      case Category.other:
        return Colors.grey;
    }
  }
}
