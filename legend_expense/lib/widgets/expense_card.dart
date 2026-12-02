import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../theme.dart';
import '../utils/helpers.dart';

/// Reusable full-width card that shows one expense
/// with update and delete icons.
class ExpenseCard extends StatelessWidget {
  final Expense expense;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ExpenseCard({
    super.key,
    required this.expense,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  expense.title,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                formatMoney(expense.amount),
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.red),
              ),
            ],
          ),
          // Conditional rendering: show the note only if it exists.
          if (expense.note.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(expense.note,
                style: const TextStyle(color: AppColors.grey)),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEAFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  categoryName(expense.categoryId),
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.purple),
                ),
              ),
              const SizedBox(width: 10),
              Text(formatDate(expense.date),
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.grey)),
              const Spacer(),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit, color: AppColors.purple),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete, color: AppColors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
