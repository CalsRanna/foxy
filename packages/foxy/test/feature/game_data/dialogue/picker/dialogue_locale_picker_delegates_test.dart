import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/picker/locale/database_locale_editor.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  late _FakeGossipMenuOptionLocaleRepository repo;
  late FoxyStateViewModel stateVm;

  setUp(() {
    repo = _FakeGossipMenuOptionLocaleRepository();
    GetIt.instance.registerSingleton(LocaleQuerySettings());
    stateVm = FoxyStateViewModel();
    GetIt.instance.registerSingleton(stateVm);
    stateVm.setLocaleSettings(hasLocaleTables: true, localeEnabled: true);
    GetIt.instance.registerSingleton<GossipMenuOptionLocaleRepository>(repo);
    GetIt.instance.registerSingleton(
      ApplyDatabaseLocaleChangesUseCase(transaction: _FakeTransaction(repo)),
    );
  });

  tearDown(() => GetIt.instance.reset());

  group('DialogueLocalePickerDelegates gossip_menu_option locales', () {
    const optionOne = GossipMenuOptionKey(menuId: 100, optionId: 1);
    const optionTwo = GossipMenuOptionKey(menuId: 100, optionId: 2);

    test('returns an empty list for both entry points when an option has no locales', () async {
      final optionRows = await DialogueLocalePickerDelegates
          .gossipMenuOptionOptionText
          .onLoad(optionOne);
      final boxRows = await DialogueLocalePickerDelegates
          .gossipMenuOptionBoxText
          .onLoad(optionOne);

      expect(optionRows, isEmpty);
      expect(boxRows, isEmpty);
    });

    test('loads non-zhCN-only rows with locale, optionText, and boxText for both entry points', () async {
      repo.rows.add(
        const GossipMenuOptionLocaleEntity(
          menuId: 100,
          optionId: 1,
          locale: 'deDE',
          optionText: 'Hallo Welt',
          boxText: 'Wirklich fortfahren?',
        ),
      );

      final optionRows = await DialogueLocalePickerDelegates
          .gossipMenuOptionOptionText
          .onLoad(optionOne);
      final boxRows = await DialogueLocalePickerDelegates
          .gossipMenuOptionBoxText
          .onLoad(optionOne);

      for (final rows in [optionRows, boxRows]) {
        expect(rows, hasLength(1));
        expect(rows.single.originalLocale, 'deDE');
        expect(rows.single.values, {
          'locale': 'deDE',
          'optionText': 'Hallo Welt',
          'boxText': 'Wirklich fortfahren?',
        });
      }
    });

    test(
      'loads all locales and isolates sibling options under the same menu',
      () async {
        repo.rows.addAll(const [
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 1,
            locale: 'zhCN',
            optionText: '选项一中文',
            boxText: '确认一中文',
          ),
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 1,
            locale: 'deDE',
            optionText: 'Option Eins',
            boxText: 'Bestätigung Eins',
          ),
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 1,
            locale: 'koKR',
            optionText: '옵션 하나',
            boxText: '확인 하나',
          ),
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 2,
            locale: 'zhCN',
            optionText: '选项二中文',
            boxText: '确认二中文',
          ),
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 2,
            locale: 'frFR',
            optionText: 'Option Deux',
            boxText: 'Confirmation Deux',
          ),
        ]);

        final rowsOne = await DialogueLocalePickerDelegates
            .gossipMenuOptionOptionText
            .onLoad(optionOne);
        final rowsTwo = await DialogueLocalePickerDelegates
            .gossipMenuOptionBoxText
            .onLoad(optionTwo);

        expect(
          rowsOne.map((row) => row.originalLocale),
          unorderedEquals(['zhCN', 'deDE', 'koKR']),
        );
        expect(
          rowsTwo.map((row) => row.originalLocale),
          unorderedEquals(['zhCN', 'frFR']),
        );
      },
    );

    testWidgets(
      'round-tripping single-column edits preserves other columns, other locales, and sibling options',
      (tester) async {
        repo.rows.addAll(const [
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 1,
            locale: 'zhCN',
            optionText: '中文选项',
            boxText: '中文确认',
          ),
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 1,
            locale: 'deDE',
            optionText: 'DE Option',
            boxText: 'DE Box',
          ),
          GossipMenuOptionLocaleEntity(
            menuId: 100,
            optionId: 2,
            locale: 'deDE',
            optionText: 'Other Option',
            boxText: 'Other Box',
          ),
        ]);

        final optionController = StringFieldController()..init('主表选项');
        final boxController = StringFieldController()..init('主表确认');
        addTearDown(optionController.dispose);
        addTearDown(boxController.dispose);

        await tester.pumpWidget(
          _wrap(
            Column(
              children: [
                FoxyLocalePicker(
                  key: const ValueKey('option-picker'),
                  entry: optionOne.menuId,
                  ownerKey: optionOne,
                  controller: optionController,
                  title: '选项文本',
                  delegate:
                      DialogueLocalePickerDelegates.gossipMenuOptionOptionText,
                ),
                FoxyLocalePicker(
                  key: const ValueKey('box-picker'),
                  entry: optionOne.menuId,
                  ownerKey: optionOne,
                  controller: boxController,
                  title: '确认文本',
                  delegate:
                      DialogueLocalePickerDelegates.gossipMenuOptionBoxText,
                ),
              ],
            ),
          ),
        );

        // Open optionText editor and verify both zhCN and deDE rows appear.
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('option-picker')),
            matching: find.byIcon(HugeIcons.strokeRoundedGlobe),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(DatabaseLocaleEditor), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'zhCN'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, '中文选项'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'deDE'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'DE Option'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'Other Option'), findsNothing);

        // Edit only deDE optionText, add frFR, and save.
        await tester.enterText(
          find.widgetWithText(ShadInput, 'DE Option'),
          'DE Option Updated',
        );
        await tester.tap(find.widgetWithText(ShadButton, '添加'));
        await tester.pumpAndSettle();
        final editorInputs = find.descendant(
          of: find.byType(DatabaseLocaleEditor),
          matching: find.byType(ShadInput),
        );
        await tester.enterText(editorInputs.at(4), 'frFR');
        await tester.enterText(editorInputs.at(5), 'FR Option');
        await tester.tap(find.widgetWithText(ShadButton, '保存'));
        await tester.pumpAndSettle();

        expect(find.byType(DatabaseLocaleEditor), findsNothing);

        // Open boxText editor and verify all locales and existing boxText values survive.
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('box-picker')),
            matching: find.byIcon(HugeIcons.strokeRoundedGlobe),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(ShadInput, 'zhCN'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, '中文确认'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'deDE'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'DE Box'), findsOneWidget);
        expect(find.widgetWithText(ShadInput, 'frFR'), findsOneWidget);

        // Edit zhCN boxText and save.
        await tester.enterText(
          find.widgetWithText(ShadInput, '中文确认'),
          '中文确认更新',
        );
        await tester.tap(find.widgetWithText(ShadButton, '保存'));
        await tester.pumpAndSettle();

        // Reopen optionText editor to verify optionText values and other locales remained intact.
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('option-picker')),
            matching: find.byIcon(HugeIcons.strokeRoundedGlobe),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(ShadInput, '中文选项'), findsOneWidget);
        expect(
          find.widgetWithText(ShadInput, 'DE Option Updated'),
          findsOneWidget,
        );
        expect(find.widgetWithText(ShadInput, 'FR Option'), findsOneWidget);

        // Verify sibling option (menuId: 100, optionId: 2) stayed untouched.
        final siblingRows = await repo.getGossipMenuOptionLocalesForOption(
          optionTwo,
        );
        expect(siblingRows, hasLength(1));
        expect(siblingRows.single.locale, 'deDE');
        expect(siblingRows.single.optionText, 'Other Option');
        expect(siblingRows.single.boxText, 'Other Box');
      },
    );

    testWidgets(
      'saving a non-zhCN-only locale from empty state persists and reopens in both entry points',
      (tester) async {
        final optionController = StringFieldController()..init('Main');
        final boxController = StringFieldController()..init('Box');
        addTearDown(optionController.dispose);
        addTearDown(boxController.dispose);

        await tester.pumpWidget(
          _wrap(
            Column(
              children: [
                FoxyLocalePicker(
                  key: const ValueKey('option-picker'),
                  entry: optionOne.menuId,
                  ownerKey: optionOne,
                  controller: optionController,
                  title: '选项文本',
                  delegate:
                      DialogueLocalePickerDelegates.gossipMenuOptionOptionText,
                ),
                FoxyLocalePicker(
                  key: const ValueKey('box-picker'),
                  entry: optionOne.menuId,
                  ownerKey: optionOne,
                  controller: boxController,
                  title: '确认文本',
                  delegate:
                      DialogueLocalePickerDelegates.gossipMenuOptionBoxText,
                ),
              ],
            ),
          ),
        );

        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('option-picker')),
            matching: find.byIcon(HugeIcons.strokeRoundedGlobe),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('暂无多语言数据，点击添加按钮新增'), findsOneWidget);
        await tester.tap(find.widgetWithText(ShadButton, '添加'));
        await tester.pumpAndSettle();

        final inputs = find.descendant(
          of: find.byType(DatabaseLocaleEditor),
          matching: find.byType(ShadInput),
        );
        await tester.enterText(inputs.at(0), 'enGB');
        await tester.enterText(inputs.at(1), 'British Option');
        await tester.tap(find.widgetWithText(ShadButton, '保存'));
        await tester.pumpAndSettle();

        // Reopen boxText entry point: enGB row must be visible without zhCN.
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('box-picker')),
            matching: find.byIcon(HugeIcons.strokeRoundedGlobe),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(ShadInput, 'enGB'), findsOneWidget);
        final boxInputs = find.descendant(
          of: find.byType(DatabaseLocaleEditor),
          matching: find.byType(ShadInput),
        );
        await tester.enterText(boxInputs.at(1), 'British Confirm');
        await tester.tap(find.widgetWithText(ShadButton, '保存'));
        await tester.pumpAndSettle();

        // Reopen optionText: both enGB optionText and boxText are preserved.
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('option-picker')),
            matching: find.byIcon(HugeIcons.strokeRoundedGlobe),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(ShadInput, 'enGB'), findsOneWidget);
        expect(
          find.widgetWithText(ShadInput, 'British Option'),
          findsOneWidget,
        );
        expect(repo.rows.single.boxText, 'British Confirm');
      },
    );
  });
}

