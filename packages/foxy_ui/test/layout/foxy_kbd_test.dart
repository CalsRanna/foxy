import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets('FoxyKbd falls back cleanly without ShadTheme', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: Center(child: FoxyKbd('Ctrl+K'))),
      ),
    );

    expect(find.text('Ctrl+K'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
