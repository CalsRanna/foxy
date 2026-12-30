import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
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
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/feature/shell/page/setting/setting_page.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../data_sync/support/fake_dbc_export_repository.dart';
import '../../../integrity/support/in_memory_integrity_issue_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DbcImportWorkflowViewModel importVm;
  late DbcExportWorkflowViewModel exportVm;
  late MpqExportWorkflowViewModel mpqVm;
  late CombinedExportWorkflowViewModel combinedVm;
  late IconExtractWorkflowViewModel iconVm;
  late FoxyStateViewModel stateVm;
  late FeatureStateViewModel featureVm;
  late RouterFacade routerFacade;
  late RootStackRouter router;

  setUp(() async {
    await Database.instance.close();
    await GetIt.instance.reset();

    final config = _MemoryConfigUtil();
    final sync = DbcSyncUtil();
    final repository = FakeDbcExportRepository(defaultCount: 0);

    GetIt.instance.registerSingleton<ConfigUtil>(config);
    GetIt.instance.registerSingleton(
      AgentProviderStateViewModel(useCase: AgentProviderConfigUseCase(config)),
    );
    GetIt.instance.registerSingleton(LocaleQuerySettings());
    stateVm = FoxyStateViewModel()
      ..setLocaleSettings(hasLocaleTables: true, localeEnabled: true);
    GetIt.instance.registerSingleton(stateVm);
    featureVm = FeatureStateViewModel(repository: FeatureRepository())
      ..replaceFeatures([
        FeatureEntity(
          name: '生物模板',
          description: '生物模板管理',
          menu: RouterMenu.creatureTemplate,
          isPinned: true,
          isFavorite: true,
        ),
      ]);
    GetIt.instance.registerSingleton(featureVm);
    routerFacade = RouterFacade()..navigateToMenu(RouterMenu.setting);
    GetIt.instance.registerSingleton(routerFacade);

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
    GetIt.instance.registerSingleton(DatabaseSessionViewModel());
    GetIt.instance.registerSingleton(SetupStatusViewModel(configUtil: config));
    GetIt.instance.registerSingleton(UpdateViewModel());
  });

  tearDown(() async {
    await Database.instance.close();
    importVm.dispose();
    exportVm.dispose();
    mpqVm.dispose();
    combinedVm.dispose();
    iconVm.dispose();
    await GetIt.instance.reset();
  });

  Future<void> pumpSettings(WidgetTester tester) async {
    router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'ScaffoldRoute',
          path: '/',
          builder: (_, _) => const Scaffold(body: AutoRouter()),
          children: [
            NamedRouteDef(
              name: 'SettingRoute',
              path: '',
              builder: (_, _) =>
                  const SettingPage(initialSection: SettingSection.environment),
            ),
          ],
        ),
        NamedRouteDef(
          name: BootstrapRoute.name,
          path: '/bootstrap',
          builder: (_, _) => const Scaffold(body: Center(child: Text('连接页面'))),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(ShadApp.router(routerConfig: router.config()));
    await tester.pumpAndSettle();
  }

  testWidgets('Shows database connection summary including SSL flag', (
    tester,
  ) async {
    await Database.instance.connect(
      MysqlConfig(
        host: '127.0.0.1',
        port: 63306,
        database: 'acore_world',
        username: 'root',
        password: 'secret',
        useSsl: true,
      ),
    );

    await pumpSettings(tester);

    expect(
      find.text('root@127.0.0.1:63306 / acore_world · SSL'),
      findsOneWidget,
    );
  });

  Future<void> connectAndPump(WidgetTester tester) async {
    await Database.instance.connect(
      MysqlConfig(
        host: '127.0.0.1',
        port: 3306,
        database: 'acore_world',
        username: 'root',
        password: 'secret',
      ),
    );
    await pumpSettings(tester);
  }

  Future<void> confirmDisconnect(WidgetTester tester) async {
    await tester.tap(
      find.descendant(
        of: find.byType(ShadDialog),
        matching: find.widgetWithText(ShadButton, '退出连接'),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Disconnect tracks all workflows until the last one finishes', (
    tester,
  ) async {
    await connectAndPump(tester);
    final button = find.widgetWithText(ShadButton, '退出连接');
    bool enabled() => tester.widget<ShadButton>(button).enabled;
    expect(enabled(), isTrue);

    for (final status in [
      importVm.status,
      exportVm.status,
      mpqVm.status,
      combinedVm.status,
    ]) {
      status.value = WorkflowStatus.preparing;
      await tester.pump();
      expect(enabled(), isFalse);

      iconVm.status.value = WorkflowStatus.running;
      status.value = WorkflowStatus.succeeded;
      await tester.pump();
      expect(enabled(), isFalse);

      iconVm.status.value = WorkflowStatus.succeeded;
      await tester.pump();
      expect(enabled(), isTrue);
    }
  });

  testWidgets('Disconnect rechecks busy workflows after confirmation', (
    tester,
  ) async {
    await connectAndPump(tester);
    for (final status in [combinedVm.status, iconVm.status]) {
      await tester.tap(find.widgetWithText(ShadButton, '退出连接'));
      await tester.pumpAndSettle();
      status.value = WorkflowStatus.running;
      await confirmDisconnect(tester);
      expect(Database.instance.config, isNotNull);
      expect(stateVm.initialized.value, isTrue);
      expect(routerFacade.activeMenu, RouterMenu.setting);
      status.value = WorkflowStatus.succeeded;
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Disconnect leaves unused scan and search services lazy', (
    tester,
  ) async {
    GetIt.instance.registerLazySingleton<IntegrityCheckViewModel>(
      () => fail('Disconnect created an unused integrity scan'),
    );
    GetIt.instance.registerLazySingleton<GlobalEntitySearchUseCase>(
      () => fail('Disconnect created an unused search service'),
    );
    await connectAndPump(tester);
    await tester.tap(find.widgetWithText(ShadButton, '退出连接'));
    await tester.pumpAndSettle();
    await confirmDisconnect(tester);

    expect(Database.instance.config, isNull);
    expect(find.text('连接页面'), findsOneWidget);
  });

  testWidgets(
    'Confirming disconnect closes DB, resets state, and opens bootstrap',
    (tester) async {
      await connectAndPump(tester);
      var catalogLoads = 0;
      GetIt.instance.registerLazySingleton(
        () => GlobalEntitySearchUseCase.custom(
          loadCatalog: () async {
            catalogLoads++;
            return const TableCatalog([]);
          },
          query: (_, [params = const []]) async => const [],
        ),
      );
      final search = GetIt.instance.get<GlobalEntitySearchUseCase>();
      await search.searchPage('123');
      expect(catalogLoads, 1);

      final useCase = IntegrityCheckUseCase(
        graph: ReferenceGraph.fromSemantics(
          const {},
          matchModeOverrides: const {},
        ),
        routeKeyColumnsFor: (_) => const [],
        query: (_, _) async => const [],
        issueStore: InMemoryIntegrityIssueStore(),
      );
      GetIt.instance.registerLazySingleton(
        () => IntegrityCheckViewModel(useCase: useCase),
        dispose: (vm) => vm.dispose(),
      );
      final integrity = GetIt.instance.get<IntegrityCheckViewModel>();
      await integrity.startScan(texts: FoxyTexts.chinese);
      integrity.searchController.init('loot');
      integrity.search();

      // Cancelling keeps the active connection and stays on settings.
      await tester.tap(find.widgetWithText(ShadButton, '退出连接'));
      await tester.pumpAndSettle();
      expect(find.text('退出当前连接'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(Database.instance.config, isNotNull);
      expect(GetIt.instance.get<IntegrityCheckViewModel>(), same(integrity));
      expect(integrity.report.value, isNotNull);
      expect(integrity.query.value, 'loot');
      await search.searchPage('124');
      expect(catalogLoads, 1);

      // Confirming disconnects, resets global session state, and routes to bootstrap.
      await tester.tap(find.widgetWithText(ShadButton, '退出连接'));
      await tester.pumpAndSettle();
      await confirmDisconnect(tester);

      expect(Database.instance.config, isNull);
      expect(stateVm.initialized.value, isFalse);
      expect(stateVm.hasLocaleTables.value, isFalse);
      expect(stateVm.localeEnabled.value, isFalse);
      await search.searchPage('125');
      expect(catalogLoads, 2);
      expect(featureVm.allFeatures.value, isEmpty);
      final nextIntegrity = GetIt.instance.get<IntegrityCheckViewModel>();
      expect(nextIntegrity.report.value, isNull);
      expect(nextIntegrity.query.value, isEmpty);
      expect(routerFacade.activeMenu, RouterMenu.dashboard);
      expect(find.text('连接页面'), findsOneWidget);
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

class _MemoryConfigUtil extends ConfigUtil {
  @override
  Future<Map<String, dynamic>> load() async => {};
}
