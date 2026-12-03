import 'package:flutter/material.dart';

import '../data/categories.dart';
import '../models/category.dart';
import '../theme.dart';

/// Reusable card for one category on the home screen.
/// It lifts up and gets a purple border when the mouse hovers over it.
class CategoryCard extends StatefulWidget {
  final Category category;
  final int questionCount;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.questionCount,
    required this.onTap,
  });

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _hovering = false; // true while the mouse is over the card

  @override
  Widget build(BuildContext context) {
    final category = widget.category;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            transform: Matrix4.translationValues(0, _hovering ? -4 : 0, 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _hovering ? const Color(0xFFF4F1FF) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _hovering ? AppColors.purple : AppColors.border,
                width: 2,
              ),
              boxShadow: _hovering
                  ? [
                      BoxShadow(
                        color: AppColors.purple.withValues(alpha: 0.25),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : [],
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _hovering ? Colors.white : const Color(0xFFF4F1FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    categoryEmoji[category.id] ?? '❓',
                    style: const TextStyle(fontSize: 28),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${widget.questionCount} questions',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: AppColors.purple,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
