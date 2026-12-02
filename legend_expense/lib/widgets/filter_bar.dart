import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../theme.dart';
import '../utils/helpers.dart';

/// Reusable filter: category chips + "from" and "to" date buttons.
/// It owns no state; the parent keeps the values (lifting state up).
class FilterBar extends StatelessWidget {
  final int? categoryId; // null = all categories
  final DateTime? from;
  final DateTime? to;
  final void Function(int? id) onCategoryChanged;
  final void Function(DateTime? date) onFromChanged;
  final void Function(DateTime? date) onToChanged;
  final VoidCallback onClear;

  const FilterBar({
    super.key,
    required this.categoryId,
    required this.from,
    required this.to,
    required this.onCategoryChanged,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onClear,
  });

  Future<DateTime?> _pick(BuildContext context, DateTime? current) {
    return showDatePicker(
      context: context,
      initialDate: current ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasFilter = categoryId != null || from != null || to != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: categoryId == null,
                onSelected: (_) => onCategoryChanged(null),
              ),
              const SizedBox(width: 8),
              ...categories.map(
                (c) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c.name),
                    selected: categoryId == c.id,
                    onSelected: (_) => onCategoryChanged(c.id),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () async {
                  final d = await _pick(context, from);
                  if (d != null) onFromChanged(d);
                },
                child: Text(from == null ? 'From' : formatDate(from!)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () async {
                  final d = await _pick(context, to);
                  if (d != null) onToChanged(d);
                },
                child: Text(to == null ? 'To' : formatDate(to!)),
              ),
            ),
          ],
        ),
        if (hasFilter)
          TextButton(
            onPressed: onClear,
            child: const Text('Clear filters',
                style: TextStyle(color: AppColors.red)),
          ),
      ],
    );
  }
}
