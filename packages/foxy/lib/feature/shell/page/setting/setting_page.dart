import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/setting_entry.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/agent/page/agent_provider_dialog.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/data_sync/page/combined_export_dialog.dart';
import 'package:foxy/feature/data_sync/page/dbc_export_dialog.dart';
import 'package:foxy/feature/data_sync/page/dbc_import_dialog.dart';
import 'package:foxy/feature/data_sync/page/icon_extract_dialog.dart';
import 'package:foxy/feature/data_sync/page/mpq_export_dialog.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/feature/shell/page/component/directory_setting_row.dart';
import 'package:foxy/feature/shell/page/component/update_dialog.dart';
import 'package:foxy/feature/shell/page/setting/font_family_picker_dialog.dart';
import 'package:foxy/feature/shell/page/setting/setting_section_card.dart';
import 'package:foxy/feature/shell/page/setting/setting_theme_controls.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/platform/system_font_service.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class SettingPage extends StatefulWidget {
  final SettingSection initialSection;

  const SettingPage({
    super.key,
    this.initialSection = SettingSection.appearance,
  });

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  static const _contentMaxWidth = 760.0;

  final stateViewModel = GetIt.instance.get<FoxyStateViewModel>();
  final SystemFontService _systemFontService =
      GetIt.instance.isRegistered<SystemFontService>()
      ? GetIt.instance.get<SystemFontService>()
      : SystemFontService();
  late SettingSection _section = widget.initialSection;
  bool _disconnecting = false;
  bool _editingAgentProvider = false;
  bool _fontsLoaded = false;
  bool _fontsLoadFailed = false;
  Future<void>? _fontsLoadFuture;
  bool _loadingFonts = false;
  bool _savingAutoUpdateCheck = false;
  bool _savingDbcReminder = false;
  bool _savingFontFamily = false;
  bool _savingLocale = false;
  bool _savingThemeMode = false;
  bool _savingThemePreset = false;
  bool _savingUpdateChannel = false;
  List<SystemFont> _systemFonts = const [];
  final agentProviderState = GetIt.instance.get<AgentProviderStateViewModel>();
  final setupViewModel = GetIt.instance.get<SetupStatusViewModel>();
  final importViewModel = GetIt.instance.get<DbcImportWorkflowViewModel>();
  final exportViewModel = GetIt.instance.get<DbcExportWorkflowViewModel>();
  final mpqViewModel = GetIt.instance.get<MpqExportWorkflowViewModel>();
  final combinedViewModel = GetIt.instance
      .get<CombinedExportWorkflowViewModel>();
  final iconViewModel = GetIt.instance.get<IconExtractWorkflowViewModel>();
  final updateViewModel = GetIt.instance.get<UpdateViewModel>();

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: colors.card,
          child: SizedBox(
            width: 240,
            child: Padding(
              padding: const EdgeInsets.all(FoxyTheme.spacingMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxyTheme.spacingXs,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingXs,
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingMd,
                    ),
                    child: FoxyHeader('设置'),
                  ),
                  ...SettingSection.values.map(_buildSectionButton),
                ],
              ),
            ),
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: SingleChildScrollView(
            key: ValueKey(_section),
            padding: const EdgeInsets.fromLTRB(
              FoxyTheme.spacingXl,
              FoxyTheme.spacingLg,
              FoxyTheme.spacingXl,
              FoxyTheme.spacingXl,
            ),
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _contentMaxWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: FoxyTheme.spacingLg,
                  children: [
                    FoxyHeader(_section.label),
                    switch (_section) {
                      SettingSection.environment => _buildEnvironmentSection(),
                      SettingSection.data => _buildDataSection(),
                      SettingSection.appearance => _buildAppearanceSection(),
                      SettingSection.preferences => _buildPreferencesSection(),
                      SettingSection.about => _buildUpdateSection(),
                    },
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void didUpdateWidget(covariant SettingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSection != oldWidget.initialSection) {
      _section = widget.initialSection;
      if (_section == SettingSection.appearance) {
        _ensureFontsLoaded(inLifecycle: true);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    setupViewModel.prepare();
    updateViewModel.prepare();
    if (_section == SettingSection.appearance) {
      _ensureFontsLoaded(inLifecycle: true);
    }
  }

  Widget _buildAppearanceSection() {
    return SettingGroup(
      children: [
        SignalBuilder(
          builder: (_) => SettingItem(
            title: SettingEntry.themeMode.title,
            description: '选择界面深浅外观，或跟随系统设置自动切换。',
            trailing: SettingThemeModeSelector(
              value: stateViewModel.themeMode.value,
              enabled: !_savingThemeMode,
              onChanged: _setThemeMode,
            ),
          ),
        ),
        SignalBuilder(
          builder: (_) => SettingItem(
            title: SettingEntry.themePreset.title,
            description: '选择艾泽拉斯风格配色主题，与明暗模式自由组合并立即生效。',
            content: SettingThemePresetSelector(
              value: stateViewModel.themePreset.value,
              enabled: !_savingThemePreset,
              onChanged: _setThemePreset,
            ),
          ),
        ),
        SignalBuilder(
          builder: (_) {
            final colors = FoxyTheme.colorsOf(context);
            final label = FontFamilyPickerDialog.labelFor(
              stateViewModel.fontFamily.value,
              _systemFonts,
              loading: _loadingFonts || _fontsLoadFailed,
            );
            return SettingItem(
              title: SettingEntry.fontFamily.title,
              description: '搜索并切换为本机已安装字体，选择后立即生效。',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: FoxyTheme.spacingSm,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 240),
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeSmall,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ),
                  ShadButton.outline(
                    size: ShadButtonSize.sm,
                    enabled: !_savingFontFamily,
                    onPressed: _showFontFamilyPicker,
                    child: const Text('选择'),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildDatabaseSection() {
    return SignalBuilder(
      builder: (_) {
        // Read every workflow before combining so SignalBuilder keeps tracking
        // all five workflows while any one is busy.
        final importBusy = importViewModel.isRunning;
        final exportBusy = exportViewModel.isRunning;
        final mpqBusy = mpqViewModel.isRunning;
        final combinedBusy = combinedViewModel.isRunning;
        final iconBusy = iconViewModel.isRunning;
        final busy =
            importBusy || exportBusy || mpqBusy || combinedBusy || iconBusy;
        final config = Database.instance.config;
        final summary = config == null
            ? '尚未连接数据库'
            : '${config.username}@${config.host}:${config.port} / ${config.database}'
                  '${config.useSsl ? ' · SSL' : ''}';
        return SettingGroup(
          title: '数据库',
          children: [
            SettingItem(
              title: SettingEntry.databaseConnection.title,
              description: summary,
              trailing: ShadButton.outline(
                size: ShadButtonSize.sm,
                enabled: !busy && !_disconnecting,
                onPressed: _disconnectDatabase,
                child: Text(SettingEntry.databaseConnection.actionLabel),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDataSection() {
    return SignalBuilder(
      builder: (_) {
        // Read every workflow before combining the values so SignalBuilder
        // continues tracking all four workflows while one is busy.
        final importBusy = importViewModel.isRunning;
        final exportBusy = exportViewModel.isRunning;
        final mpqBusy = mpqViewModel.isRunning;
        final combinedBusy = combinedViewModel.isRunning;
        final busy = importBusy || exportBusy || mpqBusy || combinedBusy;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxyTheme.spacingLg,
          children: [
            SettingGroup(
              title: '快捷导出',
              children: [
                SettingItem(
                  title: SettingEntry.combinedExport.title,
                  description: '读取一次数据库，生成服务端 DBC 文件和客户端 MPQ 补丁。',
                  trailing: ShadButton(
                    size: ShadButtonSize.sm,
                    enabled: !busy,
                    onPressed: _showCombinedExportDialog,
                    child: Text(SettingEntry.combinedExport.actionLabel),
                  ),
                ),
              ],
            ),
            SettingGroup(
              title: '单独导入或导出',
              children: [
                SettingItem(
                  title: SettingEntry.dbcImport.title,
                  description: '从服务端目录读取 DBC 文件，覆盖 Foxy 数据库中的对应表。',
                  trailing: ShadButton.outline(
                    size: ShadButtonSize.sm,
                    enabled: !busy,
                    onPressed: _showImportDialog,
                    child: Text(SettingEntry.dbcImport.actionLabel),
                  ),
                ),
                SettingItem(
                  title: SettingEntry.dbcExport.title,
                  description: '将选中的数据库表导出到服务端 DBC 目录。',
                  trailing: ShadButton.outline(
                    size: ShadButtonSize.sm,
                    enabled: !busy,
                    onPressed: _showExportDialog,
                    child: Text(SettingEntry.dbcExport.actionLabel),
                  ),
                ),
                SettingItem(
                  title: SettingEntry.mpqExport.title,
                  description: '将选中的 DBC 表打包到客户端 MPQ 归档目录。',
                  trailing: ShadButton.outline(
                    size: ShadButtonSize.sm,
                    enabled: !busy,
                    onPressed: _showMpqExportDialog,
                    child: Text(SettingEntry.mpqExport.actionLabel),
                  ),
                ),
              ],
            ),
            SettingGroup(
              title: '导入提醒',
              children: [
                SignalBuilder(
                  builder: (_) => SettingItem(
                    title: SettingEntry.dbcReminder.title,
                    description: '启动时如检测到从未导入的 DBC 表，弹出提醒。',
                    trailing: ShadSwitch(
                      value: stateViewModel.dbcReminderEnabled.value,
                      enabled: !_savingDbcReminder,
                      onChanged: _setDbcReminderEnabled,
                    ),
                  ),
                ),
              ],
            ),
            _buildIconSection(),
          ],
        );
      },
    );
  }

  Widget _buildEnvironmentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingLg,
      children: [
        _buildDatabaseSection(),
        SettingGroup(
          title: DirectoryConfigTarget.groupLabel,
          children: [
            DirectorySettingRow(
              vm: setupViewModel,
              target: DirectoryConfigTarget.clientDir,
            ),
            DirectorySettingRow(
              vm: setupViewModel,
              target: DirectoryConfigTarget.serverDir,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIconSection() {
    return SignalBuilder(
      builder: (_) => SettingGroup(
        title: '游戏图标',
        children: [
          SettingItem(
            title: SettingEntry.iconExtract.title,
            description: '从客户端 MPQ 归档提取图标，用于游戏数据列表。',
            trailing: ShadButton.outline(
              size: ShadButtonSize.sm,
              enabled: !iconViewModel.isRunning,
              onPressed: _showIconExtractDialog,
              child: Text(SettingEntry.iconExtract.actionLabel),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingLg,
      children: [
        SettingGroup(
          title: '数据编辑',
          children: [
            SignalBuilder(
              builder: (_) {
                final hasLocaleTables = stateViewModel.hasLocaleTables.value;
                return SettingItem(
                  title: SettingEntry.localeTables.title,
                  description: hasLocaleTables
                      ? '优先显示本地化表中的文本，下次查询生效。'
                      : '当前数据库未检测到本地化表。',
                  trailing: ShadSwitch(
                    value: stateViewModel.localeEnabled.value,
                    enabled: hasLocaleTables && !_savingLocale,
                    onChanged: _setLocaleEnabled,
                  ),
                );
              },
            ),
          ],
        ),
        SettingGroup(
          title: '博学者助手',
          children: [
            SettingItem(
              title: SettingEntry.aiModel.title,
              description: '设置模型服务商的 Base URL、模型名称和 API Key。',
              trailing: ShadButton.outline(
                size: ShadButtonSize.sm,
                enabled: !_editingAgentProvider,
                onPressed: _showAgentProviderDialog,
                child: Text(SettingEntry.aiModel.actionLabel),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionButton(SettingSection section) {
    return _SettingSectionTile(
      label: section.label,
      selected: section == _section,
      onTap: () {
        setState(() => _section = section);
        if (section == SettingSection.appearance) {
          _ensureFontsLoaded();
        }
      },
    );
  }

  Widget _buildUpdateSection() {
    return SettingGroup(
      children: [
        SignalBuilder(
          builder: (_) {
            final version = updateViewModel.currentVersion.value;
            return SettingItem(
              title: SettingEntry.appUpdates.title,
              description: version == null ? '应用更新' : '当前版本 $version',
              trailing: ShadButton.outline(
                size: ShadButtonSize.sm,
                enabled:
                    !_savingUpdateChannel && !updateViewModel.checking.value,
                onPressed: () {
                  updateViewModel.checkManually();
                  _showUpdateDialog();
                },
                child: Text(SettingEntry.appUpdates.actionLabel),
              ),
            );
          },
        ),
        SignalBuilder(
          builder: (_) => SettingItem(
            title: SettingEntry.updateChannel.title,
            description: '下次检查更新时使用所选渠道。两个渠道的 DBC、收藏和活动日志独立保存，世界库仍共享。',
            trailing: FoxySegmentedControl<ReleaseChannel>(
              value: stateViewModel.updateChannel.value,
              enabled:
                  !_savingUpdateChannel &&
                  !updateViewModel.checking.value &&
                  updateViewModel.downloadProgress.value == null &&
                  !updateViewModel.restarting.value,
              options: const [
                FoxySegmentedOption(value: ReleaseChannel.stable, label: '稳定版'),
                FoxySegmentedOption(
                  value: ReleaseChannel.nightly,
                  label: 'Nightly',
                ),
              ],
              onChanged: _setUpdateChannel,
            ),
          ),
        ),
        SignalBuilder(
          builder: (_) => SettingItem(
            title: SettingEntry.autoUpdateCheck.title,
            description: '启动后在后台静默检查新版本，每 24 小时最多一次；关闭后仍可手动检查更新。',
            trailing: ShadSwitch(
              value: stateViewModel.autoUpdateCheckEnabled.value,
              enabled: !_savingAutoUpdateCheck,
              onChanged: _setAutoUpdateCheckEnabled,
            ),
          ),
        ),
        SettingItem(
          title: SettingEntry.changelog.title,
          description: '在 GitHub 查看各版本的发布说明与变更记录。',
          trailing: ShadButton.outline(
            size: ShadButtonSize.sm,
            onPressed: _openChangelog,
            trailing: const Icon(
              LucideIcons.externalLink,
              size: FoxyTheme.iconSizeSm,
            ),
            child: Text(SettingEntry.changelog.actionLabel),
          ),
        ),
        SettingItem(
          title: SettingEntry.projectPage.title,
          description: '在 GitHub 查看项目文档、源码和问题反馈。',
          trailing: ShadButton.outline(
            size: ShadButtonSize.sm,
            onPressed: _openProjectPage,
            trailing: const Icon(
              LucideIcons.externalLink,
              size: FoxyTheme.iconSizeSm,
            ),
            child: Text(SettingEntry.projectPage.actionLabel),
          ),
        ),
      ],
    );
  }

  Future<void> _disconnectDatabase() async {
    if (_disconnecting) return;
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: '退出当前连接',
      description: '退出后将关闭当前数据库连接并返回连接页面，以便切换其他数据库。',
      confirmText: '退出连接',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    if (importViewModel.isRunning ||
        exportViewModel.isRunning ||
        mpqViewModel.isRunning ||
        combinedViewModel.isRunning ||
        iconViewModel.isRunning) {
      return;
    }

    setState(() => _disconnecting = true);
    try {
      final getIt = GetIt.instance;
      if (getIt.checkLazySingletonInstanceExists<IntegrityCheckViewModel>()) {
        getIt.get<IntegrityCheckViewModel>().cancelScan();
      }
      await Database.instance.close();
      await getIt.resetLazySingleton<IntegrityCheckViewModel>();
      if (getIt.isRegistered<GlobalEntitySearchUseCase>() &&
          getIt.checkLazySingletonInstanceExists<GlobalEntitySearchUseCase>()) {
        getIt.get<GlobalEntitySearchUseCase>().resetCache();
      }
      stateViewModel.dispose();
      if (GetIt.instance.isRegistered<FeatureStateViewModel>()) {
        GetIt.instance.get<FeatureStateViewModel>().dispose();
      }
      if (GetIt.instance.isRegistered<RouterFacade>()) {
        GetIt.instance.get<RouterFacade>().reset();
      }
      if (!mounted) return;
      await AutoRouter.of(context).root.replaceAll([const BootstrapRoute()]);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('退出连接失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _disconnecting = false);
    }
  }

  Future<void> _ensureFontsLoaded({bool inLifecycle = false}) {
    if (_fontsLoaded) return Future.value();
    final existing = _fontsLoadFuture;
    if (existing != null) return existing;
    final future = _fetchSystemFonts(inLifecycle: inLifecycle);
    _fontsLoadFuture = future;
    return future;
  }

  Future<void> _fetchSystemFonts({bool inLifecycle = false}) async {
    if (inLifecycle) {
      _loadingFonts = true;
    } else {
      setState(() => _loadingFonts = true);
    }
    try {
      final fonts = await _systemFontService.listFonts();
      if (!mounted) return;
      setState(() {
        _systemFonts = fonts;
        _fontsLoaded = true;
        _fontsLoadFailed = false;
      });
    } catch (_) {
      // Leave the selector usable with default font even if listing fails.
      if (mounted) {
        setState(() => _fontsLoadFailed = true);
      }
    } finally {
      _fontsLoadFuture = null;
      if (mounted) setState(() => _loadingFonts = false);
    }
  }

  Future<List<SystemFont>> _loadSystemFonts() async {
    await _ensureFontsLoaded();
    return _systemFonts;
  }

  Future<void> _openChangelog() {
    return _openExternalUrl(
      Uri.parse(
        stateViewModel.updateChannel.value == ReleaseChannel.nightly
            ? 'https://github.com/CalsRanna/foxy/releases/tag/nightly'
            : 'https://github.com/CalsRanna/foxy/releases',
      ),
      '无法打开更新日志',
    );
  }

  Future<void> _openExternalUrl(Uri uri, String errorMessage) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      DialogUtil.instance.error(errorMessage);
    }
  }

  Future<void> _openProjectPage() {
    return _openExternalUrl(
      Uri.parse('https://github.com/CalsRanna/foxy'),
      '无法打开项目主页',
    );
  }

  Future<void> _setAutoUpdateCheckEnabled(bool enabled) async {
    final previous = stateViewModel.autoUpdateCheckEnabled.value;
    if (enabled == previous) return;
    stateViewModel.setAutoUpdateCheckEnabled(enabled);
    setState(() => _savingAutoUpdateCheck = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.autoUpdateCheckConfigKey: enabled,
      });
    } catch (error) {
      stateViewModel.setAutoUpdateCheckEnabled(previous);
      if (!mounted) return;
      DialogUtil.instance.error('保存更新设置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingAutoUpdateCheck = false);
    }
  }

  Future<void> _setDbcReminderEnabled(bool enabled) async {
    final previous = stateViewModel.dbcReminderEnabled.value;
    if (enabled == previous) return;
    stateViewModel.setDbcReminderEnabled(enabled);
    setState(() => _savingDbcReminder = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.dbcReminderConfigKey: enabled,
      });
    } catch (error) {
      stateViewModel.setDbcReminderEnabled(previous);
      if (!mounted) return;
      DialogUtil.instance.error('保存提醒设置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingDbcReminder = false);
    }
  }

  Future<void> _setFontFamily(String? family) async {
    final normalized = FoxyStateViewModel.parseFontFamily(family);
    final previous = stateViewModel.fontFamily.value;
    if (normalized == previous) return;
    stateViewModel.setFontFamily(normalized);
    setState(() => _savingFontFamily = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.fontFamilyConfigKey: normalized,
      });
    } catch (error) {
      stateViewModel.setFontFamily(previous);
      if (!mounted) return;
      DialogUtil.instance.error('保存字体设置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingFontFamily = false);
    }
  }

  Future<void> _setLocaleEnabled(bool enabled) async {
    setState(() => _savingLocale = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        'locale_enabled': enabled,
      });
      stateViewModel.setLocaleSettings(
        hasLocaleTables: stateViewModel.hasLocaleTables.value,
        localeEnabled: enabled,
      );
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存本地化设置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingLocale = false);
    }
  }

  Future<void> _setThemeMode(FoxyThemeMode mode) async {
    final previous = stateViewModel.themeMode.value;
    if (mode == previous) return;
    stateViewModel.setThemeMode(mode);
    setState(() => _savingThemeMode = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.themeModeConfigKey: mode.configValue,
      });
    } catch (error) {
      stateViewModel.setThemeMode(previous);
      if (!mounted) return;
      DialogUtil.instance.error('保存主题设置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingThemeMode = false);
    }
  }

  Future<void> _setThemePreset(FoxyThemePreset preset) async {
    final previous = stateViewModel.themePreset.value;
    if (preset == previous) return;
    stateViewModel.setThemePreset(preset);
    setState(() => _savingThemePreset = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.themePresetConfigKey: preset.configValue,
      });
    } catch (error) {
      stateViewModel.setThemePreset(previous);
      if (!mounted) return;
      DialogUtil.instance.error('保存配色设置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingThemePreset = false);
    }
  }

  Future<void> _setUpdateChannel(ReleaseChannel channel) async {
    if (_savingUpdateChannel ||
        updateViewModel.checking.value ||
        channel == stateViewModel.updateChannel.value) {
      return;
    }
    final nightly = channel == ReleaseChannel.nightly;
    final label = nightly ? 'Nightly' : '稳定版';
    final warning = nightly && ReleaseChannel.installed != channel
        ? '\n\nNightly 可能不稳定。首次连接会初始化独立的 foxy_nightly 数据库，需重新导入 DBC。'
              '对同一世界库的编辑会影响稳定版，请先备份数据。'
        : '';
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: '将更新渠道切换为「$label」？',
      description: '仅在本地保存选择，不会立即检查更新或更改当前版本。$warning',
      confirmText: '保存',
    );
    if (!confirmed || !mounted) return;

    setState(() => _savingUpdateChannel = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.updateChannelConfigKey: channel.name,
      });
      stateViewModel.updateChannel.value = channel;
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存更新渠道失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _savingUpdateChannel = false);
    }
  }

  Future<void> _showAgentProviderDialog() async {
    setState(() => _editingAgentProvider = true);
    try {
      final initial = await agentProviderState.load();
      if (!mounted) return;
      final config = await DialogUtil.show<AgentProviderConfig>(
        context: context,
        builder: (context) => AgentProviderDialog(initial: initial),
      );
      if (config == null || !mounted) return;
      await agentProviderState.save(config);
      if (!mounted) return;
      DialogUtil.instance.success('模型服务商配置已保存');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('模型服务商配置失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _editingAgentProvider = false);
    }
  }

  void _showCombinedExportDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => CombinedExportDialog(vm: combinedViewModel),
    );
  }

  void _showExportDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => DbcExportDialog(vm: exportViewModel),
    );
  }

  Future<void> _showFontFamilyPicker() async {
    final selected = await DialogUtil.show<String>(
      context: context,
      builder: (context) => FontFamilyPickerDialog(
        initialValue: stateViewModel.fontFamily.value,
        fonts: _systemFonts,
        loadFonts: _fontsLoaded ? null : _loadSystemFonts,
      ),
    );
    if (selected == null || !mounted) return;
    await _setFontFamily(selected.isEmpty ? null : selected);
  }

  Future<void> _showIconExtractDialog() async {
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: '提取游戏图标',
      description: '将从客户端 MPQ 归档提取图标并缓存到应用数据目录，已存在的图标会被跳过。',
      confirmText: '开始提取',
    );
    if (!confirmed || !mounted || iconViewModel.isRunning) return;
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => IconExtractDialog(vm: iconViewModel),
    );
  }

  Future<void> _showImportDialog() async {
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: '导入 DBC 文件',
      description: '将从服务端目录读取 DBC 文件，并覆盖 Foxy 数据库中的对应表，此操作无法撤销。',
      confirmText: '开始导入',
      destructive: true,
    );
    if (!confirmed || !mounted || importViewModel.isRunning) return;
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => DbcImportDialog(vm: importViewModel),
    );
  }

  void _showMpqExportDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => MpqExportDialog(vm: mpqViewModel),
    );
  }

  void _showUpdateDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => UpdateDialog(vm: updateViewModel),
    );
  }
}

class _SettingSectionTile extends StatefulWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SettingSectionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_SettingSectionTile> createState() => _SettingSectionTileState();
}

class _SettingSectionTileState extends State<_SettingSectionTile> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final selected = widget.selected;
    final backgroundColor = selected
        ? colors.primary.withValues(alpha: FoxyTheme.alphaSubtle)
        : (_hovered || _focused ? colors.accent : FoxyTheme.transparent);
    final foregroundColor = selected
        ? colors.primary
        : (_hovered || _focused ? colors.foreground : colors.mutedForeground);

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onTap();
            return null;
          },
        ),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: Semantics(
          button: true,
          selected: selected,
          label: widget.label,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(
                minHeight: FoxyTheme.buttonSizeLg,
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingMd,
                vertical: FoxyTheme.spacingSm,
              ),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              ),
              foregroundDecoration: _focused
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                      border: Border.all(
                        color: colors.ring.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      ),
                    )
                  : null,
              child: Text(
                widget.label,
                textAlign: TextAlign.start,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FoxyTheme.fontWeightMedium,
                  color: foregroundColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
