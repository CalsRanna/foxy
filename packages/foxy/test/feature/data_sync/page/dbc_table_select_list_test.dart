import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/page/dbc_export_dialog.dart';
import 'package:foxy/feature/data_sync/page/dbc_export_table_row.dart';
import 'package:foxy/feature/data_sync/page/dbc_table_select_list.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_registry.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  final achievementDef = DbcDefinitions.byTable['dbc_achievement']!;
  final areaTableDef = DbcDefinitions.byTable['dbc_area_table']!;
  final spellDef = DbcDefinitions.byTable['dbc_spell']!;

  Finder rowFinderFor(String tableName) =>
      find.byKey(ValueKey<String>(tableName));

  ColoredBox rowBackgroundFor(WidgetTester tester, String tableName) {
    return tester.widget<ColoredBox>(
      find
          .descendant(
            of: rowFinderFor(tableName),
            matching: find.byType(ColoredBox),
          )
          .first,
    );
  }

  ShadCheckbox checkboxFor(WidgetTester tester, String tableName) {
    return tester.widget<ShadCheckbox>(
      find.descendant(
        of: rowFinderFor(tableName),
        matching: find.byType(ShadCheckbox),
      ),
    );
  }

  FocusNode checkboxFocusNodeFor(WidgetTester tester, String tableName) {
    final focusFinder = find.descendant(
      of: find.descendant(
        of: rowFinderFor(tableName),
        matching: find.byType(ShadCheckbox),
      ),
      matching: find.byWidgetPredicate(
        (widget) => widget is Focus && widget.focusNode != null,
      ),
    );
    final focusWidget = tester.widget<Focus>(focusFinder.first);
    return focusWidget.focusNode!;
  }

  List<FadeTransition> checkboxFadeTransitionsFor(
    WidgetTester tester,
    String tableName,
  ) {
    return tester
        .widgetList<FadeTransition>(
          find.descendant(
            of: find.descendant(
              of: rowFinderFor(tableName),
              matching: find.byType(ShadCheckbox),
            ),
            matching: find.byType(FadeTransition),
          ),
        )
        .toList();
  }

  testWidgets(
    'Mouse toggles preserve row state, hover highlight, checkbox animation, and untouched rows',
    (tester) async {
      final initialItems = [
        DbcExportItem(
          definition: achievementDef,
          recordCount: 10,
          selected: true,
        ),
        DbcExportItem(
          definition: areaTableDef,
          recordCount: 25,
          selected: true,
        ),
        DbcExportItem(
          definition: spellDef,
          countError: 'count failed',
          selected: false,
        ),
      ];

      await tester.pumpWidget(
        _TableSelectListHarness(initialItems: initialItems),
      );
      await tester.pumpAndSettle();

      final row0Finder = rowFinderFor(achievementDef.tableName);
      final row1Finder = rowFinderFor(areaTableDef.tableName);
      expect(row0Finder, findsOneWidget);
      expect(row1Finder, findsOneWidget);

      final initialRow0State = tester.state<State<DbcExportTableRow>>(
        row0Finder,
      );
      final initialRow1State = tester.state<State<DbcExportTableRow>>(
        row1Finder,
      );
      final initialCheckbox0State = tester.state<State<ShadCheckbox>>(
        find.descendant(of: row0Finder, matching: find.byType(ShadCheckbox)),
      );
      final initialSwitcher0State = tester.state<State<AnimatedSwitcher>>(
        find.descendant(
          of: row0Finder,
          matching: find.byType(AnimatedSwitcher),
        ),
      );

      final expectedHoverColor = FoxyTheme.colorsOf(tester.element(row0Finder))
          .accent
          .withValues(alpha: FoxyTheme.alphaStrong);

      // Hover row 0 with a mouse pointer and verify hover highlight activates.
      final pointer = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(pointer.removePointer);
      await pointer.addPointer(location: Offset.zero);
      await tester.pump();

      await pointer.moveTo(tester.getCenter(row0Finder));
      await tester.pump();
      expect(
        rowBackgroundFor(tester, achievementDef.tableName).color,
        expectedHoverColor,
      );
      expect(
        rowBackgroundFor(tester, areaTableDef.tableName).color,
        FoxyTheme.transparent,
      );

      // Click row 0 repeatedly (uncheck -> check -> uncheck) while hovering.
      for (final expectedSelected in [false, true, false]) {
        await pointer.down(tester.getCenter(row0Finder));
        await pointer.up();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));

        // Row and checkbox State instances must not be recreated on toggle.
        expect(
          tester.state<State<DbcExportTableRow>>(row0Finder),
          same(initialRow0State),
        );
        expect(
          tester.state<State<DbcExportTableRow>>(row1Finder),
          same(initialRow1State),
        );
        expect(
          tester.state<State<ShadCheckbox>>(
            find.descendant(
              of: row0Finder,
              matching: find.byType(ShadCheckbox),
            ),
          ),
          same(initialCheckbox0State),
        );

        expect(
          tester.state<State<AnimatedSwitcher>>(
            find.descendant(
              of: row0Finder,
              matching: find.byType(AnimatedSwitcher),
            ),
          ),
          same(initialSwitcher0State),
        );

        // Hover highlight remains active and checkbox animates smoothly.
        expect(
          rowBackgroundFor(tester, achievementDef.tableName).color,
          expectedHoverColor,
        );
        expect(
          checkboxFor(tester, achievementDef.tableName).value,
          expectedSelected,
        );
        final midTransitions = checkboxFadeTransitionsFor(
          tester,
          achievementDef.tableName,
        );
        expect(midTransitions, isNotEmpty);
        expect(
          midTransitions.any(
            (transition) =>
                transition.opacity.value > 0 && transition.opacity.value < 1,
          ),
          isTrue,
          reason: 'Checkbox transition should be in progress mid-animation',
        );

        // Untouched rows retain their original state and non-hovered visuals.
        expect(checkboxFor(tester, areaTableDef.tableName).value, isTrue);
        expect(
          rowBackgroundFor(tester, areaTableDef.tableName).color,
          FoxyTheme.transparent,
        );
        expect(checkboxFor(tester, spellDef.tableName).value, isFalse);

        await tester.pumpAndSettle();
        expect(
          checkboxFadeTransitionsFor(
            tester,
            achievementDef.tableName,
          ).every((transition) => transition.opacity.value == 1.0),
          isTrue,
        );
      }
    },
  );

  testWidgets(
    'Keyboard Space and Enter toggles keep focus on the active row and preserve animation',
    (tester) async {
      final initialItems = [
        DbcExportItem(
          definition: achievementDef,
          recordCount: 10,
          selected: true,
        ),
        DbcExportItem(
          definition: areaTableDef,
          recordCount: 25,
          selected: true,
        ),
      ];

      await tester.pumpWidget(
        _TableSelectListHarness(initialItems: initialItems),
      );
      await tester.pumpAndSettle();

      final row0Finder = rowFinderFor(achievementDef.tableName);
      final row1Finder = rowFinderFor(areaTableDef.tableName);
      final initialRow0State = tester.state<State<DbcExportTableRow>>(
        row0Finder,
      );
      final initialSwitcher0State = tester.state<State<AnimatedSwitcher>>(
        find.descendant(
          of: row0Finder,
          matching: find.byType(AnimatedSwitcher),
        ),
      );
      final row0FocusNode = checkboxFocusNodeFor(
        tester,
        achievementDef.tableName,
      );

      // Focus row 0's checkbox.
      row0FocusNode.requestFocus();
      await tester.pump();
      expect(row0FocusNode.hasPrimaryFocus, isTrue);

      // Consecutive Space -> Enter -> Space toggles must keep focus and animate.
      final steps = [
        (key: LogicalKeyboardKey.space, expected: false),
        (key: LogicalKeyboardKey.enter, expected: true),
        (key: LogicalKeyboardKey.space, expected: false),
      ];
      for (final step in steps) {
        await tester.sendKeyEvent(step.key);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));

        expect(
          tester.state<State<DbcExportTableRow>>(row0Finder),
          same(initialRow0State),
        );
        expect(
          checkboxFocusNodeFor(tester, achievementDef.tableName),
          same(row0FocusNode),
        );
        expect(row0FocusNode.hasPrimaryFocus, isTrue);
        expect(
          checkboxFor(tester, achievementDef.tableName).value,
          step.expected,
        );
        expect(
          tester.state<State<AnimatedSwitcher>>(
            find.descendant(
              of: row0Finder,
              matching: find.byType(AnimatedSwitcher),
            ),
          ),
          same(initialSwitcher0State),
        );
        final midTransitions = checkboxFadeTransitionsFor(
          tester,
          achievementDef.tableName,
        );
        expect(midTransitions, isNotEmpty);
        expect(
          midTransitions.any(
            (transition) =>
                transition.opacity.value > 0 && transition.opacity.value < 1,
          ),
          isTrue,
          reason: 'Keyboard toggle should animate checkbox state transition',
        );
        expect(checkboxFor(tester, areaTableDef.tableName).value, isTrue);

        await tester.pumpAndSettle();
        expect(
          checkboxFadeTransitionsFor(
            tester,
            achievementDef.tableName,
          ).every((transition) => transition.opacity.value == 1.0),
          isTrue,
        );
      }

      // Tab to row 1 and toggle it with Space; row 0 keeps its state.
      final row1FocusNode = checkboxFocusNodeFor(
        tester,
        areaTableDef.tableName,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(row1FocusNode.hasPrimaryFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(row1FocusNode.hasPrimaryFocus, isTrue);
      expect(checkboxFor(tester, areaTableDef.tableName).value, isFalse);
      expect(checkboxFor(tester, achievementDef.tableName).value, isFalse);
      expect(row1Finder, findsOneWidget);
    },
  );

  testWidgets(
    'Record count updates keep row identity, focus, and hover intact',
    (tester) async {
      final harnessKey = GlobalKey<_TableSelectListHarnessState>();
      final initialItems = [
        DbcExportItem(
          definition: achievementDef,
          recordCount: 10,
          selected: true,
        ),
        DbcExportItem(
          definition: areaTableDef,
          recordCount: 25,
          selected: true,
        ),
      ];

      await tester.pumpWidget(
        _TableSelectListHarness(key: harnessKey, initialItems: initialItems),
      );
      await tester.pumpAndSettle();

      final row0Finder = rowFinderFor(achievementDef.tableName);
      final initialRow0State = tester.state<State<DbcExportTableRow>>(
        row0Finder,
      );
      final initialSwitcher0State = tester.state<State<AnimatedSwitcher>>(
        find.descendant(
          of: row0Finder,
          matching: find.byType(AnimatedSwitcher),
        ),
      );
      final row0FocusNode = checkboxFocusNodeFor(
        tester,
        achievementDef.tableName,
      );
      row0FocusNode.requestFocus();
      await tester.pump();

      final pointer = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(pointer.removePointer);
      await pointer.addPointer(location: Offset.zero);
      await pointer.moveTo(tester.getCenter(row0Finder));
      await tester.pump();

      final expectedHoverColor = FoxyTheme.colorsOf(tester.element(row0Finder))
          .accent
          .withValues(alpha: FoxyTheme.alphaStrong);

      harnessKey.currentState!.updateRecordCount(achievementDef.tableName, 99);
      await tester.pump();

      expect(
        tester.state<State<DbcExportTableRow>>(row0Finder),
        same(initialRow0State),
      );
      expect(
        tester.state<State<AnimatedSwitcher>>(
          find.descendant(
            of: row0Finder,
            matching: find.byType(AnimatedSwitcher),
          ),
        ),
        same(initialSwitcher0State),
      );
      expect(row0FocusNode.hasPrimaryFocus, isTrue);
      expect(
        rowBackgroundFor(tester, achievementDef.tableName).color,
        expectedHoverColor,
      );
      expect(find.text('99 条'), findsOneWidget);
    },
  );

  testWidgets(
    'Filtering and restoring a small list preserves row state across index shifts',
    (tester) async {
      final harnessKey = GlobalKey<_TableSelectListHarnessState>();
      final initialItems = [
        DbcExportItem(
          definition: achievementDef,
          recordCount: 10,
          selected: true,
        ),
        DbcExportItem(
          definition: areaTableDef,
          recordCount: 25,
          selected: true,
        ),
        DbcExportItem(definition: spellDef, recordCount: 40, selected: true),
      ];

      await tester.pumpWidget(
        _TableSelectListHarness(key: harnessKey, initialItems: initialItems),
      );
      await tester.pumpAndSettle();

      final initialSpellState = tester.state<State<DbcExportTableRow>>(
        rowFinderFor(spellDef.tableName),
      );
      final spellFocus = checkboxFocusNodeFor(tester, spellDef.tableName);
      spellFocus.requestFocus();
      await tester.pump();
      expect(spellFocus.hasPrimaryFocus, isTrue);

      // Filter down to Spell.dbc (moves from index 2 to index 0).
      harnessKey.currentState!.setQuery('spell');
      await tester.pump();

      expect(rowFinderFor(spellDef.tableName), findsOneWidget);
      expect(rowFinderFor(achievementDef.tableName), findsNothing);
      expect(
        tester.state<State<DbcExportTableRow>>(
          rowFinderFor(spellDef.tableName),
        ),
        same(initialSpellState),
      );
      expect(spellFocus.hasPrimaryFocus, isTrue);

      // Toggle Spell.dbc via keyboard while filtered.
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(checkboxFor(tester, spellDef.tableName).value, isFalse);
      expect(spellFocus.hasPrimaryFocus, isTrue);

      // Restore the full list (Spell.dbc moves back from index 0 to index 2).
      harnessKey.currentState!.setQuery('');
      await tester.pump();

      expect(rowFinderFor(achievementDef.tableName), findsOneWidget);
      expect(rowFinderFor(areaTableDef.tableName), findsOneWidget);
      expect(rowFinderFor(spellDef.tableName), findsOneWidget);
      expect(
        tester.state<State<DbcExportTableRow>>(
          rowFinderFor(spellDef.tableName),
        ),
        same(initialSpellState),
      );
      expect(spellFocus.hasPrimaryFocus, isTrue);
      expect(checkboxFor(tester, spellDef.tableName).value, isFalse);
      expect(checkboxFor(tester, achievementDef.tableName).value, isTrue);
      expect(checkboxFor(tester, areaTableDef.tableName).value, isTrue);
    },
  );

  testWidgets(
    'Search filter, toggle, and restore in DbcExportDialog preserve row identity and untouched states',
    (tester) async {
      final registry = _FakeDbcExportRegistry({
        achievementDef.tableName: 12,
        areaTableDef.tableName: 34,
        spellDef.tableName: 56,
      });
      final useCase = ExportDbcUseCase(
        registry: registry,
        dbcSyncUtil: DbcSyncUtil(),
        mysqlConfigProvider: () =>
            const MysqlConfig(database: 'acore_world', password: ''),
      );
      final vm = DbcExportWorkflowViewModel(
        useCase: useCase,
        configUtil: _MemoryConfigUtil({'dbc_dir': '/tmp/dbc'}),
      );
      addTearDown(vm.dispose);

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: Center(child: DbcExportDialog(vm: vm)),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Untoggle AreaTable before searching; Spell.dbc is further down the 66-item list.
      await tester.tap(rowFinderFor(areaTableDef.tableName));
      await tester.pumpAndSettle();
      expect(checkboxFor(tester, areaTableDef.tableName).value, isFalse);
      expect(checkboxFor(tester, achievementDef.tableName).value, isTrue);
      expect(
        vm.items.value
            .firstWhere((item) => item.tableName == spellDef.tableName)
            .selected,
        isTrue,
      );

      // Search for Spell.dbc; it shifts into the first list slot while retaining state.
      await tester.enterText(find.byType(ShadInput).first, 'Spell.dbc');
      await tester.tap(find.text('查询'));
      await tester.pumpAndSettle();

      expect(rowFinderFor(spellDef.tableName), findsOneWidget);
      expect(rowFinderFor(achievementDef.tableName), findsNothing);
      expect(rowFinderFor(areaTableDef.tableName), findsNothing);

      final filteredSpellState = tester.state<State<DbcExportTableRow>>(
        rowFinderFor(spellDef.tableName),
      );
      final spellFocusNode = checkboxFocusNodeFor(tester, spellDef.tableName);
      spellFocusNode.requestFocus();
      await tester.pump();

      final pointer = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(pointer.removePointer);
      await pointer.addPointer(location: Offset.zero);
      await pointer.moveTo(tester.getCenter(rowFinderFor(spellDef.tableName)));
      await tester.pump();

      // Toggle Spell.dbc via keyboard while filtered; focus and hover persist.
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(
        tester.state<State<DbcExportTableRow>>(
          rowFinderFor(spellDef.tableName),
        ),
        same(filteredSpellState),
      );
      expect(spellFocusNode.hasPrimaryFocus, isTrue);
      expect(checkboxFor(tester, spellDef.tableName).value, isFalse);

      // Reset search to restore the full list.
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();

      expect(rowFinderFor(achievementDef.tableName), findsOneWidget);
      expect(rowFinderFor(areaTableDef.tableName), findsOneWidget);
      expect(checkboxFor(tester, achievementDef.tableName).value, isTrue);
      expect(checkboxFor(tester, areaTableDef.tableName).value, isFalse);

      // Verify restored rows preserve focus across consecutive keyboard toggles.
      final restoredAreaFocus = checkboxFocusNodeFor(
        tester,
        areaTableDef.tableName,
      );
      final restoredAreaState = tester.state<State<DbcExportTableRow>>(
        rowFinderFor(areaTableDef.tableName),
      );
      restoredAreaFocus.requestFocus();
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(
        tester.state<State<DbcExportTableRow>>(
          rowFinderFor(areaTableDef.tableName),
        ),
        same(restoredAreaState),
      );
      expect(restoredAreaFocus.hasPrimaryFocus, isTrue);
      expect(checkboxFor(tester, areaTableDef.tableName).value, isTrue);
      expect(checkboxFor(tester, achievementDef.tableName).value, isTrue);
      expect(
        vm.items.value
            .firstWhere((item) => item.tableName == spellDef.tableName)
            .selected,
        isFalse,
      );
    },
  );
}

