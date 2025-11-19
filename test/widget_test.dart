import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exp_7/main.dart'; // <-- CHANGE THIS

void main() {
  group("Experiment 7: Form & Validation Tests", () {
    testWidgets("Form loads correctly", (tester) async {
      await tester.pumpWidget(Experiment7());

      // Check Scaffold exists
      expect(find.byType(Scaffold), findsOneWidget);

      // Check TextField exists
      expect(find.byType(TextFormField), findsOneWidget);

      // Check Submit button exists
      expect(find.text("Submit"), findsOneWidget);
    });

    testWidgets("Validation shows error when field is empty", (tester) async {
      await tester.pumpWidget(Experiment7());

      // Tap submit button without entering text
      await tester.tap(find.text("Submit"));
      await tester.pump();

      // Check error message
      expect(find.text("Required Field"), findsOneWidget);
    });

    testWidgets("Validation passes when valid input is entered", (
      tester,
    ) async {
      await tester.pumpWidget(Experiment7());

      // Enter text in TextField
      await tester.enterText(find.byType(TextFormField), "Saniya");

      // Tap submit button
      await tester.tap(find.text("Submit"));
      await tester.pump();

      // Error message should disappear
      expect(find.text("Required Field"), findsNothing);
    });
  });
}
