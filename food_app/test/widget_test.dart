// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:food_app/main.dart';

void main() {
  testWidgets('HomeScreen has a title and buttons', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our home screen has the correct text.
    expect(find.text('Snap a photo, scan a barcode, or describe your meal to get started!'), findsOneWidget);

    // Verify that our home screen has the "Take Picture" button.
    expect(find.widgetWithText(ElevatedButton, 'Take Picture'), findsOneWidget);

    // Verify that our home screen has the "Scan Barcode" button.
    expect(find.widgetWithText(ElevatedButton, 'Scan Barcode'), findsOneWidget);

    // Verify that our home screen has the "Search" button.
    expect(find.widgetWithText(ElevatedButton, 'Search'), findsOneWidget);
  });
}
