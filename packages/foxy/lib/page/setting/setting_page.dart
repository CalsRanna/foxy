import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/infrastructure/database/database.dart';
import 'package:foxy/infrastructure/font/system_font_service.dart';
import 'package:foxy/model/theme/foxy_theme_mode.dart';
import 'package:foxy/model/theme/foxy_theme_preset.dart';
import 'package:foxy/model/theme/system_font.dart';
import 'package:foxy/page/setting/agent_provider_dialog.dart';
import 'package:foxy/page/setting/combined_export_dialog.dart';
import 'package:foxy/page/setting/dbc_export_dialog.dart';
import 'package:foxy/page/setting/dbc_import_dialog.dart';
import 'package:foxy/page/setting/font_family_picker_dialog.dart';
import 'package:foxy/page/setting/icon_extract_dialog.dart';
import 'package:foxy/page/setting/mpq_export_dialog.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/setting_entry.dart';
import 'package:foxy/router/setting_section.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/view_model/feature_state_view_model.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
import 'package:foxy/view_model/setup_status_view_model.dart';
import 'package:foxy/view_model/update_view_model.dart';
import 'package:foxy/view_model/workflow/combined_export_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/dbc_export_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/dbc_import_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/icon_extract_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/mpq_export_workflow_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/directory/directory_setting_row.dart';
import 'package:foxy/widget/update/update_dialog.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_widget/foxy_widget.dart';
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

class _SettingGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const _SettingGroup({this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final divider = Divider(
      height: 1,
      thickness: 1,
      color: theme.colorScheme.border,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title case final title?)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: FoxyFontSize.body,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.foreground,
                ),
              ),
            ),
          ),
        divider,
        ...children.expand(
          (child) => [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: child,
            ),
            divider,
          ],
        ),
      ],
    );
  }
}

class _SettingItem extends StatelessWidget {
  final String title;
  final String description;
  final Widget? trailing;
  final Widget? content;

