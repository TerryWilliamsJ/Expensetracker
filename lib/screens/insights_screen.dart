import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/expense_provider.dart';
import '../widgets/insight_card.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenseNotifier = ref.read(expenseProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Smart Insights',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            InsightCard(insight: expenseNotifier.getFoodSpendingInsight()),
            const SizedBox(height: 20),
            // Add more insights here
            InsightCard(
                insight:
                    'Your total spending this month: \$${expenseNotifier.getMonthlySpending().toStringAsFixed(2)}'),
            InsightCard(
                insight:
                    'You have ${ref.watch(expenseProvider).length} expenses recorded.'),
          ],
        ),
      ),
    );
  }
}
