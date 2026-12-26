import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  for (final (name, run, action, description, variant) in [
    (
      'Copy',
      DialogUtil.instance.copyRecord,
      '复制',
      '确定要复制这条记录吗？',
      ShadButtonVariant.primary,
    ),
    (
      'Delete',
      DialogUtil.instance.deleteRecord,
      '删除',
      '确定要删除这条记录吗？此操作不可撤销。',
      ShadButtonVariant.destructive,
    ),
  ]) {
    testWidgets('$name confirmation uses standard text, style and results', (
      tester,
    ) async {
      await tester.pumpWidget(_host());
      final context = tester.element(find.byType(Scaffold));
      var writes = 0;
      Future<void> write() async {
        writes++;
      }

      final cancelled = run(context, write);
      await tester.pumpAndSettle();
      expect(find.text('确认$action'), findsOneWidget);
      expect(find.text(description), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      await cancelled;
      expect(writes, 0);
      expect(find.text('$action成功'), findsNothing);

      final confirmed = run(context, write);
      await tester.pumpAndSettle();
      final button = find.widgetWithText(ShadButton, action);
      expect(tester.widget<ShadButton>(button).variant, variant);
      await tester.tap(button);
      await tester.pumpAndSettle();
      await confirmed;
      expect(writes, 1);
      expect(find.text('$action成功'), findsOneWidget);
    });

    testWidgets('$name shows the mapped error when the write fails', (
      tester,
    ) async {
      await tester.pumpWidget(_host());
      final result = run(tester.element(find.byType(Scaffold)), () async {
        throw const DuplicateKeyException('duplicate');
      });
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, action));
      await tester.pumpAndSettle();
      await result;
      expect(find.text('$action成功'), findsNothing);
      expect(find.text('$action失败：相同主键的记录已存在'), findsOneWidget);
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
    });

    testWidgets(
      '$name skips the write if the owner leaves during confirmation',
      (tester) async {
        await tester.pumpWidget(_host(body: const Text('owner')));
        final context = tester.element(find.text('owner'));
        var written = false;
        final result = run(context, () async {
          written = true;
        });
        await tester.pumpAndSettle();
        await tester.pumpWidget(_host());
        expect(context.mounted, isFalse);
        await tester.tap(find.widgetWithText(ShadButton, action));
        await tester.pumpAndSettle();
        await result;
        expect(written, isFalse);
        expect(find.text('$action成功'), findsNothing);
      },
    );
  }

  for (final fails in [false, true]) {
    testWidgets(
      'Leaving during a write suppresses ${fails ? 'error' : 'success'} feedback',
      (tester) async {
        await tester.pumpWidget(_host(body: const Text('owner')));
        final context = tester.element(find.text('owner'));
        final pending = Completer<void>();
        final result = DialogUtil.instance.deleteRecord(
          context,
          () => pending.future,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ShadButton, '删除'));
        await tester.pumpAndSettle();
        await tester.pumpWidget(_host());
        expect(context.mounted, isFalse);
        if (fails) {
          pending.completeError(const DuplicateKeyException('duplicate'));
        } else {
          pending.complete();
        }
        await result;
        await tester.pumpAndSettle();
        expect(find.text('删除成功'), findsNothing);
        expect(find.byType(ShadDialog), findsNothing);
      },
    );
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

Widget _host({Widget? body}) {
  return ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    home: Scaffold(body: body),
  );
}
