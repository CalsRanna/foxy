import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/page/ask_agent_action_button.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/page/combined_export_dialog.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_registry.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/integrity/page/where_used_action_button.dart';
import 'package:foxy/feature/integrity/page/where_used_sheet.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy/feature/shell/page/scaffold/quick_jump_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/scaffold_page.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late RootStackRouter router;
  late DbcImportWorkflowViewModel importVm;
  late DbcExportWorkflowViewModel exportVm;
  late MpqExportWorkflowViewModel mpqVm;
  late CombinedExportWorkflowViewModel combinedVm;

  setUp(() async {
    await GetIt.instance.reset();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('window_manager'),
          (_) async => false,
        );
    final config = _MemoryConfigUtil();
    final sync = DbcSyncUtil();
    final registry = _EmptyRegistry();
    importVm = DbcImportWorkflowViewModel(
      useCase: ImportDbcUseCase(configUtil: config, dbcSyncUtil: sync),
      configUtil: config,
    );
    exportVm = DbcExportWorkflowViewModel(
      useCase: ExportDbcUseCase(registry: registry, dbcSyncUtil: sync),
      configUtil: config,
    );
    mpqVm = MpqExportWorkflowViewModel(
      useCase: MpqExportUseCase(registry: registry, dbcSyncUtil: sync),
      configUtil: config,
    );
    combinedVm = CombinedExportWorkflowViewModel(
      useCase: _CombinedExportUseCase(),
      configUtil: config,
    );
    GetIt.instance.registerSingleton(importVm);
    GetIt.instance.registerSingleton(exportVm);
    GetIt.instance.registerSingleton(mpqVm);
    GetIt.instance.registerSingleton(combinedVm);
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

  testWidgets('Sidebar icons show tooltip labels to the right on hover', (
    tester,
  ) async {
    await pumpApp(tester);

    final settingIcon = find.byIcon(RouterMenu.setting.icon);
    expect(settingIcon, findsOneWidget);
    expect(find.text(RouterMenu.setting.label), findsNothing);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await gesture.moveTo(tester.getCenter(settingIcon));
    await tester.pumpAndSettle();

    final tooltipText = find.text(RouterMenu.setting.label);
    expect(tooltipText, findsOneWidget);
    expect(
      tester.getTopLeft(tooltipText).dx,
      greaterThan(tester.getTopRight(settingIcon).dx),
    );

    await gesture.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    expect(find.text(RouterMenu.setting.label), findsNothing);

    await tester.tap(find.byIcon(RouterMenu.more.icon));
    await tester.pumpAndSettle();
    expect(GetIt.instance.get<RouterFacade>().activeMenu, RouterMenu.more);
  });

  testWidgets(
    'Collapsed sidebar icons center horizontally with the brand logo and stay aligned when expanded',
    (tester) async {
      await pumpApp(tester);

      final logoCenterX = tester.getCenter(find.byType(Image)).dx;
      final dashboardIcon = find.byIcon(RouterMenu.dashboard.icon);
      final settingIcon = find.byIcon(RouterMenu.setting.icon);
      final toggleIcon = find.byIcon(LucideIcons.panelLeftOpen);

      expect(logoCenterX, 32.0);
      expect(tester.getCenter(dashboardIcon).dx, logoCenterX);
      expect(tester.getCenter(settingIcon).dx, logoCenterX);
      expect(tester.getCenter(toggleIcon).dx, logoCenterX);

      // Expanding and collapsing keeps icons horizontally stationary.
      await tester.tap(toggleIcon);
      await tester.pumpAndSettle();
      expect(tester.getCenter(dashboardIcon).dx, logoCenterX);
      expect(tester.getCenter(settingIcon).dx, logoCenterX);
      expect(
        tester.getCenter(find.byIcon(LucideIcons.panelLeftClose)).dx,
        logoCenterX,
      );

      await tester.tap(find.byIcon(LucideIcons.panelLeftClose));
      await tester.pumpAndSettle();
      expect(tester.getCenter(dashboardIcon).dx, logoCenterX);
      expect(tester.getCenter(toggleIcon).dx, logoCenterX);
    },
  );

  testWidgets('Ctrl/Cmd+K quick jump filters modules and navigates directly', (
    tester,
  ) async {
    final featureState = GetIt.instance.get<FeatureStateViewModel>();
    featureState.replaceFeatures([
      FeatureEntity(
        id: 1,
        name: '天赋管理',
        description: '管理职业天赋树',
        icon: 'sparkles',
        routerMenu: RouterMenu.talent.name,
        isPinned: false,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
      FeatureEntity(
        id: 2,
        name: '生物模板',
        description: '管理世界生物',
        icon: 'pawPrint',
        routerMenu: RouterMenu.creatureTemplate.name,
        isPinned: true,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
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

    expect(find.text('天赋管理'), findsOneWidget);
    expect(find.text('天赋列表'), findsNothing);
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

    expect(iconColor(RouterMenu.more), activeColor);
    expect(iconColor(RouterMenu.dashboard), inactiveColor);
  });

  testWidgets(
    'Sidebar indicator moves as one unit with the pill and accent bar',
    (tester) async {
      await pumpApp(tester);

      Rect pillRect() =>
          tester.getRect(find.byKey(const ValueKey('foxy-sidebar-indicator')));
      Rect barRect() =>
          tester.getRect(find.byKey(const ValueKey('foxy-sidebar-bar')));
      Rect iconRect(RouterMenu menu) => tester.getRect(find.byIcon(menu.icon));

      final initialPill = pillRect();
      final initialBar = barRect();
      expect(initialPill.width, closeTo(40, 0.1));
      expect(initialPill.height, closeTo(FoxyTheme.buttonSizeLg, 0.1));
      expect(
        initialPill.center.dy,
        closeTo(iconRect(RouterMenu.dashboard).center.dy, 0.1),
      );
      expect(initialBar.height, closeTo(18, 0.1));
      expect(initialBar.center.dy, closeTo(initialPill.center.dy, 0.1));

      final targetCenterY = iconRect(RouterMenu.more).center.dy;
      await tester.tap(find.byIcon(RouterMenu.more.icon));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(pillRect().center.dy, closeTo(initialPill.center.dy, 0.1));
      expect(barRect().center.dy, closeTo(initialPill.center.dy, 0.1));

      await tester.pump(const Duration(milliseconds: 100));
      final midPill = pillRect();
      final midBar = barRect();
      expect(midPill.height, closeTo(FoxyTheme.buttonSizeLg, 0.1));
      expect(midPill.center.dy, greaterThan(initialPill.center.dy));
      expect(midPill.center.dy, lessThan(targetCenterY));
      expect(midBar.height, closeTo(18, 0.1));
      expect(midBar.center.dy, closeTo(midPill.center.dy, 0.1));

      await tester.pump(const Duration(milliseconds: 200));
      final settledPill = pillRect();
      final settledBar = barRect();
      expect(settledPill.height, closeTo(FoxyTheme.buttonSizeLg, 0.1));
      expect(settledPill.center.dy, closeTo(targetCenterY, 0.1));
      expect(settledBar.height, closeTo(18, 0.1));
      expect(settledBar.center.dy, closeTo(targetCenterY, 0.1));
    },
  );

  testWidgets('Sidebar rebuilds its menu list when pinned features change', (
    tester,
  ) async {
    final featureState = GetIt.instance.get<FeatureStateViewModel>();
    await pumpApp(tester);

    expect(find.byIcon(RouterMenu.talent.icon), findsNothing);

    featureState.replaceFeatures([
      FeatureEntity(
        id: 1,
        name: '天赋管理',
        description: '管理职业天赋树',
        icon: 'sparkles',
        routerMenu: RouterMenu.talent.name,
        isPinned: true,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.byIcon(RouterMenu.talent.icon), findsOneWidget);

    featureState.replaceFeatures(const []);
    await tester.pumpAndSettle();

    expect(find.byIcon(RouterMenu.talent.icon), findsNothing);
  });

  testWidgets(
    'Sidebar toggles between collapsed icon rail and expanded text mode',
    (tester) async {
      await pumpApp(tester);

      expect(find.text(RouterMenu.setting.label), findsNothing);
      expect(find.text('FOXY'), findsNothing);

      final agentY = tester.getCenter(find.byIcon(RouterMenu.agent.icon)).dy;
      final settingY = tester
          .getCenter(find.byIcon(RouterMenu.setting.icon))
          .dy;
      final toggleY = tester
          .getCenter(find.byIcon(LucideIcons.panelLeftOpen))
          .dy;
      expect(settingY, greaterThan(agentY));
      expect(toggleY, greaterThan(settingY));

      await tester.tap(find.byIcon(LucideIcons.panelLeftOpen));
      await tester.pumpAndSettle();

      expect(find.text(RouterMenu.setting.label), findsOneWidget);
      expect(find.text('FOXY'), findsOneWidget);
      expect(find.text('收起'), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.panelLeftClose));
      await tester.pumpAndSettle();

      expect(find.text(RouterMenu.setting.label), findsNothing);
      expect(find.text('FOXY'), findsNothing);
    },
  );

  testWidgets('Ctrl/Cmd+B toggles sidebar expanded state', (tester) async {
    await pumpApp(tester);

    expect(find.text(RouterMenu.setting.label), findsNothing);
    expect(find.text('FOXY'), findsNothing);

    final modifier = Platform.isMacOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;

    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyB);
    await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();

    expect(find.text(RouterMenu.setting.label), findsOneWidget);
    expect(find.text('FOXY'), findsOneWidget);

    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyB);
    await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();

    expect(find.text(RouterMenu.setting.label), findsNothing);
    expect(find.text('FOXY'), findsNothing);
  });

  testWidgets(
    'Sidebar uses More-page feature titles instead of list-suffixed labels',
    (tester) async {
      final featureState = GetIt.instance.get<FeatureStateViewModel>();
      featureState.replaceFeatures([
        FeatureEntity(
          id: 1,
          name: '生物模板',
          description: 'NPC 与怪物的模板定义',
          icon: 'pawPrint',
          routerMenu: RouterMenu.creatureTemplate.name,
          isPinned: true,
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
        FeatureEntity(
          id: 2,
          name: '天赋',
          description: '管理职业天赋树',
          icon: 'sparkles',
          routerMenu: RouterMenu.talent.name,
          isPinned: true,
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      ]);

      await pumpApp(tester);

      // Collapsed hover tooltip shows the More-page title, not the list label.
      final creatureIcon = find.byIcon(RouterMenu.creatureTemplate.icon);
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await gesture.moveTo(tester.getCenter(creatureIcon));
      await tester.pumpAndSettle();

      expect(find.text('生物模板'), findsOneWidget);
      expect(find.text('生物模板列表'), findsNothing);

      await gesture.moveTo(Offset.zero);
      await tester.pumpAndSettle();

      // Expanded sidebar also shows the More-page titles.
      await tester.tap(find.byIcon(LucideIcons.panelLeftOpen));
      await tester.pumpAndSettle();

      expect(find.text('生物模板'), findsOneWidget);
      expect(find.text('天赋'), findsOneWidget);
      expect(find.text('生物模板列表'), findsNothing);
      expect(find.text('天赋列表'), findsNothing);
    },
  );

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
      final thirdItem = find.text(RouterMenu.values[2].title);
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
      final expectedRect = tester.getRect(find.text(expectedMenu.title));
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

  testWidgets(
    'Detail action shortcuts open Where Used sheet and Ask Lorekeeper from a detail page',
    (tester) async {
      final graph = ReferenceGraph.fromSemantics(const {
        'npc_vendor': {
          'item': ColumnSemantics.reference(
            label: '物品',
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
      GetIt.instance.registerSingleton<RouteResolver>(resolver);
      GetIt.instance.registerSingleton<WhereUsedQueryUseCase>(queryUseCase);

      const recordContext = AgentRecordContext(
        table: 'item_template',
        tableLabel: '物品模板',
        recordKey: '#19019',
        recordName: '雷霆之怒',
        keyValues: {'entry': 19019},
      );
      final routerFacade = GetIt.instance.get<RouterFacade>();
      final detailRouter = RootStackRouter.build(
        routes: [
          NamedRouteDef(
            name: 'ScaffoldRoute',
            path: '/',
            builder: (_, _) => const ScaffoldPage(),
            children: [
              NamedRouteDef(
                name: 'DetailRoute',
                path: '',
                builder: (_, _) => FoxyDetailPageLayout(
                  title: '物品详情',
                  recordKey: '#19019',
                  recordName: '雷霆之怒',
                  actions: [
                    WhereUsedActionButton(
                      table: 'item_template',
                      column: 'entry',
                      id: 19019,
                      recordKey: '#19019',
                      recordName: '雷霆之怒',
                      graph: graph,
                    ),
                    AskAgentActionButton(
                      recordContext: recordContext,
                      routerFacade: routerFacade,
                    ),
                  ],
                  child: const FoxyTab(
                    tabs: [Text('基本信息')],
                    contents: [
                      Center(child: ShadInput(placeholder: Text('物品名称'))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      );
      addTearDown(detailRouter.dispose);

      tester.view.physicalSize = const Size(1400, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ShadApp.router(routerConfig: detailRouter.config()),
      );
      await tester.pumpAndSettle();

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

class _EmptyRegistry implements DbcExportRegistry {
  @override
  bool contains(String tableName) => false;

  @override
  Future<DbcExportCountResult> countRows(String tableName) async =>
      const DbcExportCountResult.success(0);

  @override
  Future<List<Map<String, dynamic>>> loadRows(String tableName) async => [];
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil([this.data = const {}]);

  @override
  Future<Map<String, dynamic>> load() async => Map.of(data);
}
