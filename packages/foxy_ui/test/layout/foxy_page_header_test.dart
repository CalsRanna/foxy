import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('Actions stay on the title row beside a two-row header', (
    tester,
  ) async {
    var pressed = false;
    const trailingKey = ValueKey('statistics');
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: FoxyPageHeader(
              title: '工作台',
              showBottomBorder: true,
              actions: [
                FoxyButton.outline(
                  onPressed: () => pressed = true,
                  child: const Text('查看'),
                ),
              ],
              bottom: const Text('版本信息'),
              trailing: const Column(
                key: trailingKey,
                mainAxisSize: MainAxisSize.min,
                children: [Text('模块数'), Text('58')],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final header = tester.getRect(find.byType(FoxyPageHeader));
    final title = tester.getRect(find.byType(FoxyHeader));
    final action = tester.getRect(find.byType(FoxyButton));
    final trailing = tester.getRect(find.byKey(trailingKey));
    expect(action.center.dy, title.center.dy);
    expect(action.right + FoxyTheme.spacingSm, trailing.left);
    expect(action.bottom, lessThan(tester.getTopLeft(find.text('版本信息')).dy));
    expect(trailing.center.dy, header.center.dy);

    await tester.tap(find.byType(FoxyButton));
    expect(pressed, isTrue);
  });
}
