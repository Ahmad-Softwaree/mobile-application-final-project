import 'package:flutter/material.dart';

/// Reusable answer button. Colour depends on the answer state
/// (conditional rendering) and it reports taps to its parent.
class OptionButton extends StatelessWidget {
  final String label;
  final bool answered; // has the user already chosen?
  final bool isCorrect; // is this the right option?
  final bool isSelected; // did the user pick this one?
  final VoidCallback onTap;

  const OptionButton({
    super.key,
    required this.label,
    required this.answered,
    required this.isCorrect,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color background = Colors.white;
    Color border = const Color(0xFFE0DAF5);

    if (answered && isCorrect) {
      background = const Color(0xFFE3F8EA);
      border = const Color(0xFF2EBD6B);
    } else if (answered && isSelected) {
      background = const Color(0xFFFDE8E8);
      border = const Color(0xFFE5484D);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: answered ? null : onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: 2),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D2A4A),
                  ),
                ),
              ),
              if (answered && isCorrect)
                const Text('✅', style: TextStyle(fontSize: 18)),
              if (answered && isSelected && !isCorrect)
                const Text('❌', style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
