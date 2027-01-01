import 'dart:io';
import 'dart:ui' show PointerDeviceKind;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/setting_section.dart';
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
import 'package:foxy/feature/shell/page/setting/font_family_picker_dialog.dart';
import 'package:foxy/feature/shell/page/setting/setting_language_mode_selector.dart';
import 'package:foxy/feature/shell/page/setting/setting_page.dart';
import 'package:foxy/feature/shell/page/setting/setting_section_card.dart';
import 'package:foxy/feature/shell/page/setting/setting_theme_controls.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/platform/system_font_service.dart';
import 'package:foxy/shared/state/foxy_language_mode.dart';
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
    final repository = FakeDbcExportRepository(defaultCount: 0);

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
    importVm.dispose();
    exportVm.dispose();
    mpqVm.dispose();
    combinedVm.dispose();
    iconVm.dispose();
    await GetIt.instance.reset();
  });

  Future<void> pumpAppearance(WidgetTester tester) async {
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
  }

  testWidgets('Settings titles align above the navigation and content', (
    tester,
  ) async {
    await pumpAppearance(tester);
    const headerHeight = FoxyTheme.buttonSizeMd + 2 * FoxyTheme.spacingLg;
    final titles = find.byType(FoxyHeader);
    expect(titles, findsNWidgets(2));
    expect(tester.getCenter(titles.first).dy, headerHeight / 2);
    expect(tester.getCenter(titles.last).dy, headerHeight / 2);
    expect(tester.getTopLeft(find.byType(SettingGroup).first).dy, headerHeight);
  });

  testWidgets('open settings groups follow the selected edition', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final language = ValueNotifier(FoxyTexts.english);
    addTearDown(language.dispose);
    await tester.pumpWidget(
      ValueListenableBuilder(
        valueListenable: language,
        builder: (_, texts, child) =>
            FoxyTextScope(texts: texts, child: child!),
        child: ShadApp(
          home: const Scaffold(
            body: SettingPage(initialSection: SettingSection.environment),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Directories'), findsOneWidget);
    expect(find.text('Game environment'), findsWidgets);
    expect(find.text('Client directory'), findsOneWidget);
    expect(find.text('Server directory'), findsOneWidget);
    for (final section in SettingSection.values) {
      final title = FoxyTexts.english.resolve(section.label);
      await tester.tap(find.text(title).first);
      await tester.pumpAndSettle();
      final untranslated = tester
          .widgetList<Text>(
            find.descendant(
              of: find.byType(SettingPage),
              matching: find.byType(Text),
            ),
          )
          .map((text) => text.data ?? '')
          .where(
            (text) =>
                text != FoxyTexts.english.language.officialZh &&
                RegExp(r'[一-鿿]').hasMatch(text),
          );
      expect(untranslated, isEmpty, reason: title);
      expect(find.text(title), findsNWidgets(2));
    }
    await tester.tap(find.text('Game environment'));
    await tester.pumpAndSettle();
    language.value = FoxyTexts.chinese;
    await tester.pumpAndSettle();
    expect(find.text('目录设置'), findsOneWidget);
  });

  testWidgets(
    'Appearance allows choosing a language independently of game locales',
    (tester) async {
      await pumpAppearance(tester);
      final selector = find.byType(SettingLanguageModeSelector);
      await tester.ensureVisible(selector);
      await tester.tap(
        find.descendant(of: selector, matching: find.text('English')),
      );
      await tester.pumpAndSettle();
      expect(stateVm.interfaceLanguage.value, FoxyLanguageMode.en);
      expect(config.data['interface_language'], 'en-US');
      expect(stateVm.interfaceLanguage.value.resolve('zh').common.save, 'Save');
      expect(stateVm.localeEnabled.value, isFalse);

      await tester.tap(
        find.descendant(of: selector, matching: find.text('简体中文')),
      );
      await tester.pumpAndSettle();
      expect(stateVm.interfaceLanguage.value, FoxyLanguageMode.zh);
      expect(config.data['interface_language'], 'zh-CN');

      await tester.tap(
        find.descendant(of: selector, matching: find.text('跟随系统')),
      );
      await tester.pumpAndSettle();
      expect(stateVm.interfaceLanguage.value, FoxyLanguageMode.system);
      expect(config.data['interface_language'], 'system');
    },
  );

  testWidgets('Appearance section switches and persists theme mode', (
    tester,
  ) async {
    await pumpAppearance(tester);
    final selector = find.byType(SettingThemeModeSelector);
    await tester.tap(find.descendant(of: selector, matching: find.text('深色')));
    await tester.pumpAndSettle();
    expect(stateVm.themeMode.value, FoxyThemeMode.dark);
    expect(config.data['theme_mode'], 'dark');

    await tester.tap(find.descendant(of: selector, matching: find.text('浅色')));
    await tester.pumpAndSettle();
    expect(stateVm.themeMode.value, FoxyThemeMode.light);
    expect(config.data['theme_mode'], 'light');

    await tester.tap(
      find.descendant(of: selector, matching: find.text('跟随系统')),
    );
    await tester.pumpAndSettle();
    expect(stateVm.themeMode.value, FoxyThemeMode.system);
    expect(config.data['theme_mode'], 'system');
  });

  testWidgets('Appearance section switches and persists theme preset', (
    tester,
  ) async {
    await pumpAppearance(tester);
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
    'Appearance section opens FontFamilyPickerDialog, previews, switches, and persists font family',
    (tester) async {
      await pumpAppearance(tester);
      await tester.tap(find.widgetWithText(ShadButton, '选择'));
      await tester.pumpAndSettle();

      expect(find.byType(FontFamilyPickerDialog), findsOneWidget);

      await tester.enterText(find.byType(EditableText), 'pingfang');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();

      expect(find.text('苹方-简'), findsOneWidget);
      expect(find.text('Inter'), findsNothing);
      final previewText = tester.widget<Text>(
        find.text(
          FoxyTexts.chinese.resolve(FontFamilyPickerDialog.previewSample),
        ),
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
          .widgetList<Text>(
            find.text(
              FoxyTexts.chinese.resolve(FontFamilyPickerDialog.previewSample),
            ),
          )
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
    await pumpAppearance(tester);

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
      expect(find.text('默认字体'), findsOneWidget);
    },
  );

  testWidgets(
    'SettingThemePresetSelector supports keyboard Tab, focus border, single activation, and disabled skipping',
    (tester) async {
      final selected = <FoxyThemePreset>[];
      var current = FoxyThemePreset.foxy;

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) => SettingThemePresetSelector(
                value: current,
                enabled: true,
                onChanged: (preset) {
                  selected.add(preset);
                  setState(() => current = preset);
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tab onto the first preset card, then second, and activate with Space.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      final secondCardContainer = tester.widget<Container>(
        find
            .ancestor(
              of: find.text(
                FoxyTexts.chinese.resolve(
                  FoxyUiDefaultMessages.themePresetStormwind,
                ),
              ),
              matching: find.byWidgetPredicate(
                (w) => w is Container && w.foregroundDecoration != null,
              ),
            )
            .first,
      );
      expect(secondCardContainer.foregroundDecoration, isNotNull);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(selected, [FoxyThemePreset.values[1]]);

      // When disabled, preset cards skip Tab focus and ignore keyboard activation.
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: Column(
              children: [
                SettingThemePresetSelector(
                  value: current,
                  enabled: false,
                  onChanged: selected.add,
                ),
                ShadButton(onPressed: () {}, child: const Text('后续按钮')),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(Focus.of(tester.element(find.text('后续按钮'))).hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(selected.length, 1);
    },
  );

  testWidgets(
    'SettingPage section tiles support keyboard focus and Enter/Space switching',
    (tester) async {
      await pumpAppearance(tester);

      // Focus the first setting section tile and Tab to the second section.
      final firstSectionFinder = find.ancestor(
        of: find.text(
          FoxyTexts.chinese.resolve(SettingSection.values.first.label),
        ),
        matching: find.byType(FocusableActionDetector),
      );
      Focus.of(
        tester.element(
          find.descendant(
            of: firstSectionFinder.first,
            matching: find.byType(GestureDetector),
          ),
        ),
      ).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      final secondSection = SettingSection.values[1];
      final focusedTile = find.ancestor(
        of: find.text(FoxyTexts.chinese.resolve(secondSection.label)),
        matching: find.byWidgetPredicate(
          (w) => w is Container && w.foregroundDecoration != null,
        ),
      );
      expect(focusedTile, findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(
        find.text(FoxyTexts.chinese.resolve(secondSection.label)),
        findsWidgets,
      );
    },
  );

  testWidgets('Disabled theme preset card shows forbidden cursor on hover', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: Center(
            child: SettingThemePresetSelector(
              value: FoxyThemePreset.foxy,
              enabled: false,
              onChanged: (_) {},
            ),
          ),
        ),
      ),
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(
      tester.getCenter(
        find.text(
          FoxyTexts.chinese.resolve(FoxyUiDefaultMessages.themePresetFoxy),
        ),
      ),
    );
    await tester.pump();

    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.forbidden,
    );
  });
}

class _CombinedExportUseCase extends CombinedExportUseCase {
  _CombinedExportUseCase() : super.protected();

  @override
  bool get isRunning => false;

  @override
  Future<List<DbcExportTable>> loadTables() async => [];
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
