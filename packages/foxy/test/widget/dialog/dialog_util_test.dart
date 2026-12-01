import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/router/router.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'A short confirmation dialog is 480 pixels wide with right-aligned buttons',
    (tester) async {
      await tester.pumpWidget(_host());

      final result = DialogUtil.instance.confirm(
        title: '确认复制',
        description: '确定要复制这条记录吗？',
        confirmText: '复制',
      );
      await tester.pumpAndSettle();

      final frame = tester.getRect(_dialogFrame());
      final cancel = tester.getRect(find.widgetWithText(ShadButton, '取消'));
      final copy = find.widgetWithText(ShadButton, '复制');
      final copyButton = tester.getRect(copy);
      expect(frame.width, 480);
      expect(copyButton.right, frame.right - 24);
      expect(copyButton.left, cancel.right + 8);
      expect(copyButton.center.dy, cancel.center.dy);

      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(await result, isTrue);
    },
  );

  testWidgets('A long error dialog is 480 pixels wide', (tester) async {
    await tester.pumpWidget(_host());

    final message = List.filled(8, '保存失败，请检查数据库连接和当前用户的写入权限。').join();
    DialogUtil.instance.error(message);
    await tester.pumpAndSettle();

    expect(tester.getSize(_dialogFrame()).width, 480);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
  });

  testWidgets('A short error dialog has a right-aligned OK button', (
    tester,
  ) async {
    await tester.pumpWidget(_host());

    DialogUtil.instance.error('保存失败');
    await tester.pumpAndSettle();

    final frame = tester.getRect(_dialogFrame());
    final ok = find.widgetWithText(ShadButton, '确定');
    expect(tester.getRect(ok).right, frame.right - 24);
    await tester.tap(ok);
    await tester.pumpAndSettle();
  });

  testWidgets('loading dialog renders a compact frame and blocks back pop', (
    tester,
  ) async {
    await tester.pumpWidget(_host());

    DialogUtil.instance.loading(message: '正在连接数据库');
    await tester.pump();

    expect(find.text('正在连接数据库'), findsOneWidget);
    expect(
      tester.getSize(_dialogFrame()).width,
      lessThanOrEqualTo(DialogSize.small.width),
    );

    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.byType(ShadDialog), findsOneWidget);

    await DialogUtil.instance.dismiss();
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
  });

  test('DialogUtil.listHeight clamps unfiltered item counts to [120, 360]', () {
    expect(DialogUtil.listHeight(0), DialogContentHeight.small.height);
    expect(DialogUtil.listHeight(1), DialogContentHeight.small.height);
    expect(DialogUtil.listHeight(3), 42 + 3 * 42 + 2);
    expect(DialogUtil.listHeight(20), DialogContentHeight.large.height);
  });
}

Finder _dialogFrame() {
  return find
      .descendant(
        of: find.byType(ShadDialog),
        matching: find.byType(ConstrainedBox),
      )
      .first;
}

Widget _host() {
  return ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    home: const Scaffold(),
  );
}
