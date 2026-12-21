import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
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
