import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('Detail header keeps its height when loaded actions appear', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 700);
    addTearDown(tester.view.reset);
    int? key;
    var showActions = false;
    late StateSetter setState;

    await tester.pumpWidget(
      ShadApp(
        home: StatefulBuilder(
          builder: (context, set) {
            setState = set;
            return Scaffold(
              body: FoxyDetailPageLayout(
                title: '物品详情',
                persistedKey: key,
                recordKey: key == null ? null : '#$key',
                recordName: key == null ? null : '霜狼',
                actions: showActions
                    ? [
                        FoxyIconButton.outline(
                          icon: HugeIcons.strokeRoundedLink,
                          size: FoxyIconButtonSize.sm,
                          onPressed: () {},
                        ),
                      ]
                    : const [],
                child: FoxyTab(
                  tabs: const [Text('基本信息')],
                  contents: const [SizedBox(height: 50)],
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    double headerHeight() {
      final header = find
          .ancestor(
            of: find.byType(FoxyHeader),
            matching: find.byType(Container),
          )
          .first;
      return tester.getSize(header).height;
    }

    final initialHeight = headerHeight();

    setState(() => key = 42);
    await tester.pumpAndSettle();
    expect(headerHeight(), initialHeight);

    setState(() => showActions = true);
    await tester.pumpAndSettle();
    expect(headerHeight(), initialHeight);
    expect(find.byType(FoxyIconButton), findsOneWidget);
  });
}
