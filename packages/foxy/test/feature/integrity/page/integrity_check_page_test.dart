import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/page/integrity_check_dialog.dart';
import 'package:foxy/feature/integrity/page/integrity_check_page.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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

  Finder keywordInput() => find.descendant(
    of: find.byType(FoxyStringInput),
    matching: find.byType(ShadInput),
  );

  Finder headerText(String text) => find.descendant(
    of: find.byType(FoxyPageHeader),
    matching: find.text(text),
  );

  Future<void> rightClick(WidgetTester tester, Finder target) async {
    final center = tester.getCenter(target);
    final gesture = await tester.startGesture(
      center,
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets(
    'shows loading without flashing empty state, then unscanned empty state when no report exists',
    (tester) async {
      final gate = Completer<void>();
      final store = InMemoryIntegrityIssueStore()..reportGate = gate.future;
      register(_useCase(_FakeQuery(const {}), store: store));
      await tester.pumpWidget(wrapApp());

      expect(find.widgetWithText(ShadButton, '开始体检'), findsOneWidget);
      expect(find.byType(FoxyDataTable<IntegrityIssue>), findsOneWidget);
      expect(find.byType(FoxyLoadingIndicator), findsOneWidget);
      expect(find.text('尚未执行数据体检，点击「开始体检」开始扫描'), findsNothing);
      expect(find.text('暂无数据'), findsNothing);
      expect(find.text('最近扫描'), findsNothing);

      gate.complete();
      await tester.pumpAndSettle();

      expect(find.byType(FoxyLoadingIndicator), findsNothing);
      expect(find.text('尚未执行数据体检，点击「开始体检」开始扫描'), findsOneWidget);
      expect(find.text('最近扫描'), findsNothing);
      expect(
        tester.widget<FoxyPageHeader>(find.byType(FoxyPageHeader)).bottom,
        isNull,
      );
    },
  );

  testWidgets(
    'shows scanning progress in a dialog without switching page content, then clean summary and empty state after a clean scan',
    (tester) async {
      final query = _FakeQuery(_lootTable)..gate = Completer<void>();
      register(_useCase(query));
      await tester.pumpWidget(wrapApp());
      await tester.pumpAndSettle();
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
      expect(find.text('尚未执行数据体检，点击「开始体检」开始扫描'), findsOneWidget);

      // Back/Esc is blocked while a scan is in flight.
      await nav.maybePop();
      await tester.pump();
      expect(find.text('正在体检'), findsOneWidget);

      query.gate!.complete();
      await tester.pumpAndSettle();
      expect(find.text('体检完成'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(IntegrityCheckDialog),
          matching: find.textContaining('未发现数据问题'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(find.text('开始体检').hitTestable(), findsOneWidget);
      expect(headerText('最近扫描'), findsOneWidget);
      expect(headerText('0 个问题'), findsOneWidget);
      expect(headerText('已扫描 1 张表 · 1 条规则'), findsOneWidget);
      expect(find.text('最近体检未发现数据问题'), findsOneWidget);
    },
  );

  testWidgets(
    'renders issues with scan summary, distinguishes no-match filter empty state, and resets cleanly',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final query = _FakeQuery(_lootTable)..issueRows = 1;
      register(_useCase(query));
      await tester.pumpWidget(wrapApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('开始体检'));
      await tester.pumpAndSettle();
      expect(find.text('体检完成'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      final issue = find.text('掉落物品缺失');
      expect(issue, findsOneWidget);
      expect(headerText('最近扫描'), findsOneWidget);
      expect(headerText('1 个错误'), findsOneWidget);
      expect(headerText('0 个警告'), findsOneWidget);
      expect(headerText('已扫描 1 张表 · 1 条规则'), findsOneWidget);
      expect(
        tester.getTopLeft(find.byType(FoxyTableSection)).dy,
        tester.getBottomLeft(find.byType(FoxyPageHeader)).dy +
            FoxyTheme.spacingLg,
      );

      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      await tester.enterText(keywordInput(), '不存在的关键字');
      // Typing in the dialog does not re-query until search is pressed.
      await tester.pumpAndSettle();
      expect(issue, findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(issue, findsNothing);
      expect(find.text('当前筛选条件下无匹配问题'), findsOneWidget);
      expect(headerText('1 个错误'), findsOneWidget);

      await tester.tap(find.text('关键词 不存在的关键字'));
      await tester.pumpAndSettle();
      expect(issue, findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      await tester.enterText(keywordInput(), 'creature_loot_template');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(issue, findsOneWidget);
    },
  );

  testWidgets('keeps results and filters across visits until a new scan', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    const keyword = 'creature_loot_template';
    void expectFilteredIssue() {
      expect(find.text('关键词 $keyword'), findsOneWidget);
      expect(
        GetIt.instance.get<IntegrityCheckViewModel>().query.value,
        keyword,
      );
      expect(find.text('掉落物品缺失'), findsOneWidget);
    }

    await tester.tap(find.widgetWithText(ShadButton, '筛选'));
    await tester.pumpAndSettle();
    await tester.enterText(keywordInput(), keyword);
    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox.shrink());
    query.issueRows = 0;
    await tester.pumpWidget(wrapApp());
    await tester.pumpAndSettle();
    expectFilteredIssue();

    // Starting and cancelling a re-scan keeps existing results and filters.
    query.gate = Completer<void>();
    await tester.tap(find.text('开始体检'));
    await tester.pump();
    await tester.pump();
    expect(find.text('正在体检'), findsOneWidget);
    await tester.tap(find.text('取消体检'));
    await tester.pump();
    query.gate!.complete();
    await tester.pumpAndSettle();
    expect(find.text('体检已取消'), findsOneWidget);
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expectFilteredIssue();

    // Completing a new scan replaces results and resets filters.
    query.gate = null;
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expect(find.text('关键词 $keyword'), findsNothing);
    expect(find.text('最近体检未发现数据问题'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(wrapApp());
    await tester.pumpAndSettle();
    expect(find.text('关键词 $keyword'), findsNothing);
    expect(find.text('最近体检未发现数据问题'), findsOneWidget);
  });

  testWidgets('cancel shows cancelled dialog and restores the idle state', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..gate = Completer<void>();
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.pumpAndSettle();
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

    expect(find.text('尚未执行数据体检，点击「开始体检」开始扫描'), findsOneWidget);
    expect(find.text('开始体检').hitTestable(), findsOneWidget);
  });

  testWidgets('scan failure requires closing only one error dialog', (
    tester,
  ) async {
    final query = _FakeQuery(
      _lootTable,
    )..error = const DatabaseNotConnectedException('database is not connected');
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        FoxyTexts.chinese.resolve(FoxyExceptions.describe(query.error!)),
      ),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
    expect(find.text('尚未执行数据体检，点击「开始体检」开始扫描'), findsOneWidget);
  });

  testWidgets('first page failure shows an error and allows another scan', (
    tester,
  ) async {
    const error = DatabaseNotConnectedException('database is not connected');
    final store = InMemoryIntegrityIssueStore()..queryError = error;
    register(_useCase(_FakeQuery(_lootTable)..issueRows = 1, store: store));
    await tester.pumpWidget(wrapApp());

    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    expect(
      find.text(FoxyTexts.chinese.resolve(FoxyExceptions.describe(error))),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    store.queryError = null;
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    expect(find.text('体检完成'), findsOneWidget);
    expect(find.text('掉落物品缺失'), findsOneWidget);
  });

  testWidgets('context menu fix action pushes the resolved detail route', (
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

    await rightClick(tester, find.text('掉落物品缺失'));
    expect(find.text('前往修复'), findsOneWidget);
    expect(find.text('查看详情'), findsOneWidget);
    expect(find.text('向博学者询问'), findsOneWidget);
    await tester.tap(find.text('前往修复'));
    await tester.pumpAndSettle();

    final lastNode = facade.path.value.last;
    expect(
      lastNode.labelFor(FoxyTexts.chinese),
      RouterMenu.creatureLootTemplate.detailTitle(FoxyTexts.chinese),
    );
    expect(facade.activeMenu, RouterMenu.integrityCheck);
  });

  testWidgets(
    'locatable issue context menu opens detail dialog with outline close, copyable full reason, and parentMenu navigation',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      String? copiedText;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'Clipboard.setData') {
              copiedText = (call.arguments as Map?)?['text'] as String?;
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null),
      );

      final facade = RouterFacade()..navigateToMenu(RouterMenu.integrityCheck);
      final store = InMemoryIntegrityIssueStore();
      const longReason =
          '掉落记录 Entry=409 Item=4828 引用的物品 4828 在 item_template 中不存在，'
          '请核查掉落表配置或补建缺失的物品记录以避免掉落异常。';
      await store.insertBatch(
        scanId: 'scan-locatable',
        issues: const [
          IntegrityIssue(
            rule: IntegrityRuleId.lootItemMissing,
            table: 'creature_loot_template',
            tableLabel: '生物击杀掉落',
            recordKey: 'Entry=409 · Item=4828',
            reason: longReason,
            keyValues: {
              'Entry': 409,
              'Item': 4828,
              'Reference': 0,
              'GroupId': 1,
            },
          ),
          IntegrityIssue(
            rule: IntegrityRuleId.itemNotSyncedDbc,
            table: 'item_template',
            tableLabel: '物品模板',
            recordKey: '19019',
            reason: '物品 19019 尚未同步至 Item.dbc',
            keyValues: {'entry': 19019},
          ),
        ],
      );
      await store.storeReport(
        const IntegrityReport(
          scanId: 'scan-locatable',
          ruleResults: [
            IntegrityRuleResult(
              rule: IntegrityRuleId.lootItemMissing,
              totalCount: 1,
            ),
            IntegrityRuleResult(
              rule: IntegrityRuleId.itemNotSyncedDbc,
              totalCount: 1,
            ),
          ],
          skippedDbcTables: [
            IntegritySkippedDbc(
              table: 'foxy.dbc_spell',
              label: '法术',
              fileName: 'Spell.dbc',
            ),
          ],
          scannedTableCount: 3,
          scannedRuleCount: 2,
        ),
      );

      register(_useCase(_FakeQuery(_lootTable), store: store), facade: facade);
      GetIt.instance.get<FeatureStateViewModel>().replaceFeatures([
        FeatureEntity(menu: RouterMenu.itemTemplate, isPinned: true),
        FeatureEntity(menu: RouterMenu.creatureLootTemplate),
      ]);

      final language = ValueNotifier(FoxyTexts.chinese);
      addTearDown(language.dispose);
      await tester.pumpWidget(
        ValueListenableBuilder(
          valueListenable: language,
          builder: (_, texts, child) =>
              FoxyTextScope(texts: texts, child: child!),
          child: wrapApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(headerText('已扫描 3 张表 · 2 条规则 · 跳过 1 张未导入 DBC 表'), findsOneWidget);

      await rightClick(tester, find.text('掉落物品缺失'));
      expect(find.text('前往修复'), findsOneWidget);
      expect(find.text('查看详情'), findsOneWidget);
      await tester.tap(find.text('查看详情'));
      await tester.pumpAndSettle();

      expect(find.text('体检问题详情'), findsOneWidget);
      expect(find.textContaining('该记录暂无独立详情编辑页'), findsNothing);
      expect(
        find.descendant(
          of: find.byType(FoxyDialog),
          matching: find.text(longReason),
        ),
        findsOneWidget,
      );
      language.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(find.text('Errors (1)'), findsOneWidget);
      expect(find.text('Warnings (1)'), findsOneWidget);
      expect(
        find.textContaining('Skipped 1 DBC table pending import'),
        findsOneWidget,
      );
      expect(find.text('Item missing from Item.dbc'), findsOneWidget);
      expect(find.text('Open Creature loot'), findsOneWidget);
      expect(find.text('Integrity issue details'), findsOneWidget);
      expect(
        find.text('Creature loot (creature_loot_template)'),
        findsOneWidget,
      );
      expect(find.text(longReason), findsWidgets);
      language.value = FoxyTexts.chinese;
      await tester.pumpAndSettle();
      final closeButton = tester.widget<ShadButton>(
        find.widgetWithText(ShadButton, '关闭'),
      );
      expect(closeButton.variant, ShadButtonVariant.outline);
      expect(find.widgetWithText(ShadButton, '前往修复'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('复制异常原因'));
      await tester.pump();
      expect(copiedText, longReason);

      // Opening an unpinned module list from the detail dialog sets
      // parentMenu to RouterMenu.more so sidebar highlight stays accurate.
      await tester.tap(find.text('打开生物击杀掉落'));
      await tester.pumpAndSettle();
      expect(facade.path.value.map((node) => node.menu).toList(), [
        RouterMenu.dashboard,
        RouterMenu.more,
        RouterMenu.creatureLootTemplate,
      ]);
      expect(facade.activeMenu, RouterMenu.more);

      // Opening a pinned module list uses no parentMenu.
      facade.navigateToMenu(RouterMenu.integrityCheck);
      await rightClick(tester, find.text('物品未同步 Item.dbc'));
      await tester.tap(find.text('查看详情'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('打开物品模板'));
      await tester.pumpAndSettle();
      expect(facade.path.value.map((node) => node.menu).toList(), [
        RouterMenu.dashboard,
        RouterMenu.itemTemplate,
      ]);
      expect(facade.activeMenu, RouterMenu.itemTemplate);

      // Existing detail locate entry inside the detail dialog still works.
      facade.navigateToMenu(RouterMenu.integrityCheck);
      await rightClick(tester, find.text('掉落物品缺失'));
      await tester.tap(find.text('查看详情'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '前往修复'));
      await tester.pumpAndSettle();
      expect(
        facade.path.value.last.labelFor(FoxyTexts.chinese),
        RouterMenu.creatureLootTemplate.detailTitle(FoxyTexts.chinese),
      );
      expect(facade.activeMenu, RouterMenu.integrityCheck);
    },
  );

  testWidgets('context menu ask-agent navigates to agent with issue context', (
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

    await rightClick(tester, find.text('掉落物品缺失'));
    await tester.tap(find.text('向博学者询问'));
    await tester.pumpAndSettle();

    final lastNode = facade.path.value.last;
    expect(lastNode.menu, RouterMenu.agent);
    final route = lastNode.route as AgentRoute;
    final context = route.args?.initialRecordContext;
    expect(context, isNotNull);
    expect(context!.table, 'creature_loot_template');
    expect(context.recordName, '掉落物品缺失');
    expect(context.displayLabelFor(FoxyTexts.chinese), contains('掉落物品缺失'));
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

      await rightClick(tester, find.text('世界库→DBC 引用缺失'));
      expect(find.text('前往修复'), findsNothing);
      expect(find.text('查看详情'), findsOneWidget);

      await tester.tap(find.text('查看详情'));
      await tester.pumpAndSettle();

      expect(find.text('体检问题详情'), findsOneWidget);
      expect(find.text('自定义未映射表（custom_unmapped_table）'), findsOneWidget);
      expect(find.text('id = 9001'), findsOneWidget);
      expect(find.textContaining('该记录暂无独立详情编辑页'), findsOneWidget);
      expect(find.widgetWithText(ShadButton, '前往修复'), findsNothing);
      final closeButton = tester.widget<ShadButton>(
        find.widgetWithText(ShadButton, '关闭'),
      );
      expect(closeButton.variant, ShadButtonVariant.outline);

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
    'loads persisted report with errors first, paginates via database, and resets to page 1 on search',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final store = InMemoryIntegrityIssueStore();
      await store.insertBatch(
        scanId: 'scan-persisted',
        issues: [
          // Insert warnings before errors to confirm errors sort first.
          for (var i = 1; i <= 2; i++)
            IntegrityIssue(
              rule: IntegrityRuleId.creatureConfigBroken,
              table: 'creature_template',
              tableLabel: '生物模板',
              recordKey: 'Entry=$i',
              reason: '警告原因 #$i',
              keyValues: {'entry': i},
            ),
          for (var i = 1; i <= 3; i++)
            IntegrityIssue(
              rule: IntegrityRuleId.lootItemMissing,
              table: 'creature_loot_template',
              tableLabel: '击杀掉落',
              recordKey: 'Entry=$i',
              reason: '错误原因 #$i',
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

      Iterable<String?> reasons() => tester
          .widgetList<Text>(find.textContaining('原因 #'))
          .map((text) => text.data);

      expect(find.text('共 5 条'), findsOneWidget);
      expect(reasons(), ['错误原因 #1', '错误原因 #2']);

      await tester.tap(find.bySemanticsLabel('下一页'));
      await tester.pumpAndSettle();

      expect(reasons(), ['错误原因 #3', '警告原因 #1']);

      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      await tester.enterText(keywordInput(), '警告原因');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();

      expect(vm.currentPage.value, 1);
      expect(find.text('共 2 条'), findsOneWidget);
      expect(headerText('3 个错误'), findsOneWidget);
      expect(headerText('2 个警告'), findsOneWidget);
      expect(reasons(), ['警告原因 #1', '警告原因 #2']);
      expect(store.queryCalls.last.query, '警告原因');
      expect(store.queryCalls.last.page, 1);

      await tester.tap(find.text('关键词 警告原因'));
      await tester.pumpAndSettle();

      expect(vm.currentPage.value, 1);
      expect(find.text('共 5 条'), findsOneWidget);
      expect(store.queryCalls.last.query, isEmpty);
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
    graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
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
    if (sql.contains('FROM information_schema.statistics')) {
      return const [];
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
