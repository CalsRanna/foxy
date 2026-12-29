import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/agent/page/agent_provider_dialog.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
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
import 'package:foxy/feature/data_sync/worker/dbc_export_worker.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/data_sync/worker/mpq_export_worker.dart';
import 'package:foxy/feature/shell/page/setting/setting_page.dart';
import 'package:foxy/feature/shell/page/setting/setting_section_card.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/update_service.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data_sync/support/fake_dbc_export_repository.dart';

/// Regression tests for the setting page's DBC/MPQ busy buttons.
///
/// Reported bug: after an MPQ (or DBC) export completes, the DBC import/
/// export buttons stayed disabled forever. Root cause: the busy
/// computation `a.isRunning || b.isRunning || c.isRunning` short-circuits
/// once any task is busy (while the shared DbcSyncUtil runs, the import
/// VM's `isRunning` is true), so the signals read later in the chain get
/// dropped from the SignalBuilder's dependency set and the buttons never rebuild
/// when that task finishes.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late DbcSyncUtil util;
  late DbcImportWorkflowViewModel importVm;
  late DbcExportWorkflowViewModel exportVm;
  late MpqExportWorkflowViewModel mpqVm;
  late CombinedExportWorkflowViewModel combinedVm;
  late _MemoryConfigUtil cfg;
  late FoxyStateViewModel stateVm;
  late LocaleQuerySettings localeSettings;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_setting_flow_');
    cfg = _MemoryConfigUtil({'mpq_dir': tempDir.path, 'dbc_dir': tempDir.path});
    util = DbcSyncUtil(
      exportWorkerEntry: _SuccessWorker.run,
      mpqWorkerEntry: _SuccessMpqWorker.run,
    );
    final repository = FakeDbcExportRepository();

    GetIt.instance.reset();
    GetIt.instance.registerSingleton<ConfigUtil>(cfg);
    GetIt.instance.registerSingleton(
      AgentProviderStateViewModel(useCase: AgentProviderConfigUseCase(cfg)),
    );
    localeSettings = LocaleQuerySettings();
    GetIt.instance.registerSingleton(localeSettings);
    stateVm = FoxyStateViewModel();
    GetIt.instance.registerSingleton(stateVm);
    stateVm.setLocaleSettings(hasLocaleTables: true, localeEnabled: true);
    GetIt.instance.registerSingleton<DbcSyncUtil>(util);

    const mysqlConfig = MysqlConfig(database: 'acore_world', password: '');
    final importUseCase = ImportDbcUseCase(
      configUtil: cfg,
      dbcSyncUtil: util,
      mysqlConfigProvider: () => mysqlConfig,
    );
    final exportUseCase = ExportDbcUseCase(
      repository: repository,
      dbcSyncUtil: util,
      mysqlConfigProvider: () => mysqlConfig,
    );
    final mpqUseCase = MpqExportUseCase(
      repository: repository,
      dbcSyncUtil: util,
      mysqlConfigProvider: () => mysqlConfig,
    );
    final combinedUseCase = CombinedExportUseCase(
      repository: repository,
      dbcSyncUtil: util,
      mysqlConfigProvider: () => mysqlConfig,
    );
    final iconUseCase = ExtractGameIconsUseCase(
      configUtil: cfg,
      outputDir: tempDir.path,
      workerEntry: _SuccessIconWorker.run,
    );

    importVm = _RunningDbcImportViewModel(
      useCase: importUseCase,
      configUtil: cfg,
    );
    exportVm = DbcExportWorkflowViewModel(
      useCase: exportUseCase,
      configUtil: cfg,
    );
    mpqVm = MpqExportWorkflowViewModel(useCase: mpqUseCase, configUtil: cfg);
    combinedVm = CombinedExportWorkflowViewModel(
      useCase: combinedUseCase,
      configUtil: cfg,
    );
    final iconVm = IconExtractWorkflowViewModel(
      useCase: iconUseCase,
      configUtil: cfg,
    );

    GetIt.instance.registerSingleton(importVm);
    GetIt.instance.registerSingleton(exportVm);
    GetIt.instance.registerSingleton(mpqVm);
    GetIt.instance.registerSingleton(combinedVm);
    GetIt.instance.registerSingleton(iconVm);
    GetIt.instance.registerSingleton(DataSyncStateViewModel());
    GetIt.instance.registerSingleton(DatabaseSessionViewModel());
    GetIt.instance.registerSingleton(
      SetupStatusViewModel(
        configUtil: cfg,
        findDbcDir: (_) async => tempDir.path,
        findMpqDir: (_) => tempDir.path,
      ),
    );
    GetIt.instance.registerSingleton(UpdateViewModel());
  });

  tearDown(() {
    GetIt.instance.reset();
    try {
      tempDir.deleteSync(recursive: true);
    } catch (_) {}
  });

  Finder dbcImportButton() => find.widgetWithText(ShadButton, '导入 DBC');

  Finder dbcExportButton() => find.widgetWithText(ShadButton, '导出 DBC');

  Finder mpqExportButton() => find.widgetWithText(ShadButton, '导出 MPQ');

  Finder combinedExportButton() => find.widgetWithText(ShadButton, '一键导出');

  ShadButton buttonOf(WidgetTester tester, Finder finder) =>
      tester.widget<ShadButton>(finder);

  Finder switchFor(String title) => find.descendant(
    of: find.ancestor(of: find.text(title), matching: find.byType(SettingItem)),
    matching: find.byType(ShadSwitch),
  );

  final preferencesPage = ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    home: const Scaffold(
      body: SettingPage(initialSection: SettingSection.preferences),
    ),
  );
  final dataPage = ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    home: const Scaffold(
      body: SettingPage(initialSection: SettingSection.data),
    ),
  );

  testWidgets('Settings categories and actions adapt to desktop window width', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1215, 726));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const ShadApp(
        home: Scaffold(
          body: SettingPage(initialSection: SettingSection.environment),
        ),
      ),
    );
    final setup = GetIt.instance.get<SetupStatusViewModel>();
    setup.serverDir.value = tempDir.path;
    setup.serverDirExists.value = true;
    setup.dbcPath.value = tempDir.path;
    await tester.pump();

    expect(find.text(tempDir.path), findsOneWidget);

    await tester.tap(find.text('数据工具'));
    await tester.pumpAndSettle();
    expect(combinedExportButton().hitTestable(), findsOneWidget);

    await tester.binding.setSurfaceSize(const Size(1535, 726));
    await tester.pumpAndSettle();
    expect(dbcExportButton().hitTestable(), findsOneWidget);

    await tester.tap(find.text('关于 Foxy'));
    await tester.pumpAndSettle();
    expect(
      find.widgetWithText(ShadButton, '检查更新').hitTestable(),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Setting or changing a game directory opens the system picker', (
    tester,
  ) async {
    const channel = MethodChannel('plugins.flutter.io/file_selector');
    final messenger = tester.binding.defaultBinaryMessenger;
    final initialDirectories = <Object?>[];
    String? selection;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'getDirectoryPath');
      initialDirectories.add(call.arguments['initialDirectory']);
      return selection;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(
      const ShadApp(
        home: Scaffold(
          body: SettingPage(initialSection: SettingSection.environment),
        ),
      ),
    );
    final configure = find.widgetWithText(ShadButton, '浏览目录');
    await tester.tap(configure.first);
    await tester.pumpAndSettle();
    expect(initialDirectories, [null]);
    expect(cfg.data['client_dir'], isNull);

    final setup = GetIt.instance.get<SetupStatusViewModel>();
    selection = tempDir.path;
    await tester.runAsync(() async {
      final saved = Completer<void>();
      final unsubscribe = setup.serverDir.subscribe((path) {
        if (path == tempDir.path) saved.complete();
      });
      try {
        await tester.tap(configure.last);
        await saved.future.timeout(const Duration(seconds: 5));
      } finally {
        unsubscribe();
      }
    });
    await tester.pumpAndSettle();
    expect(initialDirectories, [null, null]);
    expect(cfg.data['server_dir'], tempDir.path);
    expect(find.text(tempDir.path), findsOneWidget);

    selection = null;
    await tester.tap(configure.last);
    await tester.pumpAndSettle();
    expect(initialDirectories, [null, null, tempDir.path]);
    expect(cfg.data['server_dir'], tempDir.path);
  });

  testWidgets('Confirming icon extraction starts and completes it', (
    tester,
  ) async {
    cfg.data['client_dir'] = tempDir.path;
    await tester.pumpWidget(
      const ShadApp(
        home: Scaffold(body: SettingPage(initialSection: SettingSection.data)),
      ),
    );
    final extract = find.widgetWithText(ShadButton, '提取');
    await tester.ensureVisible(extract);
    await tester.pumpAndSettle();

    final iconVm = GetIt.instance.get<IconExtractWorkflowViewModel>();

    // Cancelling the confirmation keeps the workflow idle and closes the dialog.
    await tester.tap(extract);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ShadButton, '开始提取'), findsOneWidget);
    await tester.tap(find.widgetWithText(ShadButton, '取消'));
    await tester.pumpAndSettle();
    expect(iconVm.status.value, WorkflowStatus.idle);

    await tester.runAsync(() async {
      final finished = Completer<void>();
      final unsubscribe = iconVm.status.subscribe((status) {
        if (status == WorkflowStatus.succeeded) finished.complete();
      });
      try {
        await tester.tap(extract);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        await tester.tap(find.widgetWithText(ShadButton, '开始提取'));
        await tester.pump();
        await tester.pump();
        await finished.future.timeout(const Duration(seconds: 5));
      } finally {
        unsubscribe();
      }
    });
    await tester.pumpAndSettle();

    expect(find.text('提取完成'), findsOneWidget);
    expect(cfg.data['icons_extracted'], isTrue);
  });

  testWidgets(
    'Settings can open and save an existing model provider configuration',
    (tester) async {
      cfg.data.addAll({
        'agent_base_url': 'https://example.test/v1',
        'agent_model': 'old-model',
        'agent_api_key': 'test-key',
      });
      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: const Scaffold(body: SettingPage()),
        ),
      );
      await tester.tap(find.text('偏好与助手'));
      await tester.pumpAndSettle();
      final configure = find.widgetWithText(ShadButton, '配置');
      await tester.ensureVisible(configure);
      await tester.tap(configure);
      await tester.pumpAndSettle();

      final dialog = find.byType(AgentProviderDialog);
      final inputs = find.descendant(
        of: dialog,
        matching: find.byType(ShadInput),
      );
      expect(
        tester.widget<ShadInput>(inputs.at(0)).controller?.text,
        'https://example.test/v1',
      );
      expect(
        tester.widget<ShadInput>(inputs.at(1)).controller?.text,
        'old-model',
      );
      expect(tester.widget<ShadInput>(inputs.at(2)).obscureText, isTrue);
      final reasoningSwitch = find.descendant(
        of: dialog,
        matching: find.byType(ShadSwitch),
      );
      expect(tester.widget<ShadSwitch>(reasoningSwitch).value, isFalse);
      await tester.tap(reasoningSwitch);

      await tester.enterText(inputs.at(1), 'new-model');
      await tester.tap(find.widgetWithText(ShadButton, '保存'));
      await tester.pumpAndSettle();

      expect(dialog, findsNothing);
      expect(cfg.data['agent_model'], 'new-model');
      expect(cfg.data['agent_api_key'], 'test-key');
      expect(cfg.data['agent_request_reasoning_summary'], isTrue);
    },
  );

  testWidgets(
    'The locale toggle persists its value and updates subsequent queries',
    (tester) async {
      await tester.pumpWidget(preferencesPage);
      final toggle = switchFor('使用独立本地化表');
      await tester.ensureVisible(toggle);
      await tester.pumpAndSettle();
      expect(tester.widget<ShadSwitch>(toggle).value, isTrue);

      await tester.tap(toggle);
      await tester.pumpAndSettle();

      expect(cfg.data['locale_enabled'], isFalse);
      expect(stateVm.localeEnabled.value, isFalse);
      expect(localeSettings.localeEnabled, isFalse);
      expect(tester.widget<ShadSwitch>(toggle).value, isFalse);
      expect(cfg.data['dbc_dir'], tempDir.path);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(preferencesPage);
      await tester.ensureVisible(toggle);
      await tester.pumpAndSettle();
      expect(tester.widget<ShadSwitch>(toggle).value, isFalse);

      await tester.tap(toggle);
      await tester.pumpAndSettle();
      expect(cfg.data['locale_enabled'], isTrue);
      expect(stateVm.localeEnabled.value, isTrue);
      expect(localeSettings.localeEnabled, isTrue);
    },
  );

  testWidgets(
    'Auto update and DBC reminder switches persist their preferences',
    (tester) async {
      await tester.pumpWidget(dataPage);
      final reminderToggle = switchFor('DBC 缺失启动提醒');
      await tester.ensureVisible(reminderToggle);
      await tester.pumpAndSettle();
      expect(tester.widget<ShadSwitch>(reminderToggle).value, isTrue);

      await tester.tap(reminderToggle);
      await tester.pumpAndSettle();
      expect(cfg.data['dbc_reminder_enabled'], isFalse);
      expect(stateVm.dbcReminderEnabled.value, isFalse);
      expect(tester.widget<ShadSwitch>(reminderToggle).value, isFalse);

      await tester.pumpWidget(
        const ShadApp(
          home: Scaffold(
            body: SettingPage(initialSection: SettingSection.about),
          ),
        ),
      );
      final autoToggle = switchFor('启动时自动检查更新');
      await tester.ensureVisible(autoToggle);
      await tester.pumpAndSettle();
      expect(tester.widget<ShadSwitch>(autoToggle).value, isTrue);

      await tester.tap(autoToggle);
      await tester.pumpAndSettle();
      expect(cfg.data['auto_check_update'], isFalse);
      expect(stateVm.autoUpdateCheckEnabled.value, isFalse);
      expect(tester.widget<ShadSwitch>(autoToggle).value, isFalse);
    },
  );

  Future<void> pumpUpdateSettings(
    WidgetTester tester,
    http.Client client,
  ) async {
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Foxy',
      packageName: 'foxy',
      version: '1.5.1',
      buildNumber: '1133',
      buildSignature: '',
    );
    await GetIt.instance.unregister<UpdateViewModel>();
    GetIt.instance.registerSingleton(
      UpdateViewModel(
        service: UpdateService(client: client),
        updateChannel: () => stateVm.updateChannel.value,
      ),
    );
    await tester.pumpWidget(
      ShadApp(
        navigatorKey: FoxyRouter.router.navigatorKey,
        home: const Scaffold(
          body: SettingPage(initialSection: SettingSection.about),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> selectChannel(
    WidgetTester tester,
    ReleaseChannel target, {
    bool confirm = true,
  }) async {
    final label = target == ReleaseChannel.nightly ? 'Nightly' : '稳定版';
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
    expect(find.text('将更新渠道切换为「$label」？'), findsOneWidget);
    await tester.tap(find.text(confirm ? '保存' : '取消'));
    await tester.pumpAndSettle();
  }

  for (final previous in ReleaseChannel.values) {
    testWidgets('Switching from ${previous.name} only saves locally', (
      tester,
    ) async {
      cfg.data['update_channel'] = previous.name;
      await stateVm.loadPreferences(cfg);
      final target = previous == ReleaseChannel.stable
          ? ReleaseChannel.nightly
          : ReleaseChannel.stable;
      var requests = 0;
      final client = MockClient((_) async {
        requests++;
        return http.Response('', 503);
      });
      await pumpUpdateSettings(tester, client);

      await selectChannel(tester, target, confirm: false);
      expect(stateVm.updateChannel.value, previous);
      expect(cfg.data['update_channel'], previous.name);
      expect(requests, 0);

      await selectChannel(tester, target);
      expect(requests, 0);
      expect(find.byType(ShadDialog), findsNothing);
      expect(stateVm.updateChannel.value, target);
      expect(cfg.data['update_channel'], target.name);

      await tester.tap(find.text('检查更新'));
      await tester.pumpAndSettle();
      expect(requests, 1);
      expect(find.text('无法连接更新服务器，请检查网络后重试'), findsOneWidget);
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      expect(find.byType(ShadDialog), findsNothing);
      expect(stateVm.updateChannel.value, target);
      expect(cfg.data['update_channel'], target.name);
    });
  }

  http.Response manifestFor(ReleaseChannel target) => http.Response('''
appId: com.calsranna.foxy
releases:
  - version: "1.5.1"
    buildNumber: "2"
    channel: ${target.name}
    isPrerelease: ${target == ReleaseChannel.nightly}
    zipUrl: https://example.com/${target.name}.zip
    sizeBytes: 42
    sha256: abc
    notes: Test
''', 200);

  testWidgets('A failed save keeps the previous channel until retry', (
    tester,
  ) async {
    const target = ReleaseChannel.installed;
    const previous = target == ReleaseChannel.stable
        ? ReleaseChannel.nightly
        : ReleaseChannel.stable;
    cfg.data['update_channel'] = previous.name;
    await stateVm.loadPreferences(cfg);
    await pumpUpdateSettings(
      tester,
      MockClient((_) async => manifestFor(target)),
    );

    cfg.failUpdate = true;
    await selectChannel(tester, target);
    expect(find.textContaining('保存更新渠道失败'), findsOneWidget);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
    expect(stateVm.updateChannel.value, previous);
    expect(cfg.data['update_channel'], previous.name);

    cfg.failUpdate = false;
    await selectChannel(tester, target);
    expect(find.byType(ShadDialog), findsNothing);
    expect(stateVm.updateChannel.value, target);
    expect(cfg.data['update_channel'], target.name);
  });

  testWidgets(
    'Manual checks use the saved channel without changing the running schema',
    (tester) async {
      const toNightly = ReleaseChannel.installed == ReleaseChannel.stable;
      const target = toNightly ? ReleaseChannel.nightly : ReleaseChannel.stable;
      const label = toNightly ? 'Nightly' : '稳定版';
      final requests = <Uri>[];
      final client = MockClient((request) async {
        requests.add(request.url);
        return manifestFor(target);
      });
      await pumpUpdateSettings(tester, client);
      expect(stateVm.updateChannel.value, ReleaseChannel.installed);

      await selectChannel(tester, target);
      expect(requests, isEmpty);
      await tester.tap(find.text('检查更新'));
      await tester.pumpAndSettle();
      expect(
        requests.single.path,
        endsWith(
          toNightly ? '/nightly/nightly.yaml' : '/latest/download/latest.yaml',
        ),
      );
      expect(find.text('切换至 $label'), findsOneWidget);
      expect(find.text('下载并切换'), findsOneWidget);
      expect(cfg.data['update_channel'], target.name);
      final reloaded = FoxyStateViewModel();
      await reloaded.loadPreferences(cfg);
      expect(reloaded.updateChannel.value, target);
      expect(Database.foxySchema, toNightly ? 'foxy' : 'foxy_nightly');
    },
  );

  testWidgets('The locale toggle is disabled when locale tables are missing', (
    tester,
  ) async {
    stateVm.setLocaleSettings(hasLocaleTables: false, localeEnabled: false);
    await tester.pumpWidget(preferencesPage);

    final toggleFinder = switchFor('使用独立本地化表');
    await tester.ensureVisible(toggleFinder);
    await tester.pumpAndSettle();
    final toggle = tester.widget<ShadSwitch>(toggleFinder);
    expect(toggle.value, isFalse);
    expect(toggle.enabled, isFalse);
    expect(find.text('当前数据库未检测到本地化表。'), findsOneWidget);
    expect(cfg.data.containsKey('locale_enabled'), isFalse);
  });

  testWidgets(
    'A failed locale settings save preserves the previous toggle and query state',
    (tester) async {
      cfg.failUpdate = true;
      await tester.pumpWidget(preferencesPage);
      final toggleFinder = switchFor('使用独立本地化表');
      await tester.ensureVisible(toggleFinder);
      await tester.pumpAndSettle();
      await tester.tap(toggleFinder);
      await tester.pumpAndSettle();

      expect(stateVm.localeEnabled.value, isTrue);
      expect(localeSettings.localeEnabled, isTrue);
      expect(cfg.data.containsKey('locale_enabled'), isFalse);
      expect(find.textContaining('保存本地化设置失败'), findsOneWidget);
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      final toggle = tester.widget<ShadSwitch>(toggleFinder.hitTestable());
      expect(toggle.value, isTrue);
      expect(toggle.enabled, isTrue);
    },
  );

  testWidgets('Data actions are disabled only while export is busy', (
    tester,
  ) async {
    await tester.pumpWidget(dataPage);
    await tester.pumpAndSettle();

    void expectActionsEnabled(bool enabled) {
      for (final action in [
        dbcImportButton(),
        dbcExportButton(),
        mpqExportButton(),
        combinedExportButton(),
      ]) {
        expect(buttonOf(tester, action).enabled, enabled, reason: '$action');
      }
    }

    final iconVm = GetIt.instance.get<IconExtractWorkflowViewModel>();
    iconVm.status.value = WorkflowStatus.running;
    await tester.pump();
    expectActionsEnabled(true);
    util.running.value = true;
    mpqVm.status.value = WorkflowStatus.running;
    await tester.pump();
    expectActionsEnabled(false);

    util.running.value = false;
    mpqVm.status.value = WorkflowStatus.succeeded;
    await tester.pumpAndSettle();
    expectActionsEnabled(true);
  });

  testWidgets(
    'Confirming DBC import opens the dialog and one click closes it after completion or cancellation',
    (tester) async {
      await tester.pumpWidget(dataPage);
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      await tester.ensureVisible(dbcImportButton());
      await tester.pumpAndSettle();

      // Cancelling must not start the import, and the confirm action uses
      // destructive semantics because importing overwrites DBC tables.
      await tester.tap(dbcImportButton());
      await tester.pumpAndSettle();
      final confirmImport = find.widgetWithText(ShadButton, '开始导入');
      expect(confirmImport, findsOneWidget);
      expect(
        buttonOf(tester, confirmImport).variant,
        ShadButtonVariant.destructive,
      );
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(importVm.status.value, WorkflowStatus.idle);

      await tester.tap(dbcImportButton());
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '开始导入'));
      await tester.pumpAndSettle();
      expect(find.text('正在导入 DBC'), findsOneWidget);
      expect(find.text('取消导入'), findsOneWidget);

      await nav.maybePop();
      await tester.pumpAndSettle();
      expect(find.text('正在导入 DBC'), findsOneWidget);

      importVm.status.value = WorkflowStatus.succeeded;
      await tester.pumpAndSettle();
      expect(find.text('导入完成'), findsOneWidget);
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(find.byType(ShadDialog), findsNothing);

      await tester.tap(dbcImportButton());
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '开始导入'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消导入'));
      await tester.pumpAndSettle();
      expect(find.text('正在取消'), findsOneWidget);

      const error = '导入已取消';
      importVm.errorMessage.value = FoxyTexts.msg.errors.detail(error);
      importVm.status.value = WorkflowStatus.failed;
      await tester.pumpAndSettle();
      expect(find.text(error), findsOneWidget);
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(find.byType(ShadDialog), findsNothing);
    },
  );

  testWidgets(
    'All three export dialogs use configured paths and hide the directory',
    (tester) async {
      final dbcPath = '${tempDir.path}${Platform.pathSeparator}dbc';
      final mpqPath = '${tempDir.path}${Platform.pathSeparator}mpq';
      cfg.data.addAll({'dbc_dir': dbcPath, 'mpq_dir': mpqPath});
      await tester.pumpWidget(dataPage);
      const result = DbcSyncResult(
        operation: DbcSyncOperation.export,
        completed: 1,
        skipped: 0,
        errors: [],
      );
      final cases = [
        (
          button: dbcExportButton(),
          patch: false,
          finish: () {
            expect(exportVm.outputDirectory.value, dbcPath);
            exportVm.result.value = result;
            exportVm.status.value = WorkflowStatus.succeeded;
          },
        ),
        (
          button: mpqExportButton(),
          patch: true,
          finish: () {
            expect(mpqVm.outputDirectory.value, mpqPath);
            mpqVm.result.value = result;
            mpqVm.status.value = WorkflowStatus.succeeded;
          },
        ),
        (
          button: combinedExportButton(),
          patch: true,
          finish: () {
            expect(combinedVm.dbcOutputDirectory.value, dbcPath);
            expect(combinedVm.mpqOutputDirectory.value, mpqPath);
            combinedVm.result.value = result;
            combinedVm.status.value = WorkflowStatus.succeeded;
          },
        ),
      ];

      for (final scenario in cases) {
        await tester.ensureVisible(scenario.button);
        await tester.pumpAndSettle();
        await tester.tap(scenario.button);
        await tester.pumpAndSettle();

        expect(
          find.text('MPQ 文件名'),
          scenario.patch ? findsOneWidget : findsNothing,
        );
        expect(
          buttonOf(tester, find.widgetWithText(ShadButton, '导出')).enabled,
          isTrue,
        );

        scenario.finish();
        await tester.pumpAndSettle();
        expect(find.text('导出完成'), findsOneWidget);
        expect(find.textContaining(tempDir.path), findsNothing);
        if (scenario.patch) {
          expect(
            find.textContaining(
              MpqExportWorkflowViewModel.defaultPatchFileName,
            ),
            findsOneWidget,
          );
        }
        await tester.tap(find.text('确定'));
        await tester.pumpAndSettle();
      }
    },
  );

  testWidgets('Completing MPQ export re-enables DBC import and export', (
    tester,
  ) async {
    await tester.pumpWidget(dataPage);
    await tester.pump();
    await tester.pump();

    // Run the MPQ workflow through a real isolate with a scripted success worker.
    await tester.runAsync(() async {
      await mpqVm.prepare();
      mpqVm.setOutputDirectory(tempDir.path);
      mpqVm.setFileName('patch-zhCN-5.mpq');
      await mpqVm.start();
    });
    expect(mpqVm.status.value, WorkflowStatus.succeeded);
    await tester.pumpAndSettle();

    // Scroll below the combined export section to the DBC export button
    // and open its dialog.
    await tester.ensureVisible(dbcExportButton());
    await tester.pumpAndSettle();
    await tester.tap(dbcExportButton());
    await tester.pump();
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(ShadDialog),
        matching: find.text('导出 DBC'),
      ),
      findsOneWidget,
    );

    // After closing it, scroll back to the top and click the combined export
    // button to open its dialog.
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(combinedExportButton());
    await tester.pumpAndSettle();
    await tester.tap(combinedExportButton());
    await tester.pump();
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(ShadDialog),
        matching: find.text('一键导出 DBC + MPQ'),
      ),
      findsOneWidget,
      reason: '点击「一键导出」必须打开组合导出对话框',
    );
  });
}

