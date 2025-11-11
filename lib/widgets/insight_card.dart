import 'package:flutter/material.dart';

class InsightCard extends StatelessWidget {
  final String insight;
  final bool isPositive;

  const InsightCard(
      {super.key, required this.insight, this.isPositive = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isPositive
                ? [Colors.green.shade100, Colors.green.shade50]
                : [Colors.blue.shade100, Colors.blue.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                isPositive ? Icons.trending_up : Icons.lightbulb,
                color: isPositive ? Colors.green : Colors.yellow,
                size: 32,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  insight,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
