// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:trailmate_flutter/main.dart';

void main() {
  testWidgets('App starts with TrailMate title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TrailMateApp());

    // Verify that TrailMate title is present.
    expect(find.text('TrailMate'), findsOneWidget);

    // Verify that all bottom navigation items are present.
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Partners'), findsOneWidget);
    expect(find.text('AI Guide'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
