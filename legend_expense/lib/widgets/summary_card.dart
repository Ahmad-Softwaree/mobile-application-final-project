import 'package:flutter/material.dart';
import '../utils/helpers.dart';

/// Reusable card showing the total spent and the number of expenses.
class SummaryCard extends StatelessWidget {
  final double total;
  final int count;

  const SummaryCard({super.key, required this.total, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C4DF6), Color(0xFF9B6BFF)],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Total spent',
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 4),
          Text(
            formatMoney(total),
            style: const TextStyle(
                color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text('$count expense${count == 1 ? '' : 's'}',
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
