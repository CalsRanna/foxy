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
                        FoxyButton.outline(
                          onPressed: () {},
                          child: const Text('查看引用'),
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

    final header = find.byType(FoxyPageHeader);
    final headerRect = tester.getRect(header);
    final tabRect = tester.getRect(find.byType(FoxyTab));

    setState(() => key = 42);
    await tester.pumpAndSettle();
    expect(tester.getRect(header), headerRect);

    setState(() => showActions = true);
    await tester.pumpAndSettle();
    expect(tester.widget<FoxyPageHeader>(header).trailing, isNull);
    expect(tester.getRect(header), headerRect);
    expect(tester.getRect(find.byType(FoxyTab)), tabRect);
    expect(tabRect.width, headerRect.width);
    final icon = tester.getRect(find.byType(FoxyIconButton));
    final action = tester.getRect(find.byType(FoxyButton));
    expect(icon.center.dy, tester.getCenter(find.byType(FoxyHeader)).dy);
    expect(action.left, icon.right + FoxyTheme.spacingSm);
    expect(action.right, headerRect.right - FoxyTheme.spacingLg);
  });
}
