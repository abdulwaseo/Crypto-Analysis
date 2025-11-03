import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:crypto_radar/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CoinRadarApp());

    // Verify that CoinRadar title is present
    expect(find.text('CoinRadar'), findsOneWidget);
  });
}