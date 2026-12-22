import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets('visiting an earlier tab retains the later tab state', (
    tester,
  ) async {
    Widget stack(int index) => MaterialApp(
      home: Scaffold(
        body: FoxyLazyIndexedStack(
          index: index,
          children: const [Text('First'), TextField()],
        ),
      ),
    );
    await tester.pumpWidget(stack(1));
    await tester.enterText(find.byType(TextField), 'draft');
    await tester.pumpWidget(stack(0));
    await tester.pumpWidget(stack(1));
    expect(find.text('draft'), findsOneWidget);
  });

  testWidgets(
    'FoxyLazyIndexedStack excludes focus and disables tickers on offstage tabs',
    (tester) async {
      final firstFocus = FocusNode();
      final secondFocus = FocusNode();
      addTearDown(firstFocus.dispose);
      addTearDown(secondFocus.dispose);

      var index = 0;
      late StateSetter setOuterState;
      bool? firstTickerEnabled;
      bool? secondTickerEnabled;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                setOuterState = setState;
                return FoxyLazyIndexedStack(
                  index: index,
                  children: [
                    Builder(
                      builder: (context) {
                        firstTickerEnabled = TickerMode.valuesOf(context)
                            .enabled;
                        return TextField(focusNode: firstFocus);
                      },
                    ),
                    Builder(
                      builder: (context) {
                        secondTickerEnabled = TickerMode.valuesOf(context)
                            .enabled;
                        return TextField(focusNode: secondFocus);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      expect(firstTickerEnabled, isTrue);
      expect(secondTickerEnabled, isNull);

      setOuterState(() => index = 1);
      await tester.pump();

      expect(firstTickerEnabled, isFalse);
      expect(secondTickerEnabled, isTrue);
      expect(firstFocus.canRequestFocus, isFalse);
      expect(secondFocus.canRequestFocus, isTrue);
    },
  );
}
