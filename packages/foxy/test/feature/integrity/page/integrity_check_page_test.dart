import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/page/integrity_check_dialog.dart';
import 'package:foxy/feature/integrity/page/integrity_check_page.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../support/in_memory_integrity_issue_store.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  Widget wrapApp() {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: const Scaffold(body: IntegrityCheckPage()),
    );
  }

  void register(IntegrityCheckUseCase useCase, {RouterFacade? facade}) {
    DI.ensureInitialized();
    GetIt.instance.pushNewScope();
    GetIt.instance.registerSingleton(useCase);
    if (facade != null) GetIt.instance.registerSingleton(facade);
  }

  testWidgets('shows idle placeholders and empty table before any scan', (
    tester,
  ) async {
    register(_useCase(_FakeQuery(const {})));
    await tester.pumpWidget(wrapApp());

    expect(find.text('数据体检'), findsOneWidget);
    final startButtonFinder = find.widgetWithText(ShadButton, '开始体检');
    expect(startButtonFinder, findsOneWidget);
    expect(tester.widget<ShadButton>(startButtonFinder).leading, isNull);
    expect(find.byType(FoxyDataTable<IntegrityIssue>), findsOneWidget);
    expect(find.byType(FoxyPagination), findsOneWidget);
    expect(find.text('全部 0'), findsOneWidget);
    expect(find.text('暂无数据'), findsOneWidget);
    expect(find.text('共 0 条'), findsNothing);
    expect(find.text('错误'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(4));
  });

  testWidgets(
    'shows scanning progress in a dialog without switching page content, then clean state after a clean scan',
    (tester) async {
      final query = _FakeQuery(_lootTable)..gate = Completer<void>();
      register(_useCase(query));
      await tester.pumpWidget(wrapApp());
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);

      await tester.tap(find.text('开始体检'));
      await tester.pump();
      await tester.pump();

      expect(find.byType(IntegrityCheckDialog), findsOneWidget);
      expect(find.text('正在体检'), findsOneWidget);
      expect(find.text('取消体检'), findsOneWidget);
      expect(find.text('正在扫描 掉落物品缺失…'), findsOneWidget);
      expect(find.textContaining('已完成 0 / 1 条规则'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      // Underlying page content stays unchanged while the dialog is open.
      expect(find.byType(FoxyDataTable<IntegrityIssue>), findsOneWidget);
      expect(find.text('暂无数据'), findsOneWidget);
      expect(find.text('—'), findsNWidgets(4));

      // Back/Esc is blocked while a scan is in flight.
      await nav.maybePop();
      await tester.pump();
      expect(find.text('正在体检'), findsOneWidget);

      query.gate!.complete();
      await tester.pumpAndSettle();
      expect(find.text('体检完成'), findsOneWidget);
      expect(find.textContaining('未发现数据问题'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(find.byType(ShadDialog), findsNothing);
      expect(find.byType(FoxyDataTable<IntegrityIssue>), findsOneWidget);
      expect(find.text('暂无数据'), findsOneWidget);
      expect(find.text('共 0 条'), findsNothing);
      expect(find.text('—'), findsNothing);
    },
  );

  testWidgets('renders issues, filters by severity and keyword', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    expect(find.text('体检完成'), findsOneWidget);
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    expect(find.text('错误 1'), findsOneWidget);
    expect(find.text('警告 0'), findsOneWidget);
    expect(find.text('共 1 条'), findsOneWidget);
    expect(find.bySemanticsLabel('前往修复'), findsOneWidget);
    expect(find.bySemanticsLabel('向博学者询问此问题'), findsOneWidget);
    expect(find.text('掉落物品缺失'), findsOneWidget);

    await tester.tap(find.text('警告 0'));
    await tester.pumpAndSettle();
    expect(find.byType(FoxyPagination), findsOneWidget);
    expect(find.text('共 0 条'), findsNothing);
    expect(find.text('暂无数据'), findsOneWidget);

    await tester.tap(find.text('全部 1'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(ShadInput), '不存在的关键字');
    await tester.pumpAndSettle();
    expect(find.byType(FoxyPagination), findsOneWidget);
    expect(find.text('共 0 条'), findsNothing);
    expect(find.text('暂无数据'), findsOneWidget);

    await tester.enterText(find.byType(ShadInput), 'creature_loot_template');
    await tester.pumpAndSettle();
    expect(find.text('共 1 条'), findsOneWidget);
  });

  testWidgets('keeps results and filters across visits until a new scan', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(ShadInput), '409');
    await tester.tap(find.text('警告 0'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox.shrink());
    query.issueRows = 0;
    await tester.pumpWidget(wrapApp());
    await tester.pumpAndSettle();
    expect(find.text('错误 1'), findsOneWidget);
    expect(find.text('409'), findsOneWidget);
    expect(find.text('暂无数据'), findsOneWidget);

    // Starting and cancelling a re-scan keeps existing results and filters.
    query.gate = Completer<void>();
    await tester.tap(find.text('开始体检'));
    await tester.pump();
    await tester.pump();
    expect(find.text('正在体检'), findsOneWidget);
    expect(find.text('错误 1'), findsOneWidget);
    expect(find.text('409'), findsOneWidget);
    await tester.tap(find.text('取消体检'));
    await tester.pump();
    query.gate!.complete();
    await tester.pumpAndSettle();
    expect(find.text('体检已取消'), findsOneWidget);
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expect(find.text('错误 1'), findsOneWidget);
    expect(find.text('409'), findsOneWidget);
    expect(find.text('暂无数据'), findsOneWidget);

    // Completing a new scan replaces results and resets filters.
    query.gate = null;
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expect(find.text('全部 0'), findsOneWidget);
    expect(find.text('暂无数据'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(wrapApp());
    expect(find.text('全部 0'), findsOneWidget);
    expect(find.text('暂无数据'), findsOneWidget);
  });

  testWidgets('cancel shows cancelled dialog and restores the idle state', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..gate = Completer<void>();
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pump();
    await tester.pump();

    expect(find.text('取消体检'), findsOneWidget);
    await tester.tap(find.text('取消体检'));
    await tester.pump();
    expect(find.text('正在取消'), findsOneWidget);
    expect(find.text('正在取消扫描…'), findsOneWidget);
    query.gate!.complete();
    await tester.pumpAndSettle();

    expect(find.text('体检已取消'), findsOneWidget);
    expect(find.text('数据体检已取消。'), findsOneWidget);
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    expect(find.byType(ShadDialog), findsNothing);
    expect(find.text('暂无数据'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(4));
    expect(find.text('开始体检'), findsOneWidget);
  });

  testWidgets('scan failure requires closing only one error dialog', (
    tester,
  ) async {
    final query = _FakeQuery(
      _lootTable,
    )..error = const DatabaseNotConnectedException('database is not connected');
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());

    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();

    expect(find.text('错误'), findsWidgets);
    expect(find.text(FoxyExceptions.message(query.error!)), findsOneWidget);
    expect(find.text('重试'), findsNothing);

    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
    expect(find.text('暂无数据'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(4));
  });

  testWidgets('fix action pushes the resolved detail route', (tester) async {
    final facade = RouterFacade()..navigateToMenu(RouterMenu.integrityCheck);
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query), facade: facade);
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    final fixButton = tester
        .widgetList<FoxyIconButton>(find.byType(FoxyIconButton))
        .firstWhere((button) => button.tooltip == '前往修复');
    expect(fixButton.enabled, isTrue);
    fixButton.onPressed();
    await tester.pump();

    final lastNode = facade.path.value.last;
    expect(lastNode.label, RouterMenu.creatureLootTemplate.detailLabel);
    expect(facade.activeMenu, RouterMenu.integrityCheck);
  });

  testWidgets('row ask-agent button navigates to agent with issue context', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final facade = RouterFacade()..navigateToMenu(RouterMenu.integrityCheck);
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query), facade: facade);
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('向博学者询问此问题'));
    await tester.pumpAndSettle();

    final lastNode = facade.path.value.last;
    expect(lastNode.menu, RouterMenu.agent);
    final route = lastNode.route as AgentRoute;
    final context = route.args?.initialRecordContext;
    expect(context, isNotNull);
    expect(context!.table, 'creature_loot_template');
    expect(context.recordName, '掉落物品缺失');
    expect(context.displayLabel, contains('掉落物品缺失'));
    expect(context.summaryFields['异常原因'], contains('4828'));
  });

  testWidgets(
    'falls back to detail dialog with ask-agent when no detail route exists',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final facade = RouterFacade()..navigateToMenu(RouterMenu.integrityCheck);
      final store = InMemoryIntegrityIssueStore();
      await store.insertBatch(
        scanId: 'scan-unmapped',
        issues: const [
          IntegrityIssue(
            rule: IntegrityRuleId.worldDbcReferenceMissing,
            table: 'custom_unmapped_table',
            tableLabel: '自定义未映射表',
            recordKey: '9001',
            reason: '引用的法术 99999 在 Spell.dbc 中不存在',
            keyValues: {'id': 9001},
          ),
        ],
      );
      await store.storeReport(
        const IntegrityReport(
          scanId: 'scan-unmapped',
          ruleResults: [
            IntegrityRuleResult(
              rule: IntegrityRuleId.worldDbcReferenceMissing,
              totalCount: 1,
            ),
          ],
          skippedDbcTables: [],
          scannedTableCount: 1,
          scannedRuleCount: 1,
        ),
      );
      register(_useCase(_FakeQuery(_lootTable), store: store), facade: facade);

      await tester.pumpWidget(wrapApp());
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('前往修复'), findsNothing);
      final detailButton = tester
          .widgetList<FoxyIconButton>(find.byType(FoxyIconButton))
          .firstWhere((button) => button.tooltip == '查看详情');
      expect(detailButton.tooltip, '查看详情');

      await tester.tap(find.bySemanticsLabel('查看详情'));
      await tester.pumpAndSettle();

      expect(find.text('体检问题详情'), findsOneWidget);
      expect(find.text('自定义未映射表（custom_unmapped_table）'), findsOneWidget);
      expect(find.text('id = 9001'), findsOneWidget);

      await tester.tap(find.text('问博学者'));
      await tester.pumpAndSettle();

      final lastNode = facade.path.value.last;
      expect(lastNode.menu, RouterMenu.agent);
      final route = lastNode.route as AgentRoute;
      final context = route.args?.initialRecordContext;
      expect(context?.table, 'custom_unmapped_table');
      expect(context?.recordName, '世界库→DBC 引用缺失');
      expect(context?.summaryFields['异常原因'], contains('99999'));
    },
  );

  testWidgets(
    'loads persisted report on open, paginates via database, and resets to page 1 on filter changes',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final store = InMemoryIntegrityIssueStore();
      await store.insertBatch(
        scanId: 'scan-persisted',
        issues: [
          for (var i = 1; i <= 5; i++)
            IntegrityIssue(
              rule: i <= 3
                  ? IntegrityRuleId.lootItemMissing
                  : IntegrityRuleId.creatureConfigBroken,
              table: 'creature_loot_template',
              tableLabel: '击杀掉落',
              recordKey: 'Entry=$i',
              reason: '问题原因 #$i',
              keyValues: {'Entry': i, 'Item': i},
            ),
        ],
      );
      await store.storeReport(
        const IntegrityReport(
          scanId: 'scan-persisted',
          ruleResults: [
            IntegrityRuleResult(
              rule: IntegrityRuleId.lootItemMissing,
              totalCount: 3,
            ),
            IntegrityRuleResult(
              rule: IntegrityRuleId.creatureConfigBroken,
              totalCount: 2,
            ),
          ],
          skippedDbcTables: [],
          scannedTableCount: 1,
          scannedRuleCount: 2,
        ),
      );

      final useCase = _useCase(_FakeQuery(_lootTable), store: store);
      DI.ensureInitialized();
      GetIt.instance.pushNewScope();
      GetIt.instance.registerSingleton(useCase);
      final vm = IntegrityCheckViewModel(useCase: useCase, pageSize: 2);
      GetIt.instance.registerSingleton(vm);

      await tester.pumpWidget(wrapApp());
      await tester.pumpAndSettle();

      expect(find.text('全部 5'), findsOneWidget);
      expect(find.text('共 5 条'), findsOneWidget);
      expect(find.byType(FoxyPagination), findsOneWidget);
      expect(find.text('问题原因 #1'), findsOneWidget);
      expect(find.text('问题原因 #2'), findsOneWidget);
      expect(find.text('问题原因 #3'), findsNothing);

      await tester.tap(find.bySemanticsLabel('下一页'));
      await tester.pumpAndSettle();

      expect(find.text('问题原因 #3'), findsOneWidget);
      expect(find.text('问题原因 #4'), findsOneWidget);
      expect(find.text('问题原因 #1'), findsNothing);

      await tester.tap(find.text('警告 2'));
      await tester.pumpAndSettle();

      expect(vm.currentPage.value, 1);
      expect(find.text('共 2 条'), findsOneWidget);
      expect(find.text('问题原因 #4'), findsOneWidget);
      expect(find.text('问题原因 #5'), findsOneWidget);
      expect(store.queryCalls.last.severity, IntegritySeverity.warning);
      expect(store.queryCalls.last.page, 1);
    },
  );
}

