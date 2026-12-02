import 'package:flutter/material.dart';
import '../models/question.dart';

/// Reusable big colourful answer card.
/// Before the user answers it only shows the text; after answering it
/// also reveals the percentage (conditional rendering).
class AnswerCard extends StatelessWidget {
  final Answer answer;
  final Color color;
  final bool revealed; // has the user answered this question?
  final bool isChosen; // is this the answer the user picked?
  final VoidCallback onTap;

  const AnswerCard({
    super.key,
    required this.answer,
    required this.color,
    required this.revealed,
    required this.isChosen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Fade the answer the user did NOT pick.
    final fill = (revealed && !isChosen) ? color.withValues(alpha: 0.55) : color;

    return GestureDetector(
      onTap: revealed ? null : onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isChosen ? Colors.white : Colors.transparent,
            width: 4,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isChosen)
              const Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Text('✔ Your pick',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            Text(
              answer.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  height: 1.25),
            ),
            if (revealed) ...[
              const SizedBox(height: 12),
              Text('${answer.percentage}%',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: answer.percentage / 100,
                  minHeight: 10,
                  color: Colors.white,
                  backgroundColor: Colors.white24,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