  const _SettingItem({
    required this.title,
    required this.description,
    this.trailing,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final header = Row(
      spacing: FoxySpacing.md,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxySpacing.xs,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
              Text(
                description,
                style: theme.textTheme.muted.copyWith(
                  color: theme.colorScheme.mutedForeground,
                  fontSize: FoxyFontSize.small,
                ),
              ),
            ],
          ),
        ),
        if (trailing case final trailing?) trailing,
      ],
    );
    if (content == null) return header;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxySpacing.md,
      children: [header, content!],
    );
  }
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
  Future<void>? _fontsLoadFuture;
  bool _loadingFonts = false;
  bool _savingFontFamily = false;
  bool _savingLocale = false;
  bool _savingThemeMode = false;
  bool _savingThemePreset = false;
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
    final colors = ShadTheme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: colors.card,
          child: SizedBox(
            width: 240,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 24, 14, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxySpacing.xs,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(10, 0, 10, 16),
                    child: FoxyHeader('设置'),
                  ),
                  ...SettingSection.values.map(_buildSectionButton),
                ],
              ),
            ),
          ),
        ),
        VerticalDivider(width: 1, thickness: 1, color: colors.border),
        Expanded(
          child: SingleChildScrollView(
            key: ValueKey(_section),
            padding: const EdgeInsets.fromLTRB(36, 24, 36, 36),
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _contentMaxWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: FoxySpacing.md,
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
        _ensureFontsLoaded();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    setupViewModel.prepare();
    updateViewModel.prepare();
    if (_section == SettingSection.appearance) {
      _ensureFontsLoaded();
    }
  }

  Widget _buildAppearanceSection() {
    return _SettingGroup(
      children: [
        SignalBuilder(
          builder: (_) => _SettingItem(
            title: SettingEntry.themeMode.title,
            description: '选择界面深浅外观，或跟随系统设置自动切换。',
            trailing: _ThemeModeSelector(
              value: stateViewModel.themeMode.value,
              enabled: !_savingThemeMode,
              onChanged: _setThemeMode,
            ),
          ),
        ),
        SignalBuilder(
          builder: (_) => _SettingItem(
            title: SettingEntry.themePreset.title,
            description: '选择艾泽拉斯风格配色主题，与明暗模式自由组合并立即生效。',
            content: _ThemePresetSelector(
              value: stateViewModel.themePreset.value,
              enabled: !_savingThemePreset,
              onChanged: _setThemePreset,
            ),
          ),
        ),
        SignalBuilder(
          builder: (_) {
            final colors = ShadTheme.of(context).colorScheme;
            final label = FontFamilyPickerDialog.labelFor(
              stateViewModel.fontFamily.value,
              _systemFonts,
              loading: _loadingFonts,
            );
            return _SettingItem(
              title: SettingEntry.fontFamily.title,
              description: '搜索并切换为本机已安装字体，选择后立即生效。',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: FoxySpacing.sm,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 200),
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: FoxyFontSize.small,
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
        return _SettingGroup(
          title: '数据库',
          children: [
            _SettingItem(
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
          spacing: FoxySpacing.md,
          children: [
            _SettingGroup(
              title: '快捷导出',
              children: [
                _SettingItem(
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
            _SettingGroup(
              title: '单独导入或导出',
              children: [
                _SettingItem(
                  title: SettingEntry.dbcImport.title,
                  description: '从服务端目录读取 DBC 文件，覆盖 Foxy 数据库中的对应表。',
                  trailing: ShadButton.outline(
                    size: ShadButtonSize.sm,
                    enabled: !busy,
                    onPressed: _showImportDialog,
                    child: Text(SettingEntry.dbcImport.actionLabel),
                  ),
                ),
                _SettingItem(
                  title: SettingEntry.dbcExport.title,
                  description: '将选中的数据库表导出到服务端 DBC 目录。',
                  trailing: ShadButton.outline(
                    size: ShadButtonSize.sm,
                    enabled: !busy,
                    onPressed: _showExportDialog,
                    child: Text(SettingEntry.dbcExport.actionLabel),
                  ),
                ),
                _SettingItem(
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
            _buildIconSection(),
          ],
        );
      },
    );
  }

  Widget _buildEnvironmentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxySpacing.md,
      children: [
        _buildDatabaseSection(),
        _SettingGroup(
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
      builder: (_) => _SettingGroup(
        title: '游戏图标',
        children: [
          _SettingItem(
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
      spacing: FoxySpacing.md,
      children: [
        _SettingGroup(
          title: '数据编辑',
          children: [
            SignalBuilder(
              builder: (_) {
                final hasLocaleTables = stateViewModel.hasLocaleTables.value;
                return _SettingItem(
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
        _SettingGroup(
          title: '博学者助手',
          children: [
            _SettingItem(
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
    final colors = ShadTheme.of(context).colorScheme;
    final selected = section == _section;
    return Semantics(
      selected: selected,
      child: ShadButton.ghost(
        width: double.infinity,
        expands: true,
        mainAxisAlignment: MainAxisAlignment.start,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        backgroundColor: selected
            ? colors.primary.withValues(alpha: 0.10)
            : null,
        hoverBackgroundColor: selected
            ? colors.primary.withValues(alpha: 0.14)
            : colors.foreground.withValues(alpha: 0.06),
        foregroundColor: selected ? colors.primary : colors.mutedForeground,
        onPressed: () {
          setState(() => _section = section);
          if (section == SettingSection.appearance) {
            _ensureFontsLoaded();
          }
        },
        child: Text(
          section.label,
          textAlign: TextAlign.start,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildUpdateSection() {
    return _SettingGroup(
      children: [
        SignalBuilder(
          builder: (_) {
            final version = updateViewModel.currentVersion.value;
            return _SettingItem(
              title: SettingEntry.appUpdates.title,
              description: version == null ? '应用更新' : '当前版本 $version',
              trailing: ShadButton.outline(
                size: ShadButtonSize.sm,
                onPressed: _showUpdateDialog,
                child: Text(SettingEntry.appUpdates.actionLabel),
              ),
            );
          },
        ),
        _SettingItem(
          title: SettingEntry.projectPage.title,
          description: '在 GitHub 查看文档、更新记录和问题反馈。',
          trailing: ShadButton.outline(
            size: ShadButtonSize.sm,
            onPressed: _openProjectPage,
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
      await Database.instance.close();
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

  Future<void> _ensureFontsLoaded() {
    if (_fontsLoaded) return Future.value();
    final existing = _fontsLoadFuture;
    if (existing != null) return existing;
    final future = _fetchSystemFonts();
    _fontsLoadFuture = future;
    return future;
  }

  Future<void> _fetchSystemFonts() async {
    setState(() => _loadingFonts = true);
    try {
      final fonts = await _systemFontService.listFonts();
      if (!mounted) return;
      setState(() {
        _systemFonts = fonts;
        _fontsLoaded = true;
      });
    } catch (_) {
      // Leave the selector usable with default font even if listing fails.
    } finally {
      _fontsLoadFuture = null;
      if (mounted) setState(() => _loadingFonts = false);
    }
  }

  Future<List<SystemFont>> _loadSystemFonts() async {
    await _ensureFontsLoaded();
    return _systemFonts;
  }

  Future<void> _openProjectPage() async {
    final ok = await launchUrl(
      Uri.parse('https://github.com/CalsRanna/foxy'),
      mode: LaunchMode.externalApplication,
    );
    if (!ok) {
      DialogUtil.instance.error('无法打开项目主页');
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

  void _showIconExtractDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => IconExtractDialog(vm: iconViewModel),
    );
  }

  void _showImportDialog() {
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

  /// Triggers the manual check first (the signal enters "checking" state
  /// synchronously), then opens a dialog that live-updates with the state.
  void _showUpdateDialog() {
    updateViewModel.checkManually();
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => UpdateDialog(vm: updateViewModel),
    );
  }
}

class _ThemeModeSelector extends StatelessWidget {
  final FoxyThemeMode value;
  final bool enabled;
  final ValueChanged<FoxyThemeMode> onChanged;

  const _ThemeModeSelector({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: BorderRadius.circular(FoxyRadius.md),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxySpacing.xs,
        children: FoxyThemeMode.values.map((mode) {
          final selected = mode == value;
          return Semantics(
            button: true,
            selected: selected,
            label: mode.label,
            child: ShadButton.ghost(
              size: ShadButtonSize.sm,
              height: 28,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              backgroundColor: selected ? colors.card : Colors.transparent,
              hoverBackgroundColor: selected
                  ? colors.card
                  : colors.foreground.withValues(alpha: 0.06),
              foregroundColor: selected
                  ? colors.foreground
                  : colors.mutedForeground,
              enabled: enabled,
              onPressed: () => onChanged(mode),
              child: Text(
                mode.label,
                style: const TextStyle(
                  fontSize: FoxyFontSize.small,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ThemePresetCard extends StatefulWidget {
  final FoxyThemePreset preset;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _ThemePresetCard({
    required this.preset,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  @override
  State<_ThemePresetCard> createState() => _ThemePresetCardState();
}

class _ThemePresetCardState extends State<_ThemePresetCard> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final shadTheme = ShadTheme.of(context);
    final colors = shadTheme.colorScheme;
    final preview = FoxyTheme.paletteFor(widget.preset, shadTheme.brightness);
    final previewColors = preview.colorScheme;

    return MouseRegion(
      cursor: widget.enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        selected: widget.selected,
        enabled: widget.enabled,
        label: widget.preset.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? widget.onTap : null,
          child: Container(
            width: 140,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: widget.selected
                  ? colors.primary.withValues(alpha: 0.08)
                  : (_hovered ? colors.accent : colors.card),
              borderRadius: BorderRadius.circular(FoxyRadius.md),
              border: Border.all(
                color: widget.selected ? colors.primary : colors.border,
              ),
              boxShadow: widget.selected
                  ? [
                      BoxShadow(
                        color: colors.primary.withValues(alpha: 0.25),
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: FoxySpacing.sm,
              children: [
                Container(
                  height: 40,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: previewColors.background,
                    borderRadius: BorderRadius.circular(FoxyRadius.sm),
                    border: Border.all(color: previewColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        decoration: BoxDecoration(
                          color: preview.shellBackground,
                          border: Border(
                            right: BorderSide(color: previewColors.border),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 7,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: FoxySpacing.xs,
                          children: [
                            Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: previewColors.primary,
                                borderRadius: BorderRadius.circular(
                                  FoxyRadius.sm,
                                ),
                              ),
                            ),
                            Container(
                              height: 3,
                              decoration: BoxDecoration(
                                color: previewColors.mutedForeground.withValues(
                                  alpha: 0.45,
                                ),
                                borderRadius: BorderRadius.circular(
                                  FoxyRadius.sm,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: previewColors.card,
                              borderRadius: BorderRadius.circular(
                                FoxyRadius.sm,
                              ),
                              border: Border.all(color: previewColors.border),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 5,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: FoxySpacing.xs,
                              children: [
                                Container(
                                  width: 28,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: previewColors.primary,
                                    borderRadius: BorderRadius.circular(
                                      FoxyRadius.sm,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 44,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: previewColors.mutedForeground
                                        .withValues(alpha: 0.35),
                                    borderRadius: BorderRadius.circular(
                                      FoxyRadius.sm,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  spacing: FoxySpacing.xs,
                  children: [
                    Expanded(
                      child: Text(
                        widget.preset.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: FoxyFontSize.small,
                          fontWeight: FontWeight.w500,
                          color: widget.selected
                              ? colors.foreground
                              : colors.mutedForeground,
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: widget.selected ? 1 : 0,
                      child: Icon(
                        LucideIcons.check,
                        size: FoxyIconSize.sm,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemePresetSelector extends StatelessWidget {
  final FoxyThemePreset value;
  final bool enabled;
  final ValueChanged<FoxyThemePreset> onChanged;

  const _ThemePresetSelector({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: FoxySpacing.sm,
      runSpacing: FoxySpacing.sm,
      children: FoxyThemePreset.values.map((preset) {
        return _ThemePresetCard(
          preset: preset,
          selected: preset == value,
          enabled: enabled,
          onTap: () => onChanged(preset),
        );
      }).toList(),
    );
  }
}
