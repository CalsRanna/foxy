import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router.dart';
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
import 'package:foxy/feature/shell/model/feedback_report.dart';
import 'package:foxy/feature/shell/page/component/feedback_dialog.dart';
import 'package:foxy/feature/shell/page/setting/setting_page.dart';
import 'package:foxy/feature/shell/repository/version_repository.dart';
import 'package:foxy/feature/shell/use_case/collect_feedback_diagnostics_use_case.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../data_sync/support/fake_dbc_export_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const populatedDiagnostics = FeedbackDiagnostics(
    appVersion: '1.5.4+154',
    channel: 'stable',
    operatingSystem: 'windows (11)',
    databaseVersion: '10.6.18-MariaDB',
    localeEnabled: true,
    dbcImportedCount: 28,
    dbcTotalCount: 28,
    errorLog: '[ERROR] export failed\n#0 writer',
    errorLogLineCount: 2,
  );

  const emptyLogDiagnostics = FeedbackDiagnostics(
    appVersion: '1.5.4+154',
    channel: 'stable',
    operatingSystem: 'macos (15)',
    databaseVersion: null,
    localeEnabled: false,
  );

  Widget wrap(Widget child, {Locale locale = const Locale('zh')}) {
    return ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: FoxyTextScope(
        texts: locale.languageCode == 'en'
            ? FoxyTexts.english
            : FoxyTexts.chinese,
        child: Scaffold(body: Center(child: child)),
      ),
      locale: locale,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('zh')],
    );
  }

  testWidgets('loads diagnostics, toggles log, fills template, and copies', (
    tester,
  ) async {
    final completer = Completer<FeedbackDiagnostics>();
    String? copiedText;

    await tester.pumpWidget(
      wrap(
        FeedbackDialog(
          loadDiagnostics: () => completer.future,
          copyToClipboard: (text) async => copiedText = text,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('问题反馈'), findsOneWidget);
    expect(find.text('正在采集环境信息…'), findsOneWidget);

    // Submit is disabled until a title is entered.
    final submitButtonBefore = tester.widget<FoxyButton>(
      find.widgetWithText(FoxyButton, '在 GitHub 提交'),
    );
    expect(submitButtonBefore.enabled, isFalse);
    expect(submitButtonBefore.disabledTooltip, '请先填写问题标题');

    completer.complete(populatedDiagnostics);
    await tester.pumpAndSettle();

    expect(find.textContaining('1.5.4+154'), findsOneWidget);
    expect(find.textContaining('10.6.18-MariaDB'), findsOneWidget);
    expect(find.textContaining('共 2 行'), findsOneWidget);

    // Switch kind & origin, fill template, and type a title.
    await tester.tap(find.text('功能建议'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Docker'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('填入建议格式'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(ShadInput).first, '支持批量调整掉率');
    await tester.pumpAndSettle();

    final submitButtonAfter = tester.widget<FoxyButton>(
      find.widgetWithText(FoxyButton, '在 GitHub 提交'),
    );
    expect(submitButtonAfter.enabled, isTrue);

    await tester.tap(find.text('复制反馈内容'));
    await tester.pumpAndSettle();

    expect(copiedText, isNotNull);
    expect(copiedText, contains('# [建议] 支持批量调整掉率'));
    expect(copiedText, contains('Docker 本地环境'));
    expect(copiedText, contains('### 使用场景'));
    expect(copiedText, contains('[ERROR] export failed'));
  });

  testWidgets('disables log checkbox when error log is empty', (tester) async {
    String? copiedText;

    await tester.pumpWidget(
      wrap(
        FeedbackDialog(
          loadDiagnostics: () async => emptyLogDiagnostics,
          copyToClipboard: (text) async => copiedText = text,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('暂无警告或错误日志'), findsOneWidget);
    final checkbox = tester.widget<ShadCheckbox>(find.byType(ShadCheckbox));
    expect(checkbox.enabled, isFalse);
    expect(checkbox.value, isFalse);

    await tester.tap(find.text('复制反馈内容'));
    await tester.pumpAndSettle();
    expect(copiedText, isNot(contains('错误日志')));
  });

  testWidgets('opens prefilled GitHub URL and reports launch failure', (
    tester,
  ) async {
    Uri? launchedUri;
    var shouldSucceed = false;

    await tester.pumpWidget(
      wrap(
        Builder(
          builder: (context) => FoxyButton(
            onPressed: () {
              showShadDialog<void>(
                context: context,
                builder: (_) => FeedbackDialog(
                  loadDiagnostics: () async => populatedDiagnostics,
                  openUrl: (uri) async {
                    launchedUri = uri;
                    return shouldSucceed;
                  },
                ),
              );
            },
            child: const Text('打开反馈'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('打开反馈'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(ShadInput).first, '导出报错');
    await tester.pumpAndSettle();

    // First attempt fails: shows blocking error modal and keeps dialog open.
    await tester.tap(find.text('在 GitHub 提交'));
    await tester.pumpAndSettle();

    expect(launchedUri, isNotNull);
    expect(launchedUri!.host, 'github.com');
    expect(launchedUri!.queryParameters['title'], '[Bug] 导出报错');
    expect(launchedUri!.queryParameters['labels'], 'bug');
    expect(find.textContaining('无法打开 GitHub 提交页面'), findsOneWidget);

    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('问题反馈'), findsOneWidget);

    // Second attempt succeeds and closes the dialog.
    shouldSucceed = true;
    await tester.tap(find.text('在 GitHub 提交'));
    await tester.pumpAndSettle();
    expect(find.text('问题反馈'), findsNothing);
  });

  testWidgets('About setting section opens FeedbackDialog', (tester) async {
    await GetIt.instance.reset();
    final config = _MemoryConfigUtil();
    final sync = DbcSyncUtil();
    final repository = FakeDbcExportRepository(defaultCount: 0);

    GetIt.instance.registerSingleton<ConfigUtil>(config);
    GetIt.instance.registerSingleton(
      AgentProviderStateViewModel(useCase: AgentProviderConfigUseCase(config)),
    );
    GetIt.instance.registerSingleton(LocaleQuerySettings());
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    final importVm = DbcImportWorkflowViewModel(
      useCase: ImportDbcUseCase(configUtil: config, dbcSyncUtil: sync),
      configUtil: config,
    );
    final exportVm = DbcExportWorkflowViewModel(
      useCase: ExportDbcUseCase(repository: repository, dbcSyncUtil: sync),
      configUtil: config,
    );
    final mpqVm = MpqExportWorkflowViewModel(
      useCase: MpqExportUseCase(repository: repository, dbcSyncUtil: sync),
      configUtil: config,
    );
    final combinedVm = CombinedExportWorkflowViewModel(
      useCase: _CombinedExportUseCase(),
      configUtil: config,
    );
    final iconVm = IconExtractWorkflowViewModel(
      useCase: ExtractGameIconsUseCase(
        configUtil: config,
        outputDir: Directory.systemTemp.path,
      ),
      configUtil: config,
    );
    addTearDown(() async {
      importVm.dispose();
      exportVm.dispose();
      mpqVm.dispose();
      combinedVm.dispose();
      iconVm.dispose();
      await GetIt.instance.reset();
    });

    GetIt.instance.registerSingleton(importVm);
    GetIt.instance.registerSingleton(exportVm);
    GetIt.instance.registerSingleton(mpqVm);
    GetIt.instance.registerSingleton(combinedVm);
    GetIt.instance.registerSingleton(iconVm);
    GetIt.instance.registerSingleton(DataSyncStateViewModel());
    GetIt.instance.registerSingleton(DatabaseSessionViewModel());
    GetIt.instance.registerSingleton(SetupStatusViewModel(configUtil: config));
    GetIt.instance.registerSingleton(UpdateViewModel());
    GetIt.instance.registerLazySingleton(
      () => CollectFeedbackDiagnosticsUseCase(
        configUtil: config,
        versionRepository: VersionRepository(),
        loadAppVersion: () async => '1.5.4+154',
        loadDatabaseVersion: () async => '8.0.36',
        loadDbcSummary: () async => (28, 28),
        operatingSystemProvider: () => 'macos (15)',
        errorLogPathProvider: () =>
            '${Directory.systemTemp.path}/nonexistent_foxy_test.log',
      ),
    );

    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'SettingRoute',
          path: '/',
          builder: (_, _) => const Scaffold(
            body: SettingPage(initialSection: SettingSection.about),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ShadApp.router(
        routerConfig: router.config(),
        locale: const Locale('zh'),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: const [Locale('en'), Locale('zh')],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('问题反馈'), findsOneWidget);
    await tester.tap(find.text('反馈问题'));
    await tester.pump();

    // Diagnostics perform real file IO; yield the real event loop until the
    // dialog renders the loaded version instead of assuming a single tick.
    final version = find.textContaining('1.5.4+154');
    for (
      var attempt = 0;
      attempt < 200 && version.evaluate().isEmpty;
      attempt++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.text('在 GitHub 提交'), findsOneWidget);
    expect(version, findsOneWidget);
    expect(find.textContaining('8.0.36'), findsOneWidget);
  });

  testWidgets('renders the English copy when the locale is English', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        FeedbackDialog(loadDiagnostics: () async => populatedDiagnostics),
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Feedback'), findsOneWidget);
    expect(find.text('Copy report'), findsOneWidget);
    expect(find.text('Submit on GitHub'), findsOneWidget);
    expect(find.text('Report type'), findsOneWidget);
    expect(find.text('Server source'), findsOneWidget);
    expect(find.text('Environment'), findsOneWidget);
    expect(find.text('Error log'), findsOneWidget);
    expect(
      find.textContaining('1.5.4+154 (stable)', findRichText: true),
      findsOneWidget,
    );
    expect(find.textContaining('（', findRichText: true), findsNothing);
    expect(find.textContaining('2 lines'), findsOneWidget);
    expect(find.text('问题反馈'), findsNothing);
  });

  testWidgets('handles narrow viewport and long diagnostics without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(640, 560);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      wrap(
        FeedbackDialog(
          loadDiagnostics: () async => const FeedbackDiagnostics(
            appVersion: 'Nightly 1.5.4 · 20261228 · 5ff4ce5 (#999)',
            channel: 'nightly',
            operatingSystem:
                'macos (Version 15.3.1 (Build 24D70) arm64-apple-darwin)',
            databaseVersion: '10.6.18-MariaDB-1:10.6.18+maria~ubu2204-log',
            localeEnabled: true,
            dbcImportedCount: 28,
            dbcTotalCount: 28,
            errorLog: '[ERROR] sample',
            errorLogLineCount: 1,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('问题反馈'), findsOneWidget);
    expect(find.text('复制反馈内容'), findsOneWidget);
    expect(find.text('在 GitHub 提交'), findsOneWidget);
  });
}

class _CombinedExportUseCase extends CombinedExportUseCase {
  _CombinedExportUseCase() : super.protected();

  @override
  bool get isRunning => false;

  @override
  Future<List<DbcExportTable>> loadTables() async => const [];
}

class _MemoryConfigUtil extends ConfigUtil {
  @override
  Future<Map<String, dynamic>> load() async => const {};
}
