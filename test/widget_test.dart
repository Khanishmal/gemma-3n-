// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gemma_app/main.dart';

void main() {
  // Define a group of tests for the MyHomePage widget.
  group('MyHomePage Widget Tests', () {

    // Test 1: Verify that the app's title is displayed.
    testWidgets('App has a title "Gemma 3n App"', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());

      // Find the text "Gemma 3n App" and verify it's present.
      expect(find.text('Ishmal Gemma 3n App'), findsOneWidget);
    });

    // Test 2: Verify that the main UI elements are present.
    testWidgets('Main UI elements are present', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());

      // Find the text input field by its label text.
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byKey(const ValueKey('text_input')), findsOneWidget); // We'll add this key in a moment

      // Find the "Pick Image" button.
      expect(find.widgetWithText(ElevatedButton, 'Pick Image'), findsOneWidget);

      // Find the "Send Text" and "Send with Image" buttons.
      expect(find.widgetWithText(ElevatedButton, 'Send Text'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Send with Image'), findsOneWidget);

      // Verify that the response display is present (initially showing empty text).
      expect(find.byType(Card), findsOneWidget);
    });

  });
}