Widget _wrap(Widget child) {
  return ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    home: Scaffold(body: child),
  );
}

final class _FakeGossipMenuOptionLocaleRepository
    extends GossipMenuOptionLocaleRepository {
  final List<GossipMenuOptionLocaleEntity> rows = [];

  @override
  Future<void> destroyGossipMenuOptionLocale(
    GossipMenuOptionLocaleKey key,
  ) async {
    final index = rows.indexWhere(
      (row) => GossipMenuOptionLocaleKey.fromEntity(row) == key,
    );
    if (index < 0) throw RecordNotFoundException('record not found');
    rows.removeAt(index);
  }

  @override
  Future<GossipMenuOptionLocaleEntity?> getGossipMenuOptionLocale(
    GossipMenuOptionLocaleKey key,
  ) async {
    for (final row in rows) {
      if (GossipMenuOptionLocaleKey.fromEntity(row) == key) return row;
    }
    return null;
  }

  @override
  Future<List<GossipMenuOptionLocaleEntity>>
  getGossipMenuOptionLocalesForOption(GossipMenuOptionKey key) async {
    return rows
        .where(
          (row) => row.menuId == key.menuId && row.optionId == key.optionId,
        )
        .toList();
  }

  @override
  Future<void> storeGossipMenuOptionLocale(
    GossipMenuOptionLocaleEntity entity,
  ) async {
    final key = GossipMenuOptionLocaleKey.fromEntity(entity);
    if (rows.any((row) => GossipMenuOptionLocaleKey.fromEntity(row) == key)) {
      throw DuplicateKeyException('duplicate key');
    }
    rows.add(entity);
  }

  @override
  Future<void> updateGossipMenuOptionLocale(
    GossipMenuOptionLocaleKey originalKey,
    GossipMenuOptionLocaleEntity entity,
  ) async {
    final index = rows.indexWhere(
      (row) => GossipMenuOptionLocaleKey.fromEntity(row) == originalKey,
    );
    if (index < 0) throw RecordNotFoundException('record not found');
    rows[index] = entity;
  }
}

final class _FakeTransaction extends DatabaseTransaction {
  final _FakeGossipMenuOptionLocaleRepository repo;

  _FakeTransaction(this.repo);

  @override
  Future<T> execute<T>(Future<T> Function() action) async {
    final snapshot = List<GossipMenuOptionLocaleEntity>.of(repo.rows);
    try {
      return await action();
    } catch (_) {
      repo.rows
        ..clear()
        ..addAll(snapshot);
      rethrow;
    }
  }
}
