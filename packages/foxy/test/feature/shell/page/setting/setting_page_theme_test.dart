import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_registry.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/extract_game_icons_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/shell/page/setting/font_family_picker_dialog.dart';
import 'package:foxy/feature/shell/page/setting/setting_page.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/platform/system_font_service.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MemoryConfigUtil config;
  late FoxyStateViewModel stateVm;
  late DbcImportWorkflowViewModel importVm;
  late DbcExportWorkflowViewModel exportVm;
  late MpqExportWorkflowViewModel mpqVm;
  late CombinedExportWorkflowViewModel combinedVm;
  late IconExtractWorkflowViewModel iconVm;

  setUp(() async {
    await GetIt.instance.reset();
    config = _MemoryConfigUtil();
    final sync = DbcSyncUtil();
    final registry = _EmptyRegistry();

    GetIt.instance.registerSingleton<ConfigUtil>(config);
    GetIt.instance.registerSingleton<SystemFontService>(
      _FakeSystemFontService(const [
        SystemFont(family: 'Inter', displayName: 'Inter'),
        SystemFont(family: 'PingFang SC', displayName: '苹方-简'),
      ]),
    );
    GetIt.instance.registerSingleton(
      AgentProviderStateViewModel(useCase: AgentProviderConfigUseCase(config)),
    );
    GetIt.instance.registerSingleton(LocaleQuerySettings());
    stateVm = FoxyStateViewModel();
    GetIt.instance.registerSingleton(stateVm);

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
    GetIt.instance.registerSingleton(SetupStatusViewModel(configUtil: config));
    GetIt.instance.registerSingleton(UpdateViewModel());
  });

  tearDown(() async {
    importVm.dispose();
    exportVm.dispose();
    mpqVm.dispose();
    combinedVm.dispose();
    iconVm.dispose();
    await GetIt.instance.reset();
  });

  testWidgets('Appearance section switches and persists theme mode', (
    tester,
  ) async {
    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'SettingRoute',
          path: '/',
          builder: (_, _) => const Scaffold(
            body: SettingPage(initialSection: SettingSection.appearance),
          ),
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

    expect(find.text('外观模式'), findsOneWidget);
    expect(find.text('跟随系统'), findsOneWidget);
    expect(find.text('浅色'), findsOneWidget);
    expect(find.text('深色'), findsOneWidget);

    await tester.tap(find.text('深色'));
    await tester.pumpAndSettle();
    expect(stateVm.themeMode.value, FoxyThemeMode.dark);
    expect(config.data['theme_mode'], 'dark');

    await tester.tap(find.text('浅色'));
    await tester.pumpAndSettle();
    expect(stateVm.themeMode.value, FoxyThemeMode.light);
    expect(config.data['theme_mode'], 'light');

    await tester.tap(find.text('跟随系统'));
    await tester.pumpAndSettle();
    expect(stateVm.themeMode.value, FoxyThemeMode.system);
    expect(config.data['theme_mode'], 'system');
  });

  testWidgets('Appearance section switches and persists theme preset', (
    tester,
  ) async {
    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'SettingRoute',
          path: '/',
          builder: (_, _) => const Scaffold(
            body: SettingPage(initialSection: SettingSection.appearance),
          ),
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

    expect(find.text('配色方案'), findsOneWidget);
    expect(find.text('狐橙暖石'), findsOneWidget);
    expect(find.text('暴风城'), findsOneWidget);
    expect(find.text('奥格瑞玛'), findsOneWidget);
    expect(find.text('翡翠梦境'), findsOneWidget);
    expect(find.text('达拉然'), findsOneWidget);

    await tester.tap(find.text('暴风城'));
    await tester.pumpAndSettle();
    expect(stateVm.themePreset.value, FoxyThemePreset.stormwind);
    expect(config.data['theme_preset'], 'stormwind');

    await tester.tap(find.text('翡翠梦境'));
    await tester.pumpAndSettle();
    expect(stateVm.themePreset.value, FoxyThemePreset.emerald);
    expect(config.data['theme_preset'], 'emerald');

    await tester.tap(find.text('狐橙暖石'));
    await tester.pumpAndSettle();
    expect(stateVm.themePreset.value, FoxyThemePreset.foxy);
    expect(config.data['theme_preset'], 'foxy');

    // Persistence failure rolls back the optimistic preset change.
    config.throwOnUpdate = true;
    await tester.tap(find.text('达拉然'));
    await tester.pumpAndSettle();
    expect(stateVm.themePreset.value, FoxyThemePreset.foxy);
    expect(config.data['theme_preset'], 'foxy');
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Switching theme preset keeps card and button text geometry and font styles stable',
    (tester) async {
      stateVm.setFontFamily('Inter');
      final router = RootStackRouter.build(
        routes: [
          NamedRouteDef(
            name: 'SettingRoute',
            path: '/',
            builder: (_, _) => const Scaffold(
              body: SettingPage(initialSection: SettingSection.appearance),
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
        SignalBuilder(
          builder: (_) {
            final preset = stateVm.themePreset.value;
            final font = stateVm.fontFamily.value;
            return ShadApp.router(
              routerConfig: router.config(),
              theme: FoxyTheme.light(preset: preset, fontFamily: font),
              darkTheme: FoxyTheme.dark(preset: preset, fontFamily: font),
              themeMode: FoxyTheme.toThemeMode(stateVm.themeMode.value),
              materialThemeBuilder: (context, base) =>
                  FoxyTheme.materialTheme(context, base, preset: preset),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      const trackedLabels = ['跟随系统', '狐橙暖石', '暴风城', '选择'];

      Map<String, (Offset, Size, String?, double?, FontWeight?, double?)>
      capture() {
        return {
          for (final label in trackedLabels)
            label: () {
              final ro = tester.renderObject<RenderParagraph>(find.text(label));
              final style = ro.text.style;
              return (
                ro.localToGlobal(Offset.zero),
                ro.size,
                style?.fontFamily,
                style?.fontSize,
                style?.fontWeight,
                style?.height,
              );
            }(),
        };
      }

      final before = capture();
      await tester.tap(find.text('暴风城'));

      for (final step in const [0, 40, 40, 40, 40, 40, 100]) {
        await tester.pump(Duration(milliseconds: step));
        final current = capture();
        for (final label in trackedLabels) {
          expect(
            current[label],
            before[label],
            reason: '$label shifted geometry or font style during transition',
          );
        }
      }
    },
  );

  testWidgets(
    'Appearance section opens FontFamilyPickerDialog, previews, switches, and persists font family',
    (tester) async {
      final router = RootStackRouter.build(
        routes: [
          NamedRouteDef(
            name: 'SettingRoute',
            path: '/',
            builder: (_, _) => const Scaffold(
              body: SettingPage(initialSection: SettingSection.appearance),
            ),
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

      expect(find.text('界面字体'), findsOneWidget);
      expect(find.text('默认字体'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '选择'));
      await tester.pumpAndSettle();

      expect(find.text('选择界面字体'), findsOneWidget);
      expect(find.byType(FontFamilyPickerDialog), findsOneWidget);

      await tester.enterText(find.byType(EditableText), 'pingfang');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();

      expect(find.text('苹方-简'), findsOneWidget);
      expect(find.text('Inter'), findsNothing);
      final previewText = tester.widget<Text>(
        find.text(FontFamilyPickerDialog.previewSample),
      );
      expect(previewText.style?.fontFamily, 'PingFang SC');
      expect(previewText.style?.fontFamilyFallback, isNotEmpty);

      await tester.tap(find.text('苹方-简'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      expect(stateVm.fontFamily.value, 'PingFang SC');
      expect(config.data['font_family'], 'PingFang SC');
      expect(find.text('苹方-简'), findsOneWidget);

      // Reopen and cancel without modifying the current font.
      await tester.tap(find.widgetWithText(ShadButton, '选择'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Inter'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(stateVm.fontFamily.value, 'PingFang SC');

      // Reopen and double-click Default Font to restore default.
      await tester.tap(find.widgetWithText(ShadButton, '选择'));
      await tester.pumpAndSettle();
      final previews = tester
          .widgetList<Text>(find.text(FontFamilyPickerDialog.previewSample))
          .toList();
      expect(previews.first.style?.fontFamily, FoxyTheme.defaultFontFamily);
      await tester.tap(find.text('默认字体'));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(find.text('默认字体'));
      await tester.pumpAndSettle();

      expect(stateVm.fontFamily.value, isNull);
      expect(config.data['font_family'], isNull);
    },
  );

  testWidgets('Font selector handles uninstalled saved font gracefully', (
    tester,
  ) async {
    stateVm.setFontFamily('Missing Custom Font');
    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'SettingRoute',
          path: '/',
          builder: (_, _) => const Scaffold(
            body: SettingPage(initialSection: SettingSection.appearance),
          ),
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

    expect(find.text('Missing Custom Font（未安装）'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Updating initialSection from data to appearance loads fonts without build-phase setState error',
    (tester) async {
      final section = ValueNotifier(SettingSection.data);
      addTearDown(section.dispose);
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: ValueListenableBuilder<SettingSection>(
              valueListenable: section,
              builder: (_, current, _) => SettingPage(initialSection: current),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      section.value = SettingSection.appearance;
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('界面字体'), findsOneWidget);
      expect(find.text('默认字体'), findsOneWidget);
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

class _EmptyRegistry implements DbcExportRegistry {
  @override
  bool contains(String tableName) => false;

  @override
  Future<DbcExportCountResult> countRows(String tableName) async =>
      const DbcExportCountResult.success(0);

  @override
  Future<List<Map<String, dynamic>>> loadRows(String tableName) async => [];
}

class _FakeSystemFontService extends SystemFontService {
  final List<SystemFont> fonts;

  _FakeSystemFontService(this.fonts);

  @override
  Future<List<SystemFont>> listFonts({bool forceRefresh = false}) async {
    return fonts;
  }
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data = {};
  var throwOnUpdate = false;

  @override
  Future<Map<String, dynamic>> load() async => Map.of(data);

  @override
  Future<void> update(Map<String, dynamic> values) async {
    if (throwOnUpdate) {
      throw StateError('Disk full');
    }
    data.addAll(values);
  }
}
