import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/page/ask_agent_action_button.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/page/combined_export_dialog.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/extract_game_icons_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/data_sync_state_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/condition_repository.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/feature/integrity/page/where_used_action_button.dart';
import 'package:foxy/feature/integrity/page/where_used_sheet.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy/feature/shell/page/dashboard/component/shortcut_guide.dart';
import 'package:foxy/feature/shell/page/scaffold/quick_jump_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/scaffold_page.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../data_sync/support/fake_dbc_export_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late RootStackRouter router;
  late DbcImportWorkflowViewModel importVm;
  late DbcExportWorkflowViewModel exportVm;
  late MpqExportWorkflowViewModel mpqVm;
  late CombinedExportWorkflowViewModel combinedVm;
  late IconExtractWorkflowViewModel iconVm;

  setUp(() async {
    await GetIt.instance.reset();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('window_manager'),
          (_) async => false,
        );
    final config = _MemoryConfigUtil();
    final sync = DbcSyncUtil();
    final repository = FakeDbcExportRepository(defaultCount: 0);
    importVm = DbcImportWorkflowViewModel(
      useCase: ImportDbcUseCase(configUtil: config, dbcSyncUtil: sync),
      configUtil: config,
    );
    exportVm = DbcExportWorkflowViewModel(
      useCase: ExportDbcUseCase(repository: repository, dbcSyncUtil: sync),
      configUtil: config,
    );
    mpqVm = MpqExportWorkflowViewModel(
      useCase: MpqExportUseCase(repository: repository, dbcSyncUtil: sync),
      configUtil: config,
    );
    combinedVm = CombinedExportWorkflowViewModel(
      useCase: _CombinedExportUseCase(),
      configUtil: config,
    );
    iconVm = IconExtractWorkflowViewModel(
      useCase: ExtractGameIconsUseCase(
        configUtil: config,
        outputDir: Directory.systemTemp.path,
      ),
      configUtil: config,
    );
    GetIt.instance.registerSingleton(importVm);
    GetIt.instance.registerSingleton(exportVm);
    GetIt.instance.registerSingleton(mpqVm);
    GetIt.instance.registerSingleton(combinedVm);
    GetIt.instance.registerSingleton(iconVm);
    GetIt.instance.registerSingleton(DataSyncStateViewModel());
    GetIt.instance.registerSingleton(
      FeatureStateViewModel(repository: FeatureRepository()),
    );
    GetIt.instance.registerSingleton<SetupStatusViewModel>(
      _CompleteSetupViewModel(configUtil: config),
    );
    GetIt.instance.registerSingleton(RouterFacade());
    GetIt.instance.registerSingleton(
      CheckDbcReminderUseCase(configUtil: config, checkTables: () async => []),
    );
    router = RootStackRouter.build(
      navigatorKey: FoxyRouter.router.navigatorKey,
      routes: [
        NamedRouteDef(
          name: 'ScaffoldRoute',
          path: '/',
          builder: (_, _) => const ScaffoldPage(),
          children: [
            NamedRouteDef(
              name: 'FirstRoute',
              path: '',
              builder: (_, _) => const Center(child: Text('页面一')),
            ),
            NamedRouteDef(
              name: 'SecondRoute',
              path: 'second',
              builder: (_, _) =>
                  const Center(child: ShadInput(placeholder: Text('页面二搜索'))),
            ),
          ],
        ),
      ],
    );
  });

  tearDown(() async {
    router.dispose();
    importVm.dispose();
    exportVm.dispose();
    mpqVm.dispose();
    combinedVm.dispose();
    iconVm.dispose();
    await GetIt.instance.reset();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), null);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(ShadApp.router(routerConfig: router.config()));
    await tester.pumpAndSettle();
  }

  Future<void> pressExport(WidgetTester tester, {bool shift = true}) async {
    final modifier = Platform.isMacOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;
    await tester.sendKeyDownEvent(modifier);
    if (shift) await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    if (shift) await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyUpEvent(modifier);
  }

  testWidgets('shortcut guide and record buttons translate the same commands', (
    tester,
  ) async {
    final graph = ReferenceGraph.fromSemantics(const {
      'npc_vendor': {
        'item': ColumnSemantics.reference(
          label: FoxyMessage.literal('物品'),
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      },
    }, matchModeOverrides: const {});
    final language = ValueNotifier(FoxyTexts.chinese);
    addTearDown(language.dispose);
    await tester.pumpWidget(
      ValueListenableBuilder(
        valueListenable: language,
        builder: (_, texts, child) =>
            FoxyTextScope(texts: texts, child: child!),
        child: ShadApp(
          home: Scaffold(
            body: Column(
              children: [
                const ShortcutGuide(),
                const AskAgentActionButton(
                  recordContext: AgentRecordContext(
                    table: 'item_template',
                    tableLabel: FoxyMessage.literal('物品模板'),
                    recordKey: '#42',
                  ),
                ),
                WhereUsedActionButton(
                  table: 'item_template',
                  id: 42,
                  graph: graph,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    for (final t in [FoxyTexts.english, FoxyTexts.chinese]) {
      language.value = t;
      await tester.pumpAndSettle();
      for (final shortcut in FoxyShortcut.values.where((s) => s.showInGuide)) {
        expect(find.text(t.resolve(shortcut.label)), findsOneWidget);
      }
      final tooltips = tester
          .widgetList<FoxyIconButton>(find.byType(FoxyIconButton))
          .map((b) => b.tooltip);
      expect(
        tooltips,
        containsAll([
          t.resolve(FoxyShortcut.askAgent.label),
          t.resolve(FoxyShortcut.whereUsed.label),
        ]),
      );
    }
  });

  testWidgets('open breadcrumbs follow editions and preserve nested routes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1680, 960);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final language = ValueNotifier(FoxyTexts.chinese);
    addTearDown(language.dispose);
    await tester.pumpWidget(
      ValueListenableBuilder(
        valueListenable: language,
        builder: (_, texts, child) =>
            FoxyTextScope(texts: texts, child: child!),
        child: ShadApp.router(routerConfig: router.config()),
      ),
    );
    await tester.pumpAndSettle();
    final facade = GetIt.instance.get<RouterFacade>();
    facade.navigateToMenu(RouterMenu.itemTemplate, parentMenu: RouterMenu.more);
    final item = ItemTemplateDetailRoute(itemTemplateKey: 123);
    facade.navigateToDetail(route: item, parentMenu: RouterMenu.itemTemplate);
    facade.pushDetail(
      route: SpellDetailRoute(spellKey: 42),
      menu: RouterMenu.spell,
    );
    await tester.pumpAndSettle();
    final path = facade.path.value;
    List<String> crumbs() => tester
        .widgetList<Text>(
          find.descendant(
            of: find.byType(ShadBreadcrumb),
            matching: find.byType(Text),
          ),
        )
        .map((e) => e.data!)
        .toList();
    final original = crumbs();
    expect(original.last, RouterMenu.spell.detailTitle(FoxyTexts.chinese));
    language.value = FoxyTexts.english;
    await tester.pumpAndSettle();
    expect(crumbs(), [
      'Dashboard',
      'More',
      'Item template list',
      'Item template details',
      'Spell details',
    ]);
    expect(facade.path.value, same(path));
    expect(facade.activeMenu, RouterMenu.more);
    await tester.tap(find.text('Item template details'));
    // The window title bar also recognizes double taps to maximize.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();
    expect(facade.path.value.last.route, same(item));
    language.value = FoxyTexts.chinese;
    await tester.pumpAndSettle();
    expect(crumbs(), original.take(4));
  });

  testWidgets(
    'Startup honors saved skip choices without showing setup or checking DBC',
    (tester) async {
      final config = _MemoryConfigUtil({
        'server_setup_skipped': true,
        'client_setup_skipped': true,
      });
      await GetIt.instance.unregister<SetupStatusViewModel>();
      GetIt.instance.registerSingleton(
        SetupStatusViewModel(configUtil: config),
      );
      await GetIt.instance.unregister<CheckDbcReminderUseCase>();
      var tableChecks = 0;
      GetIt.instance.registerSingleton(
        CheckDbcReminderUseCase(
          configUtil: config,
          checkTables: () async {
            tableChecks++;
            return [];
          },
        ),
      );

      await pumpApp(tester);

      expect(find.text('页面一'), findsOneWidget);
      expect(find.byType(ShadDialog), findsNothing);
      expect(tableChecks, 0);
    },
  );

  testWidgets('Exit checks active transfers before unsaved changes', (
    tester,
  ) async {
    await pumpApp(tester);
    final routerFacade = GetIt.instance.get<RouterFacade>();
    addTearDown(routerFacade.registerDirtyCheck(() => true));
    expect(routerFacade.hasUnsavedChanges, isTrue);

    Future<void> requestExit() async {
      final modifier = Platform.isMacOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyQ);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();
    }

    mpqVm.status.value = WorkflowStatus.cancelling;
    await requestExit();
    expect(find.text('有正在进行的同步任务，请等待完成或取消后再退出。'), findsOneWidget);
    expect(find.text('未保存的更改'), findsNothing);
    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();

    mpqVm.status.value = WorkflowStatus.succeeded;
    iconVm.status.value = WorkflowStatus.running;
    await requestExit();
    expect(find.text('未保存的更改'), findsOneWidget);
    await tester.tap(find.widgetWithText(ShadButton, '留下'));
    await tester.pumpAndSettle();
    expect(find.text('页面一'), findsOneWidget);
  });

  testWidgets(
    'The export shortcut works on any page even when a text field has focus',
    (tester) async {
      await pumpApp(tester);
      expect(find.text('页面一'), findsOneWidget);

      await pressExport(tester);
      await tester.pumpAndSettle();
      expect(find.byType(CombinedExportDialog), findsOneWidget);
      expect(
        tester.widget<ShadDialog>(find.byType(ShadDialog)).title,
        isA<Text>(),
      );
      expect(
        tester.widget<ShadButton>(find.widgetWithText(ShadButton, '导出')).child,
        isA<Text>(),
      );

      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      final innerRouter = router.innerRouterOf<StackRouter>('ScaffoldRoute')!;
      innerRouter.push(const NamedRoute('SecondRoute'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(ShadInput), 'spell');

      await pressExport(tester);
      await tester.pumpAndSettle();
      expect(find.byType(CombinedExportDialog), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(find.text('spell'), findsOneWidget);
    },
  );

  testWidgets('Repeated shortcut presses do not stack export dialogs', (
    tester,
  ) async {
    await pumpApp(tester);
    await pressExport(tester);
    await pressExport(tester);
    await tester.pumpAndSettle();
    await pressExport(tester);
    await tester.pumpAndSettle();
    expect(find.byType(CombinedExportDialog), findsOneWidget);

    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(find.byType(CombinedExportDialog), findsNothing);
    await pressExport(tester);
    await tester.pumpAndSettle();
    expect(find.byType(CombinedExportDialog), findsOneWidget);
  });

  testWidgets(
    'The export shortcut is disabled while DBC or MPQ work is running and resumes afterward',
    (tester) async {
      await pumpApp(tester);
      final statuses = [
        importVm.status,
        exportVm.status,
        mpqVm.status,
        combinedVm.status,
      ];
      for (final status in statuses) {
        for (final busy in [
          WorkflowStatus.preparing,
          WorkflowStatus.running,
          WorkflowStatus.cancelling,
        ]) {
          status.value = busy;
          await pressExport(tester);
          await tester.pumpAndSettle();
          expect(find.byType(CombinedExportDialog), findsNothing);
        }
        status.value = WorkflowStatus.succeeded;
      }
      iconVm.status.value = WorkflowStatus.running;
      await pressExport(tester);
      await tester.pumpAndSettle();
      expect(find.byType(CombinedExportDialog), findsOneWidget);
    },
  );

  testWidgets('The export shortcut requires Shift', (tester) async {
    await pumpApp(tester);
    await pressExport(tester, shift: false);
    await tester.pumpAndSettle();
    expect(find.byType(CombinedExportDialog), findsNothing);
  });

  testWidgets('Ctrl/Cmd+K quick jump filters modules and navigates directly', (
    tester,
  ) async {
    final featureState = GetIt.instance.get<FeatureStateViewModel>();
    featureState.replaceFeatures([
      FeatureEntity(menu: RouterMenu.talent),
      FeatureEntity(menu: RouterMenu.creatureTemplate, isPinned: true),
    ]);

    await pumpApp(tester);

    final modifier = Platform.isMacOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();

    expect(find.byType(QuickJumpDialog), findsOneWidget);

    // Pressing Ctrl/Cmd+K again while open does not stack another dialog.
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();
    expect(find.byType(QuickJumpDialog), findsOneWidget);

    final search = find.descendant(
      of: find.byType(QuickJumpDialog),
      matching: find.byType(ShadInput),
    );
    await tester.enterText(search, '游戏对象');
    await tester.pumpAndSettle();
    expect(find.text('游戏对象模板'), findsOneWidget);

    await tester.enterText(search, 'talent');
    await tester.pumpAndSettle();

    expect(find.text('天赋'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(find.byType(QuickJumpDialog), findsNothing);
    final routerFacade = GetIt.instance.get<RouterFacade>();
    expect(routerFacade.path.value.last.menu, RouterMenu.talent);
    expect(routerFacade.activeMenu, RouterMenu.more);
  });

  testWidgets('Sidebar highlights the active menu as navigation changes', (
    tester,
  ) async {
    await pumpApp(tester);

    Color? iconColor(RouterMenu menu) =>
        tester.widget<Icon>(find.byIcon(menu.icon)).color;

    final activeColor = iconColor(RouterMenu.dashboard);
    final inactiveColor = iconColor(RouterMenu.more);
    expect(activeColor, isNot(inactiveColor));

    await tester.tap(find.byIcon(RouterMenu.more.icon));
    await tester.pumpAndSettle();

    expect(GetIt.instance.get<RouterFacade>().activeMenu, RouterMenu.more);
    expect(iconColor(RouterMenu.more), activeColor);
    expect(iconColor(RouterMenu.dashboard), inactiveColor);
  });

  testWidgets('Collapsed sidebar highlights are square and match the tile', (
    tester,
  ) async {
    await pumpApp(tester);
    final indicator = find.byKey(const ValueKey('foxy-sidebar-indicator'));

    Rect tileBackground(IconData icon) {
      final container = find
          .ancestor(of: find.byIcon(icon), matching: find.byType(Container))
          .first;
      return tester.getRect(container);
    }

    final active = tileBackground(RouterMenu.dashboard.icon);
    expect(active.width, FoxyTheme.buttonSizeLg);
    expect(active.height, FoxyTheme.buttonSizeLg);
    expect(tester.getRect(indicator), active);

    final toggle = tileBackground(HugeIcons.strokeRoundedPanelLeftClose);
    expect(toggle.width, FoxyTheme.buttonSizeLg);
    expect(toggle.height, FoxyTheme.buttonSizeLg);
    expect(toggle.center.dx, active.center.dx);

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(find.byIcon(RouterMenu.more.icon)));
    await tester.pumpAndSettle();
    final hovered = tileBackground(RouterMenu.more.icon);
    expect(hovered.width, FoxyTheme.buttonSizeLg);
    expect(hovered.height, FoxyTheme.buttonSizeLg);
    expect(hovered.center.dx, active.center.dx);

    await mouse.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(HugeIcons.strokeRoundedPanelLeftClose));
    await tester.pumpAndSettle();
    final expanded = tileBackground(RouterMenu.dashboard.icon);
    expect(expanded.height, FoxyTheme.buttonSizeLg);
    expect(expanded.width, greaterThan(expanded.height));
    expect(tester.getRect(indicator), expanded);
  });

  testWidgets('Pinning a feature adds its title to the sidebar and tooltip', (
    tester,
  ) async {
    final featureState = GetIt.instance.get<FeatureStateViewModel>();
    await pumpApp(tester);

    expect(find.byIcon(RouterMenu.talent.icon), findsNothing);

    featureState.replaceFeatures([
      FeatureEntity(menu: RouterMenu.talent, isPinned: true),
    ]);
    await tester.pumpAndSettle();

    final talent = find.byIcon(RouterMenu.talent.icon);
    final title = find.text('天赋');
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(talent));
    await tester.pumpAndSettle();
    expect(title, findsOneWidget);

    await mouse.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    expect(title, findsNothing);

    await tester.tap(find.byIcon(HugeIcons.strokeRoundedPanelLeftClose));
    await tester.pumpAndSettle();
    expect(title, findsOneWidget);

    featureState.replaceFeatures(const []);
    await tester.pumpAndSettle();

    expect(talent, findsNothing);
  });

  for (final shortcut in [false, true]) {
    testWidgets(
      '${shortcut ? 'Ctrl/Cmd+B' : 'The sidebar button'} toggles the sidebar labels',
      (tester) async {
        await pumpApp(tester);
        final label = find.text(
          RouterMenu.setting.listTitle(FoxyTexts.chinese),
        );
        expect(label, findsNothing);

        for (final expand in [true, false]) {
          if (shortcut) {
            final modifier = Platform.isMacOS
                ? LogicalKeyboardKey.metaLeft
                : LogicalKeyboardKey.controlLeft;
            await tester.sendKeyDownEvent(modifier);
            await tester.sendKeyEvent(LogicalKeyboardKey.keyB);
            await tester.sendKeyUpEvent(modifier);
          } else {
            await tester.tap(
              find.byIcon(
                expand
                    ? HugeIcons.strokeRoundedPanelLeftClose
                    : HugeIcons.strokeRoundedPanelLeftOpen,
              ),
            );
          }
          await tester.pumpAndSettle();
          expect(label, expand ? findsOneWidget : findsNothing);
        }
      },
    );
  }

  testWidgets(
    'Quick jump arrow navigation scrolls cleanly without stationary mouse hijacking selection',
    (tester) async {
      await pumpApp(tester);

      final modifier = Platform.isMacOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();

      // Park the mouse over an early item in the list and leave it stationary.
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      final thirdItem = find.text(
        FoxyTexts.chinese.resolve(RouterMenu.values[2].title),
      );
      await gesture.addPointer(location: Offset.zero);
      await gesture.moveTo(tester.getCenter(thirdItem));
      await tester.pumpAndSettle();

      // Move down 10 times from index 2 -> index 12 (well past the first page).
      for (var i = 0; i < 10; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
      }
      await tester.pumpAndSettle();

      final listRect = tester.getRect(
        find.descendant(
          of: find.byType(QuickJumpDialog),
          matching: find.byType(ListView),
        ),
      );
      final expectedMenu = RouterMenu.values[12];
      final expectedRect = tester.getRect(
        find.text(FoxyTexts.chinese.resolve(expectedMenu.title)),
      );
      expect(expectedRect.top, greaterThanOrEqualTo(listRect.top));
      expect(expectedRect.bottom, lessThanOrEqualTo(listRect.bottom));

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      final routerFacade = GetIt.instance.get<RouterFacade>();
      expect(routerFacade.path.value.last.menu, expectedMenu);
    },
  );

  testWidgets(
    'Quick jump arrow up wraps to the last item and works with search text',
    (tester) async {
      await pumpApp(tester);

      final modifier = Platform.isMacOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();

      // Wrap from index 0 to the last item using ArrowUp.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();

      final listView = tester.widget<ListView>(
        find.descendant(
          of: find.byType(QuickJumpDialog),
          matching: find.byType(ListView),
        ),
      );
      final position = listView.controller!.position;
      expect(position.pixels, position.maxScrollExtent);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      final routerFacade = GetIt.instance.get<RouterFacade>();
      expect(routerFacade.path.value.last.menu, RouterMenu.values.last);

      // Re-open, type query matching multiple items, and navigate with arrows.
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byType(QuickJumpDialog),
          matching: find.byType(ShadInput),
        ),
        '任务',
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(routerFacade.path.value.last.menu, RouterMenu.questFactionReward);
    },
  );

  Future<void> pumpDetail(
    WidgetTester tester,
    AutoRoute route, {
    PageRouteInfo? push,
  }) async {
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance.registerSingleton(bus);
    GetIt.instance.registerSingleton(const RouteResolver());
    router.dispose();
    router = RootStackRouter.build(
      navigatorKey: FoxyRouter.router.navigatorKey,
      routes: [
        NamedRouteDef(
          name: 'ScaffoldRoute',
          path: '/',
          builder: (_, _) => const ScaffoldPage(),
          children: [
            if (push != null)
              NamedRouteDef(
                name: 'ListRoute',
                path: '',
                builder: (_, _) => const SizedBox.shrink(),
              ),
            route,
          ],
        ),
      ],
    );
    await pumpApp(tester);
    if (push != null) {
      router.innerRouterOf<StackRouter>(ScaffoldRoute.name)!.push(push);
      await tester.pumpAndSettle();
    }
  }

  AgentRecordContext headerContext(WidgetTester tester) => tester
      .widget<AskAgentActionButton>(find.byType(AskAgentActionButton))
      .recordContext;

  testWidgets(
    'Condition header follows all ten saved key fields even when the badge stays the same',
    (tester) async {
      GetIt.instance.registerSingleton<ConditionRepository>(
        _ConditionRepository(),
      );
      final model = ConditionDetailViewModel();
      GetIt.instance.registerSingleton(model);
      await pumpDetail(
        tester,
        AutoRoute(page: ConditionDetailRoute.page, path: ''),
      );
      expect(find.byType(AskAgentActionButton), findsNothing);
      expect(find.byType(WhereUsedActionButton), findsNothing);

      model.sourceTypeController.init(17);
      model.sourceEntryController.init(116);
      model.conditionTypeController.init(1);
      model.conditionValue1Controller.init(10);
      await model.persist();
      await tester.pumpAndSettle();
      final first = headerContext(tester);
      expect(first.recordKey, '#17:116');
      expect(first.keyValues, {
        'SourceTypeOrReferenceId': 17,
        'SourceGroup': 0,
        'SourceEntry': 116,
        'SourceId': 0,
        'ElseGroup': 0,
        'ConditionTypeOrReference': 1,
        'ConditionTarget': 0,
        'ConditionValue1': 10,
        'ConditionValue2': 0,
        'ConditionValue3': 0,
      });

      model.conditionValue1Controller.init(20);
      await tester.pumpAndSettle();
      expect(headerContext(tester), first);
      await model.persist();
      await tester.pumpAndSettle();
      expect(headerContext(tester).recordKey, first.recordKey);
      expect(headerContext(tester).keyValues, {
        ...first.keyValues,
        'ConditionValue1': 20,
      });
    },
  );

  testWidgets(
    'A saved key change takes precedence over the original route arguments',
    (tester) async {
      GetIt.instance.registerSingleton<ConditionRepository>(
        _ConditionRepository(),
      );
      final model = ConditionDetailViewModel();
      GetIt.instance.registerSingleton(model);
      final original = ConditionKey.fromEntity(_ConditionRepository.initial);
      await pumpDetail(
        tester,
        AutoRoute(page: ConditionDetailRoute.page),
        push: ConditionDetailRoute(conditionKey: original),
      );
      final first = headerContext(tester);
      expect(first.keyValues['SourceEntry'], 116);
      model.sourceEntryController.init(117);
      await model.persist();
      await tester.pumpAndSettle();
      expect(headerContext(tester).recordKey, '#17:117');
      expect(headerContext(tester).keyValues, {
        ...first.keyValues,
        'SourceEntry': 117,
      });
    },
  );

  testWidgets(
    'A newly saved SmartAI header keeps the signed GUID, source type, id and link',
    (tester) async {
      GetIt.instance.registerSingleton<SmartScriptRepository>(
        _SmartScriptRepository(),
      );
      final model = SmartScriptDetailViewModel();
      GetIt.instance.registerSingleton(model);
      await pumpDetail(
        tester,
        AutoRoute(page: SmartScriptDetailRoute.page, path: ''),
      );
      expect(find.byType(AskAgentActionButton), findsNothing);
      await model.persist();
      await tester.pumpAndSettle();
      final context = headerContext(tester);
      expect(context.recordKey, '#-10184:2');
      expect(context.keyValues, {
        'entryorguid': -10184,
        'source_type': 1,
        'id': 2,
        'link': 3,
      });
    },
  );

  testWidgets(
    'spell group references use the member group even without a stack rule',
    (tester) async {
      GetIt.instance.registerSingleton<ReferenceGraph>(
        ReferenceGraph.fromSemantics({
          'spell_group': {
            'spell_id': const ColumnSemantics.reference(
              label: FoxyMessage.literal('子法术组'),
              reference: ColumnReference(table: 'spell_group', column: 'id'),
            ),
          },
        }),
      );
      await pumpDetail(
        tester,
        NamedRouteDef(
          name: SpellGroupDetailRoute.name,
          path: '',
          builder: (_, _) => const FoxyDetailPageLayout(
            title: '法术组',
            persistedKey: 1002,
            recordKey: '#1002',
            child: FoxyTab(tabs: [Text('基本信息')], contents: [SizedBox()]),
          ),
        ),
      );
      final button = tester.widget<WhereUsedActionButton>(
        find.byType(WhereUsedActionButton),
      );
      expect(
        (button.table, button.column, button.id),
        ('spell_group', 'id', 1002),
      );
    },
  );

  testWidgets(
    'Detail action shortcuts open Where Used sheet and Ask Lorekeeper from a detail page',
    (tester) async {
      final graph = ReferenceGraph.fromSemantics(const {
        'npc_vendor': {
          'item': ColumnSemantics.reference(
            label: FoxyMessage.literal('物品'),
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        },
      }, matchModeOverrides: const {});
      const resolver = RouteResolver();
      final queryUseCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        query: (_, _) async => const [],
      );
      GetIt.instance.registerSingleton<ReferenceGraph>(graph);
      GetIt.instance.registerSingleton<WhereUsedQueryUseCase>(queryUseCase);

      final recordContext = AgentRecordContext(
        table: 'item_template',
        tableLabel: RouterMenu.itemTemplate.title,
        recordKey: '#19,019',
        recordName: '雷霆之怒',
        keyValues: {'entry': 19019},
      );
      final routerFacade = GetIt.instance.get<RouterFacade>();
      await pumpDetail(
        tester,
        NamedRouteDef(
          name: ItemTemplateDetailRoute.name,
          path: '',
          builder: (_, _) => const FoxyDetailPageLayout(
            title: '物品详情',
            persistedKey: 19019,
            recordKey: '#19,019',
            recordName: '雷霆之怒',
            child: FoxyTab(
              tabs: [Text('基本信息')],
              contents: [Center(child: ShadInput(placeholder: Text('物品名称')))],
            ),
          ),
        ),
      );
      expect(
        tester
            .widget<WhereUsedActionButton>(find.byType(WhereUsedActionButton))
            .id,
        19019,
      );

      // Focus an input inside the detail form to verify shortcuts fire while editing.
      await tester.tap(find.byType(ShadInput));
      await tester.pumpAndSettle();

      final modifier = Platform.isMacOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;

      // Cmd/Ctrl+U opens WhereUsedSheet.
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyU);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();

      expect(find.byType(ShadSheet), findsOneWidget);
      expect(find.byType(WhereUsedSheet), findsOneWidget);

      // Pressing Cmd/Ctrl+U again while the sheet is open does not stack another sheet.
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyU);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();
      expect(find.byType(ShadSheet), findsOneWidget);

      // Pressing Cmd/Ctrl+L while the sheet is open is ignored until dismissed.
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();
      expect(routerFacade.activeMenu, isNot(RouterMenu.agent));

      // Dismiss sheet, then Cmd/Ctrl+L opens Lorekeeper with the record context.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(ShadSheet), findsNothing);

      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();

      expect(routerFacade.activeMenu, RouterMenu.agent);
      final args = routerFacade.path.value.last.route.args as AgentRouteArgs;
      expect(args.initialRecordContext, recordContext);
    },
  );

  testWidgets(
    'Sidebar tiles, toggle tile, and quick jump trigger support keyboard focus, activation, and reduced motion',
    (tester) async {
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final routerFacade = GetIt.instance.get<RouterFacade>();

      Widget buildApp({required bool disableAnimations}) {
        return MediaQuery(
          data: MediaQueryData(disableAnimations: disableAnimations),
          child: ShadApp.router(
            theme: FoxyTheme.light(),
            routerConfig: router.config(),
          ),
        );
      }

      // Reduced motion sets sidebar width/opacity animations to Duration.zero.
      await tester.pumpWidget(buildApp(disableAnimations: true));
      await tester.pumpAndSettle();

      final sidebarContainerReduced = tester.widget<AnimatedContainer>(
        find
            .ancestor(
              of: find.byKey(const ValueKey('foxy-sidebar-indicator')),
              matching: find.byType(AnimatedContainer),
            )
            .first,
      );
      expect(sidebarContainerReduced.duration, Duration.zero);
      for (final opacity in tester.widgetList<AnimatedOpacity>(
        find.byType(AnimatedOpacity),
      )) {
        expect(opacity.duration, Duration.zero);
      }

      // Keyboard focus and Enter on sidebar toggle expands sidebar immediately under reduced motion.
      final toggleSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.properties.button == true &&
            w.properties.label == '展开侧栏',
      );
      Focus.of(tester.element(toggleSemantics)).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      expect(
        find.descendant(
          of: toggleSemantics,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.foregroundDecoration != null,
          ),
        ),
        findsOneWidget,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.text('收起'), findsOneWidget);

      // Focus a sidebar menu tile and activate once with Space.
      final settingSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.properties.button == true &&
            w.properties.label ==
                FoxyTexts.chinese.resolve(RouterMenu.setting.title),
      );
      Focus.of(tester.element(settingSemantics)).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      expect(
        find.descendant(
          of: settingSemantics,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.foregroundDecoration != null,
          ),
        ),
        findsOneWidget,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(routerFacade.activeMenu, RouterMenu.setting);

      // Focus quick jump trigger and press Enter to open QuickJumpDialog once.
      final quickJumpSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.properties.button == true &&
            w.properties.label == '快速跳转',
      );
      Focus.of(tester.element(quickJumpSemantics)).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byType(QuickJumpDialog), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(QuickJumpDialog), findsNothing);

      // Normal motion restores FoxyTheme.motionNormal and FoxyTheme.motionFast.
      await tester.pumpWidget(buildApp(disableAnimations: false));
      await tester.pumpAndSettle();
      final sidebarContainerNormal = tester.widget<AnimatedContainer>(
        find
            .ancestor(
              of: find.byKey(const ValueKey('foxy-sidebar-indicator')),
              matching: find.byType(AnimatedContainer),
            )
            .first,
      );
      expect(sidebarContainerNormal.duration, FoxyTheme.motionNormal);
      for (final opacity in tester.widgetList<AnimatedOpacity>(
        find.byType(AnimatedOpacity),
      )) {
        expect(opacity.duration, FoxyTheme.motionFast);
      }
    },
  );

  testWidgets('The top bar shows the connected world database', (tester) async {
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    final session = DatabaseSessionViewModel();
    GetIt.instance.registerSingleton(session);

    await pumpApp(tester);
    expect(find.text('acore_world'), findsNothing);

    session.worldDatabase.value = 'acore_world';
    await tester.pumpAndSettle();

    expect(find.text('acore_world'), findsOneWidget);
    final badge = tester.widget<FoxyBadge>(find.byType(FoxyBadge));
    expect(badge.label, 'acore_world');
  });

  testWidgets('The database chip follows the dark theme', (tester) async {
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    final session = DatabaseSessionViewModel();
    GetIt.instance.registerSingleton(session);
    session.worldDatabase.value = 'acore_world';

    final darkTheme = FoxyTheme.dark(preset: FoxyThemePreset.foxy);
    final expected = FoxyTheme.colorsFor(FoxyThemePreset.foxy, Brightness.dark);

    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ShadApp.router(
        routerConfig: router.config(),
        theme: FoxyTheme.light(preset: FoxyThemePreset.foxy),
        darkTheme: darkTheme,
        themeMode: ThemeMode.dark,
        builder: (context, child) => ShadTheme(
          data: darkTheme,
          child: Theme(
            data: FoxyTheme.buildMaterialTheme(
              darkTheme,
              preset: FoxyThemePreset.foxy,
            ),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final badge = tester.widget<FoxyBadge>(find.byType(FoxyBadge));
    expect(badge.label, 'acore_world');
    expect(badge.color, expected.primary);
  });

  testWidgets(
    'Nested AutoRouter uses dark theme background before initial child mounts',
    (tester) async {
      final navRouter = RootStackRouter.build(
        defaultRouteType: RouteType.custom(
          duration: Duration.zero,
          reverseDuration: Duration.zero,
        ),
        routes: [
          NamedRouteDef(
            name: 'BootstrapRoute',
            path: '/bootstrap',
            initial: true,
            builder: (_, _) => const Center(child: Text('登录页')),
          ),
          NamedRouteDef(
            name: 'ScaffoldRoute',
            path: '/scaffold',
            builder: (_, _) => const ScaffoldPage(),
            children: [
              NamedRouteDef(
                name: 'FirstRoute',
                path: 'first',
                builder: (_, _) => const Center(child: Text('子页面内容')),
              ),
            ],
          ),
        ],
      );
      addTearDown(navRouter.dispose);

      tester.view.physicalSize = const Size(1400, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final darkShadTheme = FoxyTheme.dark(preset: FoxyThemePreset.foxy);
      final expectedDark = FoxyTheme.colorsFor(
        FoxyThemePreset.foxy,
        Brightness.dark,
      );

      await tester.pumpWidget(
        ShadApp.router(
          routerConfig: navRouter.config(
            placeholder: (context) =>
                ColoredBox(color: FoxyTheme.colorsOf(context).background),
          ),
          theme: FoxyTheme.light(preset: FoxyThemePreset.foxy),
          darkTheme: darkShadTheme,
          themeMode: ThemeMode.dark,
          backgroundColor: expectedDark.background,
          builder: (context, child) => ShadTheme(
            data: darkShadTheme,
            child: Theme(
              data: FoxyTheme.buildMaterialTheme(
                darkShadTheme,
                preset: FoxyThemePreset.foxy,
              ),
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('登录页'), findsOneWidget);

      await navRouter.replaceAll([
        const NamedRoute('ScaffoldRoute', children: [NamedRoute('FirstRoute')]),
      ]);
      // First frame after switching into ScaffoldPage: nested AutoRouter defers
      // setupInitialRoutes() to a post-frame callback and renders its placeholder.
      await tester.pump();
      expect(find.byType(ScaffoldPage), findsOneWidget);
      expect(find.text('子页面内容'), findsNothing);

      final placeholderBoxes = tester
          .widgetList<ColoredBox>(
            find.descendant(
              of: find.byType(AutoRouter),
              matching: find.byType(ColoredBox),
            ),
          )
          .toList();
      expect(placeholderBoxes, isNotEmpty);
      for (final box in placeholderBoxes) {
        expect(box.color, expectedDark.background);
      }

      await tester.pumpAndSettle();
      expect(find.text('子页面内容'), findsOneWidget);
    },
  );
}

class _CombinedExportUseCase extends CombinedExportUseCase {
  _CombinedExportUseCase() : super.protected();

  @override
  bool get isRunning => false;

  @override
  Future<List<DbcExportTable>> loadTables() async => [];
}

class _CompleteSetupViewModel extends SetupStatusViewModel {
  _CompleteSetupViewModel({required super.configUtil});

  @override
  bool get isSetupComplete => true;

  @override
  Future<void> prepare() async {}
}

class _ConditionRepository extends ConditionRepository {
  static const initial = ConditionEntity(
    sourceTypeOrReferenceId: 17,
    sourceEntry: 116,
    conditionTypeOrReference: 1,
    conditionValue1: 10,
  );

  @override
  Future<ConditionEntity?> getCondition(ConditionKey key) async => initial;

  @override
  Future<void> storeCondition(ConditionEntity condition) async {}

  @override
  Future<void> updateCondition(
    ConditionKey originalKey,
    ConditionEntity condition,
  ) async {}
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil([this.data = const {}]);

  @override
  Future<Map<String, dynamic>> load() async => Map.of(data);
}

class _SmartScriptRepository extends SmartScriptRepository {
  @override
  Future<SmartScriptEntity> createSmartScript({
    int entryOrGuid = 0,
    int sourceType = 0,
  }) async => const SmartScriptEntity(
    entryOrGuid: -10184,
    sourceType: 1,
    id: 2,
    link: 3,
  );

  @override
  Future<SmartScriptKey> storeSmartScript(SmartScriptEntity smartScript) async {
    return SmartScriptKey.fromEntity(smartScript);
  }
}