class _TableSelectListHarness extends StatefulWidget {
  final List<DbcExportItem> initialItems;

  const _TableSelectListHarness({super.key, required this.initialItems});

  @override
  State<_TableSelectListHarness> createState() =>
      _TableSelectListHarnessState();
}

class _TableSelectListHarnessState extends State<_TableSelectListHarness> {
  late List<DbcExportItem> _items;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _items = [...widget.initialItems];
  }

  void setQuery(String query) {
    setState(() {
      _query = query.trim().toLowerCase();
    });
  }

  void updateRecordCount(String tableName, int recordCount) {
    setState(() {
      _items = _items
          .map(
            (item) => item.tableName == tableName
                ? DbcExportItem(
                    definition: item.definition,
                    recordCount: recordCount,
                    countError: item.countError,
                    selected: item.selected,
                  )
                : item,
          )
          .toList();
    });
  }

  void _toggle(DbcExportItem target) {
    setState(() {
      _items = _items
          .map(
            (item) => item.tableName == target.tableName && item.canSelect
                ? item.copyWith(selected: !item.selected)
                : item,
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = _query.isEmpty
        ? _items
        : _items
              .where(
                (item) =>
                    item.dbcFileName.toLowerCase().contains(_query) ||
                    item.tableName.toLowerCase().contains(_query),
              )
              .toList();
    return ShadApp(
      theme: FoxyTheme.light(),
      home: Scaffold(
        body: SizedBox(
          width: 600,
          child: DbcTableSelectList(
            items: visibleItems,
            totalCount: _items.length,
            onToggle: _toggle,
          ),
        ),
      ),
    );
  }
}

final class _FakeDbcExportRegistry implements DbcExportRegistry {
  final Map<String, int> counts;

  _FakeDbcExportRegistry(this.counts);

  @override
  bool contains(String tableName) => true;

  @override
  Future<DbcExportCountResult> countRows(String tableName) async =>
      DbcExportCountResult.success(counts[tableName] ?? 1);

  @override
  Future<List<Map<String, dynamic>>> loadRows(String tableName) async => [
    {'ID': 1},
  ];
}

final class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil(this.data);

  @override
  String get configPath => 'memory:config.yaml';

  @override
  Future<Map<String, dynamic>> load() async => Map<String, dynamic>.of(data);

  @override
  Future<void> update(Map<String, dynamic> values) async {
    data.addAll(values);
  }
}
