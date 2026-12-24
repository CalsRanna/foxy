import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/page/setting/font_family_picker_dialog.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Filtering with no matches blocks confirmation and resetting restores selection and highlight',
    (tester) async {
      String? result = 'unchanged';
      await _pumpHost(
        tester,
        initialValue: 'PingFang SC',
        onResult: (value) => result = value,
      );

      await tester.tap(find.text('打开'));
      await tester.pumpAndSettle();

      // Initially PingFang SC is selected and highlighted.
      expect(_selectedRadioValues(tester), ['PingFang SC']);
      expect(_tableSelectedKey(tester), 'PingFang SC');
      expect(_confirmButton(tester).enabled, isTrue);

      // Filter to another option so the selected font is hidden.
      await tester.enterText(_search, 'Inter');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(_confirmButton(tester).enabled, isFalse);
      await tester.tap(find.text('确定'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(FontFamilyPickerDialog), findsOneWidget);

      // Filter to zero results.
      await tester.enterText(_search, 'NoSuchFont');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(find.text('未找到匹配字体'), findsOneWidget);
      expect(_confirmButton(tester).enabled, isFalse);
      await tester.tap(find.text('确定'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(FontFamilyPickerDialog), findsOneWidget);

      // Reset restores the full list with the original selection checked and highlighted.
      await tester.tap(find.widgetWithText(ShadButton, '重置'));
      await tester.pumpAndSettle();
      expect(_selectedRadioValues(tester), ['PingFang SC']);
      expect(_tableSelectedKey(tester), 'PingFang SC');
      expect(_confirmButton(tester).enabled, isTrue);

      // Cancel returns null so the caller preserves the initial value.
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(find.byType(FontFamilyPickerDialog), findsNothing);
      expect(result, isNull);
    },
  );

  testWidgets(
    'Changing draft, filtering out, resetting, and canceling preserves the initial value',
    (tester) async {
      String? result = 'unchanged';
      await _pumpHost(
        tester,
        initialValue: 'PingFang SC',
        onResult: (value) => result = value,
      );

      await tester.tap(find.text('打开'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Inter'));
      await tester.pumpAndSettle();
      expect(_selectedRadioValues(tester), ['Inter']);
      expect(_tableSelectedKey(tester), 'Inter');

      await tester.enterText(_search, 'MissingFont');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(_confirmButton(tester).enabled, isFalse);

      await tester.tap(find.widgetWithText(ShadButton, '重置'));
      await tester.pumpAndSettle();
      expect(_selectedRadioValues(tester), ['Inter']);
      expect(_tableSelectedKey(tester), 'Inter');
      expect(_confirmButton(tester).enabled, isTrue);

      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(result, isNull);
    },
  );
}

Finder get _search => find.descendant(
  of: find.byType(ShadDialog).last,
  matching: find.byType(EditableText),
);

ShadButton _confirmButton(WidgetTester tester) =>
    tester.widget<ShadButton>(find.widgetWithText(ShadButton, '确定'));

Future<void> _pumpHost(
  WidgetTester tester, {
  required String? initialValue,
  required ValueChanged<String?> onResult,
}) async {
  tester.view.physicalSize = const Size(1280, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      theme: FoxyTheme.light(),
      materialThemeBuilder: FoxyTheme.materialTheme,
      home: Scaffold(
        body: Builder(
          builder: (context) => ShadButton(
            onPressed: () async {
              final selected = await DialogUtil.show<String>(
                context: context,
                builder: (_) => FontFamilyPickerDialog(
                  initialValue: initialValue,
                  fonts: const [
                    SystemFont(family: 'Inter', displayName: 'Inter'),
                    SystemFont(family: 'PingFang SC', displayName: '苹方-简'),
                  ],
                ),
              );
              onResult(selected);
            },
            child: const Text('打开'),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

List<String> _selectedRadioValues(WidgetTester tester) => tester
    .elementList(find.byType(ShadRadio<String>))
    .where((element) {
      final group = element
          .findAncestorStateOfType<ShadRadioGroupState<String>>()!;
      return group.effectiveController.value ==
          (element.widget as ShadRadio<String>).value;
    })
    .map((element) => (element.widget as ShadRadio<String>).value)
    .toList();

Object? _tableSelectedKey(WidgetTester tester) => tester
    .widget<FoxyDataTable<dynamic>>(
      find.byWidgetPredicate((widget) => widget is FoxyDataTable),
    )
    .selectedKey;
