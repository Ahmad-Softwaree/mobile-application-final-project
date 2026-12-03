import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:would_you_rather/data/categories.dart';
import 'package:would_you_rather/data/questions.dart';
import 'package:would_you_rather/main.dart';

void main() {
  test('10+ categories with 10 questions each, percentages add to 100', () {
    expect(categories.length >= 10, true);
    for (final c in categories) {
      expect(questionsOf(c.id).length, 10);
    }
    for (final q in allQuestions) {
      expect(q.answers.length, 2);
      expect(q.answers[0].percentage + q.answers[1].percentage, 100);
    }
    final ids = allQuestions.map((q) => q.id).toSet();
    expect(ids.length, allQuestions.length);
  });

  testWidgets('play a whole category and see results', (tester) async {
    tester.view.physicalSize = const Size(900, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const WouldYouRatherApp());
    expect(find.textContaining('Welcome'), findsOneWidget);

    await tester.tap(find.text('Food'));
    await tester.pumpAndSettle();

    for (int i = 1; i <= 10; i++) {
      expect(find.text('Question $i of 10'), findsOneWidget);
      // Tap the first answer card (red one).
      final firstCard = find.byType(GestureDetector).first;
      await tester.tap(firstCard);
      await tester.pumpAndSettle();
      expect(find.textContaining('%'), findsWidgets);
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
    }

    expect(find.text('Food Results'), findsOneWidget);
    expect(find.text('Play Again'), findsOneWidget);

    await tester.tap(find.text('Choose Another Category'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome'), findsOneWidget);
  });
}
