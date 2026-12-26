import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:registration_form/main.dart';

Future<void> fillAndSubmit(WidgetTester tester, List<String> values) async {
  await tester.pumpWidget(const RegistrationApp());
  for (var i = 0; i < values.length; i++) {
    await tester.enterText(find.byType(TextFormField).at(i), values[i]);
  }
  await tester.ensureVisible(find.byType(FilledButton));
  await tester.tap(find.byType(FilledButton));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('empty form shows every error and blocks submit', (tester) async {
    await fillAndSubmit(tester, []);
    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Student ID is required'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('badly formed values block submit', (tester) async {
    await fillAndSubmit(tester, ['Test User', '12a', 'nope', 'short', 'other']);
    expect(find.text('Use digits only'), findsOneWidget);
    expect(find.text('Enter a valid email'), findsOneWidget);
    expect(find.text('Use at least 8 characters'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('valid form shows name and student ID', (tester) async {
    await fillAndSubmit(tester, [
      'Test User', '12345', 'test@example.com', 'password1', 'password1',
    ]);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Name: Test User\nStudent ID: 12345'), findsOneWidget);
  });
}
