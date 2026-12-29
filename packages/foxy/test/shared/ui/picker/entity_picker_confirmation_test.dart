import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy/shared/ui/picker/signed_entity_source.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('A reused entity picker reads the current field label on open', (
    tester,
  ) async {
    final controller = IntFieldController();
    final picker = FoxyEntityPicker<int>(
      controller: controller,
      delegate: FoxyEntityPickerDelegate<int>(
        title: FoxyMessage.literal('物品'),
        errorLabel: FoxyMessage.literal('查询失败'),
        filters: const [FoxyEntityPickerFilter(FoxyMessage.literal('ID'))],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('编号'),
            text: (id) => id.toString(),
          ),
        ],
        idOf: (id) => id,
        fetch: (_, _) async => const [],
        count: (_) async => 0,
      ),
    );
    for (final (label, title) in [
      ('奖励物品', '奖励物品选择器'),
      ('起始物品 2', '起始物品 2选择器'),
      ('物品选择器', '物品选择器'),
      (null, '物品'),
    ]) {
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyFormItem(label: label, child: picker),
          ),
        ),
      );
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ShadDialog, title), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
    }
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });

  for (final kind in [
    'Entity picker',
    'Positive entity picker',
    'Negative entity picker',
  ]) {
    final isNegative = kind == 'Negative entity picker';
    testWidgets(
      '$kind cannot confirm a stale selection after searching, resetting, or paging',
      (tester) async {
        final controller = IntFieldController()..init(isNegative ? -999 : 999);
        final pending = <Completer<List<int>>>[];
        Future<List<int>> fetch() {
          final result = Completer<List<int>>();
          pending.add(result);
          return result.future;
        }

        final source = SignedEntitySource(
          title: FoxyMessage.literal('选择实体'),
          errorLabel: FoxyMessage.literal('查询失败'),
          fetch: (_, _, _) async => (await fetch())
              .map((id) => SignedEntityBrief(id: id, name: '记录$id'))
              .toList(),
          count: (_, _) async => 100,
        );
        final picker = kind == 'Entity picker'
            ? FoxyEntityPicker<int>(
                controller: controller,
                delegate: FoxyEntityPickerDelegate<int>(
                  title: FoxyMessage.literal('选择实体'),
                  errorLabel: FoxyMessage.literal('查询失败'),
                  filters: const [
                    FoxyEntityPickerFilter(FoxyMessage.literal('ID')),
                  ],
                  columns: [
                    FoxyEntityPickerColumn<int>(
                      header: FoxyMessage.literal('名称'),
                      text: (id) => '记录$id',
                    ),
                  ],
                  idOf: (id) => id,
                  fetch: (_, _) => fetch(),
                  count: (_) async => 100,
                ),
              )
            : FoxySignedEntityPicker(
                controller: controller,
                positiveSource: source,
                negativeSource: source,
              );
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          controller.dispose();
        });
        await tester.pumpWidget(
          ShadApp(
            home: Scaffold(
              body: FoxyFormItem(label: '生物或物体 1', child: picker),
            ),
          ),
        );
        await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(_confirmButton(tester).enabled, isFalse);

        pending[0].complete([111]);
        await tester.pumpAndSettle();
        expect(find.text('生物或物体 1选择器'), findsOneWidget);
        expect(_confirmButton(tester).enabled, isFalse);
        await tester.tap(find.text('记录111'));
        await tester.pumpAndSettle();
        expect(_confirmButton(tester).enabled, isTrue);

        await tester.tap(find.text('查询'));
        await tester.pump();
        expect(_confirmButton(tester).enabled, isFalse);
        // Existing rows stay visible under the loading overlay instead of flashing empty.
        expect(find.text('记录111'), findsOneWidget);
        expect(find.byType(FoxyLoadingIndicator), findsOneWidget);
        pending[1].complete([222]);
        await tester.pumpAndSettle();
        expect(_confirmButton(tester).enabled, isFalse);

        await tester.tap(find.text('重置'));
        await tester.pump();
        pending[2].complete([111]);
        await tester.pumpAndSettle();
        expect(_confirmButton(tester).enabled, isFalse);
        await tester.tap(find.text('记录111'));
        await tester.pumpAndSettle();
        expect(_confirmButton(tester).enabled, isTrue);

        await tester.tap(find.byIcon(HugeIcons.strokeRoundedArrowRight01));
        await tester.pump();
        expect(_confirmButton(tester).enabled, isFalse);
        expect(find.byType(FoxyLoadingIndicator), findsOneWidget);
        pending[3].complete([333]);
        await tester.pumpAndSettle();
        expect(_confirmButton(tester).enabled, isFalse);
        await tester.tap(find.text('确定'), warnIfMissed: false);
        await tester.pumpAndSettle();
        expect(find.byType(ShadDialog), findsOneWidget);

        await tester.tap(find.text('记录333'));
        await tester.pumpAndSettle();
        expect(controller.collect(), isNegative ? -999 : 999);
        await tester.tap(find.text('确定'));
        await tester.pumpAndSettle();
        expect(controller.collect(), isNegative ? -333 : 333);

        await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        pending[4].complete([444]);
        await tester.pumpAndSettle();
        await tester.tap(find.text('记录444'));
        await tester.pump(const Duration(milliseconds: 120));
        await tester.tap(find.text('记录444'));
        await tester.pumpAndSettle();
        expect(controller.collect(), isNegative ? -444 : 444);
        expect(find.byType(ShadDialog), findsNothing);
      },
    );
  }
}

ShadButton _confirmButton(WidgetTester tester) =>
    tester.widget<ShadButton>(find.widgetWithText(ShadButton, '确定'));
