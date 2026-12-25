import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  for (final (name, show, action, description, variant) in [
    (
      'Copy',
      DialogUtil.instance.confirmCopy,
      '复制',
      '确定要复制这条记录吗？',
      ShadButtonVariant.primary,
    ),
    (
      'Delete',
      DialogUtil.instance.confirmDelete,
      '删除',
      '确定要删除这条记录吗？此操作不可撤销。',
      ShadButtonVariant.destructive,
    ),
  ]) {
    testWidgets('$name confirmation uses standard text, style and results', (
      tester,
    ) async {
      await tester.pumpWidget(_host());
      final cancelled = show();
      await tester.pumpAndSettle();
      expect(find.text('确认$action'), findsOneWidget);
      expect(find.text(description), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(await cancelled, isFalse);

      final confirmed = show();
      await tester.pumpAndSettle();
      final button = find.widgetWithText(ShadButton, action);
      expect(tester.widget<ShadButton>(button).variant, variant);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(await confirmed, isTrue);
    });
  }

  testWidgets('A long error message can be read and dismissed', (tester) async {
    await tester.pumpWidget(_host());

    final message = List.filled(8, '保存失败，请检查数据库连接和当前用户的写入权限。').join();
    DialogUtil.instance.error(message);
    await tester.pumpAndSettle();

    expect(find.text(message), findsOneWidget);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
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
    expect(DialogUtil.listHeight(0), DialogContentHeight.small);
    expect(DialogUtil.listHeight(1), DialogContentHeight.small);
    expect(DialogUtil.listHeight(3), 42 + 3 * 42 + 2);
    expect(DialogUtil.listHeight(20), DialogContentHeight.large);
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
