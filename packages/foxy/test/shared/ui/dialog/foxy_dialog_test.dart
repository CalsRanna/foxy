import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget Function(BuildContext) build) {
    return ShadApp(
      home: Scaffold(body: Builder(builder: (context) => build(context))),
    );
  }

  Future<void> openDialog(
    WidgetTester tester,
    WidgetBuilder builder, {
    bool barrierDismissible = true,
  }) async {
    await tester.pumpWidget(const ShadApp(home: Scaffold()));
    DialogUtil.show<void>(
      context: tester.element(find.byType(Scaffold)),
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
    await tester.pump();
  }

  testWidgets('Back closes a dismissible dialog', (tester) async {
    await openDialog(
      tester,
      (_) => const FoxyDialog(
        title: '导出设置',
        description: '选择需要导出的内容。',
        child: SizedBox(height: 40),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('导出设置'), findsOneWidget);
    expect(find.text('选择需要导出的内容。'), findsOneWidget);
    expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(FoxyDialog), findsNothing);
  });

  testWidgets(
    'A non-dismissible barrier hides the close button but allows footer actions',
    (tester) async {
      await openDialog(
        tester,
        (context) => FoxyDialog(
          title: '导出完成',
          actions: [
            FoxyButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('确定'),
            ),
          ],
          child: const Text('成功导出 1 个文件。'),
        ),
        barrierDismissible: false,
      );
      await tester.pumpAndSettle();
      expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsNothing);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsOneWidget);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsOneWidget);

      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsNothing);
    },
  );

  testWidgets('A non-dismissible dialog stays open on Back', (tester) async {
    await openDialog(
      tester,
      (context) => FoxyDialog(
        size: DialogSize.medium,
        title: '正在导入',
        dismissible: false,
        child: FoxyDialog.loadingPanel(
          context,
          label: '正在读取',
          detail: '当前版本 1.0.0',
        ),
      ),
    );
    expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(
      tester.state<NavigatorState>(find.byType(Navigator)).canPop(),
      isTrue,
    );
    expect(find.text('正在读取'), findsOneWidget);
    expect(find.text('当前版本 1.0.0'), findsOneWidget);
  });

  testWidgets('FoxyDialog.filterBar submits on Enter, Query, and Reset', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    var searchCount = 0;
    var resetCount = 0;

    await tester.pumpWidget(
      wrap(
        (context) => FoxyDialog(
          title: '选择项',
          child: FoxyDialog.filterBar(
            fields: [
              FoxyDialog.filterInput(
                controller: controller,
                placeholder: '名称或值',
                onSubmitted: () => searchCount++,
              ),
            ],
            onSearch: () => searchCount++,
            onReset: () {
              controller.clear();
              resetCount++;
            },
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(EditableText), '火焰');
    await tester.pump();
    expect(searchCount, 0);

    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    expect(searchCount, 1);

    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pump();
    expect(searchCount, 2);

    await tester.tap(find.widgetWithText(ShadButton, '重置'));
    await tester.pump();
    expect(resetCount, 1);
    expect(controller.text, isEmpty);
  });

  testWidgets('FoxyDialog.sectionTitle marks header semantics', (tester) async {
    final handle = tester.ensureSemantics();
    try {
      await tester.pumpWidget(
        wrap((context) => FoxyDialog.sectionTitle(context, '需求条件')),
      );
      await tester.pump();

      final node = tester.getSemantics(find.text('需求条件'));
      expect(node.flagsCollection.isHeader, isTrue);
    } finally {
      handle.dispose();
    }
  });

  testWidgets(
    'FoxyDialog.progressPanel falls back to indeterminate spinner on NaN and non-finite ratios',
    (tester) async {
      for (final ratio in [
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        await tester.pumpWidget(
          wrap(
            (context) => FoxyDialog.progressPanel(
              context,
              ratio: ratio,
              label: '',
              detail: '计算进度中',
            ),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull);
        expect(find.byType(FoxyLoadingIndicator), findsOneWidget);
        expect(find.byType(LinearProgressIndicator), findsNothing);
        expect(find.text('正在准备'), findsOneWidget);
        expect(find.textContaining('NaN'), findsNothing);
      }
    },
  );

  testWidgets('FoxyDialog.progressPanel clamps finite ratios to [0, 1]', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        (context) => FoxyDialog.progressPanel(
          context,
          ratio: 1.5,
          label: '正在导出',
          detail: '已完成',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
  });

  testWidgets('FoxyDialog.progressPanel respects reduced motion preference', (
    tester,
  ) async {
    Widget buildPanel({required bool disableAnimations}) {
      return MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: Builder(
              builder: (context) => FoxyDialog.progressPanel(
                context,
                ratio: 0.5,
                label: '正在导出',
                detail: '进度 50%',
              ),
            ),
          ),
        ),
      );
    }

    await tester.pumpWidget(buildPanel(disableAnimations: true));
    await tester.pump();
    final reducedTween = tester.widget<TweenAnimationBuilder<double>>(
      find.byType(TweenAnimationBuilder<double>),
    );
    expect(reducedTween.duration, Duration.zero);

    await tester.pumpWidget(buildPanel(disableAnimations: false));
    await tester.pump();
    final normalTween = tester.widget<TweenAnimationBuilder<double>>(
      find.byType(TweenAnimationBuilder<double>),
    );
    expect(normalTween.duration, FoxyTheme.motionNormal);
  });
}
