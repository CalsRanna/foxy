import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('FoxyKbd renders monospace badge with 4px radius under ShadApp', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ShadApp(
        home: Scaffold(body: Center(child: FoxyKbd('⌘K'))),
      ),
    );

    final text = tester.widget<Text>(find.text('⌘K'));
    expect(text.style?.fontFamily, 'monospace');
    expect(text.style?.fontSize, 12);

    final container = tester.widget<Container>(
      find.descendant(
        of: find.byType(FoxyKbd),
        matching: find.byType(Container),
      ),
    );
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.borderRadius, BorderRadius.circular(4));
  });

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
