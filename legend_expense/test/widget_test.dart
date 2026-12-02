import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legend_expense/main.dart';

void main() {
  testWidgets('login, add expense, edit profile, logout', (tester) async {
    tester.view.physicalSize = const Size(900, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const LegendExpenseApp());

    // Wrong login shows an error.
    await tester.enterText(find.byType(TextField).at(0), 'ahmed');
    await tester.enterText(find.byType(TextField).at(1), 'bad');
    await tester.tap(find.text('Login'));
    await tester.pump();
    expect(find.textContaining('Wrong username'), findsOneWidget);

    // Correct login opens home.
    await tester.enterText(find.byType(TextField).at(1), '1234');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('LegendExpense'), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);

    // Add an expense through the modal.
    await tester.tap(find.byIcon(Icons.add_circle));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Coffee');
    await tester.enterText(find.byType(TextField).at(1), '2.5');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Coffee'), findsOneWidget);

    // Filter by category Bills.
    await tester.tap(find.widgetWithText(ChoiceChip, 'Bills'));
    await tester.pumpAndSettle();
    expect(find.text('Coffee'), findsNothing);
    expect(find.text('Internet bill'), findsOneWidget);

    // Delete it.
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Internet bill'), findsNothing);

    // Update profile.
    await tester.tap(find.byIcon(Icons.account_circle));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Update Profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'New Name');
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();
    expect(find.text('New Name'), findsOneWidget);

    // Back and logout.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.logout));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
  });
}
