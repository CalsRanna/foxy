import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/locale/database_locale_editor.dart';
import 'package:foxy/shared/ui/picker/locale/dbc_locale_field_editor.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  late FoxyStateViewModel stateVm;

  setUp(() {
    GetIt.instance.registerSingleton(LocaleQuerySettings());
    stateVm = FoxyStateViewModel();
    GetIt.instance.registerSingleton(stateVm);
    stateVm.setLocaleSettings(hasLocaleTables: true, localeEnabled: true);
  });

  tearDown(() => GetIt.instance.reset());

  for (final dbc in [false, true]) {
    testWidgets(
      'Open ${dbc ? 'DBC' : 'database'} locale editor relabels without losing the draft',
      (tester) async {
        final language = ValueNotifier(FoxyTexts.chinese);
        addTearDown(language.dispose);
        final controller = StringFieldController()..init('测试');
        addTearDown(controller.dispose);
        var loads = 0;
        final FoxyLocaleEditorDelegate delegate = dbc
            ? DbcLocaleFieldEditorDelegate(
                field: DbcLocaleFields.spellName,
                onLoad: (_) async {
                  loads++;
                  return DbcLocaleFieldCodec.empty();
                },
                onSave: (_, _) async {},
              )
            : DatabaseLocaleEditorDelegate(
                fields: ['locale', 'name'],
                fieldLabels: [
                  FoxyMsg.metadataCreatureTextLanguage,
                  FoxyMsg.metadataCreaturePickerName,
                ],
                onLoad: (_) async {
                  loads++;
                  return [
                    DatabaseLocaleRow.persisted({
                      'locale': 'zhCN',
                      'name': '测试',
                    }),
                  ];
                },
                onSave: (_, _) async {},
              );
        await tester.pumpWidget(
          ValueListenableBuilder(
            valueListenable: language,
            builder: (_, texts, child) =>
                FoxyTextScope(texts: texts, child: child!),
            child: _wrap(
              Builder(
                builder: (context) => FoxyLocalePicker(
                  entry: 1,
                  controller: controller,
                  title: context.t.shared.localePicker.editTranslations,
                  delegate: delegate,
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.byIcon(HugeIcons.strokeRoundedGlobe));
        await tester.pumpAndSettle();
        final editor = find.byType(
          dbc ? DbcLocaleFieldEditor : DatabaseLocaleEditor,
        );
        final input = find
            .descendant(of: editor, matching: find.byType(EditableText))
            .first;
        await tester.enterText(input, '未保存');
        language.value = FoxyTexts.english;
        await tester.pumpAndSettle();
        if (!dbc) {
          expect(find.text('Language'), findsOneWidget);
          expect(find.text('Name'), findsOneWidget);
        }
        expect(find.text('Edit translations'), findsOneWidget);
        language.value = LanguageEdition.community('en-US', {
          'shared.yaml':
              'localePicker:\n  editTranslations: Translate this field',
        }).texts;
        await tester.pumpAndSettle();
        expect(find.text('Translate this field'), findsOneWidget);
        expect(tester.widget<EditableText>(input).controller.text, '未保存');
        expect(loads, 1);
      },
    );
  }

  testWidgets('Rapid taps while loading open DatabaseLocaleEditor only once', (
    tester,
  ) async {
    final completer = Completer<List<DatabaseLocaleRow>>();
    var loadCalls = 0;
    final controller = StringFieldController()..init('测试');
    addTearDown(controller.dispose);

    final delegate = DatabaseLocaleEditorDelegate(
      fields: ['locale', 'name'],
      fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
      onLoad: (entry) {
        loadCalls++;
        return completer.future;
      },
      onSave: (entry, changes) async {},
    );

    await tester.pumpWidget(
      _wrap(
        FoxyLocalePicker(
          entry: 1,
          controller: controller,
          title: '名称',
          delegate: delegate,
        ),
      ),
    );

    final globe = find.byIcon(HugeIcons.strokeRoundedGlobe);
    await tester.tap(globe);
    await tester.tap(globe);
    await tester.tap(globe);
    await tester.pump();

    expect(loadCalls, 1);
    expect(find.byType(DatabaseLocaleEditor), findsNothing);

    completer.complete([
      DatabaseLocaleRow.persisted({'locale': 'zhCN', 'name': '测试'}),
    ]);
    await tester.pumpAndSettle();

    expect(loadCalls, 1);
    expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
  });

  testWidgets(
    'Rapid taps while loading open CompositeKeyLocaleEditorDelegate only once',
    (tester) async {
      final completer = Completer<List<DatabaseLocaleRow>>();
      var loadCalls = 0;
      final controller = StringFieldController()..init('测试');
      addTearDown(controller.dispose);

      final delegate = CompositeKeyLocaleEditorDelegate(
        fields: ['locale', 'optionText'],
        fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('选项文本')],
        onLoad: (key) {
          loadCalls++;
          return completer.future;
        },
        onSave: (key, changes) async {},
      );

      await tester.pumpWidget(
        _wrap(
          FoxyLocalePicker(
            entry: null,
            ownerKey: (10, 1),
            controller: controller,
            title: '选项文本',
            delegate: delegate,
          ),
        ),
      );

      final globe = find.byIcon(HugeIcons.strokeRoundedGlobe);
      await tester.tap(globe);
      await tester.tap(globe);
      await tester.pump();

      expect(loadCalls, 1);

      completer.complete(const []);
      await tester.pumpAndSettle();

      expect(loadCalls, 1);
      expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
    },
  );

  testWidgets('Rapid taps while loading open DbcLocaleFieldEditor only once', (
    tester,
  ) async {
    final completer = Completer<List<DbcLocaleFieldValue>>();
    var loadCalls = 0;
    final controller = StringFieldController()..init('寒冰箭');
    addTearDown(controller.dispose);

    final delegate = DbcLocaleFieldEditorDelegate(
      field: DbcLocaleFields.spellName,
      onLoad: (entry) {
        loadCalls++;
        return completer.future;
      },
      onSave: (entry, values) async {},
    );

    await tester.pumpWidget(
      _wrap(
        FoxyLocalePicker(
          entry: 133,
          controller: controller,
          title: '法术名称',
          delegate: delegate,
        ),
      ),
    );

    final globe = find.byIcon(HugeIcons.strokeRoundedGlobe);
    await tester.tap(globe);
    await tester.tap(globe);
    await tester.pump();

    expect(loadCalls, 1);

    completer.complete(DbcLocaleFieldCodec.empty());
    await tester.pumpAndSettle();

    expect(loadCalls, 1);
    expect(find.byType(DbcLocaleFieldEditor), findsOneWidget);
  });

  testWidgets(
    'FoxyLocalePicker can reopen after load failure, cancel, close icon, and save',
    (tester) async {
      var loadCalls = 0;
      var shouldFail = true;
      final controller = StringFieldController()..init('测试');
      addTearDown(controller.dispose);

      final delegate = DatabaseLocaleEditorDelegate(
        fields: ['locale', 'name'],
        fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
        onLoad: (entry) async {
          loadCalls++;
          if (shouldFail) {
            throw StateError('transient load failure');
          }
          return [
            DatabaseLocaleRow.persisted({'locale': 'zhCN', 'name': '测试'}),
          ];
        },
        onSave: (entry, changes) async {},
      );

      await tester.pumpWidget(
        _wrap(
          FoxyLocalePicker(
            entry: 1,
            controller: controller,
            title: '名称',
            delegate: delegate,
          ),
        ),
      );

      final globe = find.byIcon(HugeIcons.strokeRoundedGlobe);

      // 1. Load failure: dismiss error dialog, then reopen.
      await tester.tap(globe);
      await tester.pumpAndSettle();
      expect(find.textContaining('加载失败'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(loadCalls, 1);

      // 2. Open succeeds -> cancel -> reopen.
      shouldFail = false;
      await tester.tap(globe);
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsNothing);
      expect(loadCalls, 2);

      // 3. Reopen -> close via X icon -> reopen.
      await tester.tap(globe);
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedCancel01));
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsNothing);
      expect(loadCalls, 3);

      // 4. Reopen -> save -> reopen.
      await tester.tap(globe);
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '保存'));
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsNothing);
      expect(loadCalls, 4);

      await tester.tap(globe);
      await tester.pumpAndSettle();
      expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
      expect(loadCalls, 5);
    },
  );
}

Widget _wrap(Widget child) {
  return ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    home: Scaffold(body: child),
  );
}