const _lootTable = {
  'creature_loot_template': ['Entry', 'Item', 'Reference', 'GroupId'],
  'item_template': ['entry'],
};

IntegrityCheckUseCase _useCase(
  _FakeQuery query, {
  InMemoryIntegrityIssueStore? store,
}) {
  return IntegrityCheckUseCase(
    graph: ReferenceGraph.fromSemantics(const {}, matchModeOverrides: const {}),
    routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
    rules: const [IntegrityRuleId.lootItemMissing],
    query: query.call,
    issueStore: store ?? InMemoryIntegrityIssueStore(),
  );
}

final class _FakeQuery {
  final Map<String, List<String>> tables;

  /// Optional gate awaited before answering data queries.
  Completer<void>? gate;

  /// Optional exception thrown when any query executes.
  Object? error;

  int issueRows = 0;

  _FakeQuery(this.tables);

  Future<List<Map<String, Object?>>> call(
    String sql,
    List<Object?> params,
  ) async {
    if (error != null) throw error!;
    if (sql.contains('FROM information_schema.tables')) {
      return [
        for (final name in params.skip(1).cast<String>())
          if (tables.containsKey(name)) {'s': 'world', 't': name},
      ];
    }
    if (sql.contains('FROM information_schema.columns')) {
      return [
        for (final name in params.skip(1).cast<String>())
          for (final column in tables[name] ?? const <String>[])
            {'s': 'world', 't': name, 'c': column},
      ];
    }
    final gate = this.gate;
    if (gate != null) await gate.future;
    if (issueRows <= 0) return const [];
    if (sql.contains('SELECT COUNT(*) AS total')) {
      return [
        {'total': issueRows},
      ];
    }
    return [
      {'Entry': 409, 'Item': 4828, 'Reference': 0, 'GroupId': 1},
    ];
  }
}
