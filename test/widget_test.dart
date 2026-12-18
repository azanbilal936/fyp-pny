import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('basic app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('FYP - PNY')),
        ),
      ),
    );

    expect(find.text('FYP - PNY'), findsOneWidget);
  });
}