/// In-memory ConfigUtil (no real IO), mirroring the wizard-test fake.
final class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;
  bool failUpdate = false;

  _MemoryConfigUtil(this.data);

  @override
  String get configPath => 'memory:config.yaml';

  @override
  Future<Map<String, dynamic>> load() async => Map<String, dynamic>.of(data);

  @override
  Future<void> update(Map<String, dynamic> values) async {
    if (failUpdate) throw const FileSystemException('permission denied');
    data.addAll(values);
  }
}

final class _RunningDbcImportViewModel extends DbcImportWorkflowViewModel {
  _RunningDbcImportViewModel({
    required super.useCase,
    required super.configUtil,
  });

  @override
  Future<void> start() async {
    status.value = WorkflowStatus.running;
    progress.value = 0.5;
  }
}

final class _SuccessIconWorker {
  static Future<void> run(GameIconExtractWorkerArgs args) async {
    args.sendPort.send((
      'result',
      const GameIconExtractResult(
        extracted: 1,
        skipped: 0,
        failed: 0,
        errors: [],
        cancelled: false,
      ),
    ));
  }
}

/// MPQ worker entry: same scripted body with the MPQ args record shape.
final class _SuccessMpqWorker {
  static Future<void> run(MpqExportWorkerArgs args) async {
    final cancelPort = ReceivePort();
    final sub = cancelPort.listen((_) {});
    args.sendPort.send(('control', cancelPort.sendPort));
    args.sendPort.send(('status', 'scanning', 'ok', null));
    args.sendPort.send(('count', 'SpellDuration.dbc', 1, 1, 3, 3));
    args.sendPort.send(('result', 1, 0, <Map<String, String?>>[], false));
    await sub.cancel();
    cancelPort.close();
  }
}

/// Scripted success worker for the DBC-export entry: registers the control
/// port, emits one count, then a success result, and exits.
final class _SuccessWorker {
  static Future<void> run(DbcExportWorkerArgs args) async {
    final cancelPort = ReceivePort();
    final sub = cancelPort.listen((_) {});
    args.sendPort.send(('control', cancelPort.sendPort));
    args.sendPort.send(('status', 'scanning', 'ok', null));
    args.sendPort.send(('count', 'SpellDuration.dbc', 1, 1, 3, 3));
    args.sendPort.send(('result', 1, 0, <Map<String, String?>>[], false));
    await sub.cancel();
    cancelPort.close();
  }
}
