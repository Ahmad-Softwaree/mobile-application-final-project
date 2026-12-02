import 'package:flutter/material.dart';

import '../models/question.dart';
import '../theme.dart';

/// Reusable row on the result screen: what the user picked for one question.
class ResultTile extends StatelessWidget {
  final int number;
  final Question question;
  final Answer picked;

  const ResultTile({
    super.key,
    required this.number,
    required this.question,
    required this.picked,
  });

  @override
  Widget build(BuildContext context) {
    final other = question.answers.firstWhere((a) => a.id != picked.id);
    final withCrowd = picked.percentage >= 50;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Question $number',
            style: const TextStyle(fontSize: 12, color: AppColors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            picked.name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            'instead of: ${other.name}',
            style: const TextStyle(fontSize: 13, color: AppColors.grey),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: withCrowd
                  ? const Color(0xFFE3F8EA)
                  : const Color(0xFFFFF4D6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              withCrowd
                  ? '${picked.percentage}% agree with you'
                  : 'Only ${picked.percentage}% chose this',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
