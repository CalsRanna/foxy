import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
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
import 'package:foxy/feature/data_sync/view_model/data_sync_state_view_model.dart';
import 'package:foxy/feature/shell/page/component/directory_setting_row.dart';
import 'package:foxy/feature/shell/page/component/feedback_dialog.dart';
import 'package:foxy/feature/shell/page/component/update_dialog.dart';
import 'package:foxy/feature/shell/page/setting/font_family_picker_dialog.dart';
import 'package:foxy/feature/shell/page/setting/setting_language_mode_selector.dart';
import 'package:foxy/feature/shell/page/setting/setting_section_card.dart';
import 'package:foxy/feature/shell/page/setting/setting_theme_controls.dart';
import 'package:foxy/feature/shell/use_case/collect_feedback_diagnostics_use_case.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/platform/system_font_service.dart';
import 'package:foxy/shared/state/foxy_language_mode.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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
  bool _savingInterfaceLanguage = false;
  bool _savingLocale = false;
  bool _savingThemeMode = false;
  bool _savingThemePreset = false;
  bool _savingUpdateChannel = false;
  List<SystemFont> _systemFonts = const [];
  final agentProviderState = GetIt.instance.get<AgentProviderStateViewModel>();
  final setupViewModel = GetIt.instance.get<SetupStatusViewModel>();
  final dataSync = GetIt.instance.get<DataSyncStateViewModel>();
  final databaseSession = GetIt.instance.get<DatabaseSessionViewModel>();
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
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingXs,
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingMd,
                    ),
                    child: _buildTitle(context.t.shell.setting.settings),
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
                    _buildTitle(context.t.resolve(_section.label)),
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
            title: context.t.resolve(SettingEntry.themeMode.title),
            description: context.t.shell.setting.appearanceSectionDescription,
            trailing: SettingThemeModeSelector(
              value: stateViewModel.themeMode.value,
              enabled: !_savingThemeMode,
              onChanged: _setThemeMode,
            ),
          ),
        ),
        SignalBuilder(
          builder: (_) => SettingItem(
            title: context.t.resolve(SettingEntry.themePreset.title),
            description: context.t.shell.setting.themePresetSectionDescription,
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
              texts: context.t,
              loading: _loadingFonts || _fontsLoadFailed,
            );
            return SettingItem(
              title: context.t.resolve(SettingEntry.fontFamily.title),
              description: context.t.shell.setting.fontFamilySectionDescription,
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
                  FoxyButton.outline(
                    size: FoxyButtonSize.sm,
                    enabled: !_savingFontFamily,
                    onPressed: _showFontFamilyPicker,
                    child: Text(context.t.common.select),
                  ),
                ],
              ),
            );
          },
        ),
        SignalBuilder(
          builder: (_) => SettingItem(
            title: context.t.resolve(SettingEntry.interfaceLanguage.title),
            description: context.t.language.description,
            trailing: SettingLanguageModeSelector(
              value: stateViewModel.interfaceLanguage.value,
              enabled: !_savingInterfaceLanguage,
              onChanged: _setInterfaceLanguage,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatabaseSection() {
    return SignalBuilder(
      builder: (_) {
        final config = databaseSession.config;
        final summary = config == null
            ? context.t.shell.setting.noDatabaseConnection
            : '${config.username}@${config.host}:${config.port} / ${config.database}'
                  '${config.useSsl ? ' · SSL' : ''}';
        return SettingGroup(
          title: context.t.shell.setting.database,
          children: [
            SettingItem(
              title: context.t.resolve(SettingEntry.databaseConnection.title),
              description: summary,
              trailing: FoxyButton.outline(
                size: FoxyButtonSize.sm,
                enabled: databaseSession.canDisconnect && !_disconnecting,
                disabledTooltip: !databaseSession.canDisconnect
                    ? context.t.shell.setting.disconnectDisabledTooltip
                    : null,
                onPressed: _disconnectDatabase,
                child: Text(
                  context.t.resolve(
                    SettingEntry.databaseConnection.actionLabel,
                  ),
                ),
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
        final busy = dataSync.isTransferRunning;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxyTheme.spacingLg,
          children: [
            SettingGroup(
              title: context.t.shell.setting.quickExport,
              children: [
                SettingItem(
                  title: context.t.resolve(SettingEntry.combinedExport.title),
                  description:
                      context.t.shell.setting.combinedExportDescription,
                  trailing: FoxyButton(
                    size: FoxyButtonSize.sm,
                    enabled: !busy,
                    disabledTooltip: busy
                        ? context.t.shell.setting.anotherSyncTaskRunning
                        : null,
                    onPressed: _showCombinedExportDialog,
                    child: Text(
                      context.t.resolve(
                        SettingEntry.combinedExport.actionLabel,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SettingGroup(
              title: context.t.shell.setting.individualImportsAndExports,
              children: [
                SettingItem(
                  title: context.t.resolve(SettingEntry.dbcImport.title),
                  description: context.t.shell.setting.dbcImportDescription,
                  trailing: FoxyButton.outline(
                    size: FoxyButtonSize.sm,
                    enabled: !busy,
                    disabledTooltip: busy
                        ? context.t.shell.setting.anotherSyncTaskRunning
                        : null,
                    onPressed: _showImportDialog,
                    child: Text(
                      context.t.resolve(SettingEntry.dbcImport.actionLabel),
                    ),
                  ),
                ),
                SettingItem(
                  title: context.t.resolve(SettingEntry.dbcExport.title),
                  description: context.t.shell.setting.dbcExportDescription,
                  trailing: FoxyButton.outline(
                    size: FoxyButtonSize.sm,
                    enabled: !busy,
                    disabledTooltip: busy
                        ? context.t.shell.setting.anotherSyncTaskRunning
                        : null,
                    onPressed: _showExportDialog,
                    child: Text(
                      context.t.resolve(SettingEntry.dbcExport.actionLabel),
                    ),
                  ),
                ),
                SettingItem(
                  title: context.t.resolve(SettingEntry.mpqExport.title),
                  description: context.t.shell.setting.mpqExportDescription,
                  trailing: FoxyButton.outline(
                    size: FoxyButtonSize.sm,
                    enabled: !busy,
                    disabledTooltip: busy
                        ? context.t.shell.setting.anotherSyncTaskRunning
                        : null,
                    onPressed: _showMpqExportDialog,
                    child: Text(
                      context.t.resolve(SettingEntry.mpqExport.actionLabel),
                    ),
                  ),
                ),
              ],
            ),
            SettingGroup(
              title: context.t.shell.setting.importReminders,
              children: [
                SignalBuilder(
                  builder: (_) => SettingItem(
                    title: context.t.resolve(SettingEntry.dbcReminder.title),
                    description: context.t.shell.setting.dbcReminderDescription,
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
          title: context.t.resolve(DirectoryConfigTarget.groupLabel),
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
        title: context.t.shell.setting.gameIcons,
        children: [
          SettingItem(
            title: context.t.resolve(SettingEntry.iconExtract.title),
            description: context.t.shell.setting.iconExtractDescription,
            trailing: FoxyButton.outline(
              size: FoxyButtonSize.sm,
              enabled: !dataSync.iconExtract.isRunning,
              disabledTooltip: dataSync.iconExtract.isRunning
                  ? context.t.shell.setting.extractingGameIcons
                  : null,
              onPressed: _showIconExtractDialog,
              child: Text(
                context.t.resolve(SettingEntry.iconExtract.actionLabel),
              ),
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
          title: context.t.shell.setting.dataEditing,
          children: [
            SignalBuilder(
              builder: (_) {
                final hasLocaleTables = stateViewModel.hasLocaleTables.value;
                return SettingItem(
                  title: context.t.resolve(SettingEntry.localeTables.title),
                  description: hasLocaleTables
                      ? context.t.shell.setting.localeTablesDescription
                      : context.t.shell.setting.noLocaleTablesFound,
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
          title: context.t.shell.setting.lorekeeper,
          children: [
            SettingItem(
              title: context.t.resolve(SettingEntry.aiModel.title),
              description: context.t.shell.setting.aiModelDescription,
              trailing: FoxyButton.outline(
                size: FoxyButtonSize.sm,
                enabled: !_editingAgentProvider,
                onPressed: _showAgentProviderDialog,
                child: Text(
                  context.t.resolve(SettingEntry.aiModel.actionLabel),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionButton(SettingSection section) {
    return _SettingSectionTile(
      label: context.t.resolve(section.label),
      selected: section == _section,
      onTap: () {
        setState(() => _section = section);
        if (section == SettingSection.appearance) {
          _ensureFontsLoaded();
        }
      },
    );
  }

  Widget _buildTitle(String title) {
    return SizedBox(
      height: FoxyTheme.buttonSizeMd,
      child: Align(alignment: Alignment.centerLeft, child: FoxyHeader(title)),
    );
  }

  Widget _buildUpdateSection() {
    return SettingGroup(
      children: [
        SignalBuilder(
          builder: (_) {
            final version = updateViewModel.currentVersion.value;
            return SettingItem(
              title: context.t.resolve(SettingEntry.appUpdates.title),
              description: version == null
                  ? context.t.shell.setting.updates
                  : context.t.shell.setting.currentVersion(version),
              trailing: FoxyButton.outline(
                size: FoxyButtonSize.sm,
                enabled:
                    !_savingUpdateChannel && !updateViewModel.checking.value,
                onPressed: () {
                  updateViewModel.checkManually();
                  _showUpdateDialog();
                },
                child: Text(
                  context.t.resolve(SettingEntry.appUpdates.actionLabel),
                ),
              ),
            );
          },
        ),
        SignalBuilder(
          builder: (_) => SettingItem(
            title: context.t.resolve(SettingEntry.updateChannel.title),
            description: context.t.shell.setting.updateChannelDescription,
            trailing: FoxySegmentedControl<ReleaseChannel>(
              value: stateViewModel.updateChannel.value,
              enabled:
                  !_savingUpdateChannel &&
                  !updateViewModel.checking.value &&
                  updateViewModel.downloadProgress.value == null &&
                  !updateViewModel.restarting.value,
              options: [
                FoxySegmentedOption(
                  value: ReleaseChannel.stable,
                  label: context.t.shell.setting.stable,
                ),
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
            title: context.t.resolve(SettingEntry.autoUpdateCheck.title),
            description: context.t.shell.setting.autoUpdateDescription,
            trailing: ShadSwitch(
              value: stateViewModel.autoUpdateCheckEnabled.value,
              enabled: !_savingAutoUpdateCheck,
              onChanged: _setAutoUpdateCheckEnabled,
            ),
          ),
        ),
        SettingItem(
          title: context.t.resolve(SettingEntry.feedback.title),
          description: context.t.shell.setting.feedbackDescription,
          trailing: FoxyButton.outline(
            size: FoxyButtonSize.sm,
            onPressed: _showFeedbackDialog,
            child: Text(context.t.resolve(SettingEntry.feedback.actionLabel)),
          ),
        ),
        SettingItem(
          title: context.t.resolve(SettingEntry.changelog.title),
          description: context.t.shell.setting.changelogDescription,
          trailing: FoxyButton.outline(
            size: FoxyButtonSize.sm,
            onPressed: _openChangelog,
            trailing: const Icon(
              HugeIcons.strokeRoundedExternalLink,
              size: FoxyTheme.iconSizeSm,
            ),
            child: Text(context.t.resolve(SettingEntry.changelog.actionLabel)),
          ),
        ),
        SettingItem(
          title: context.t.resolve(SettingEntry.projectPage.title),
          description: context.t.shell.setting.projectPageDescription,
          trailing: FoxyButton.outline(
            size: FoxyButtonSize.sm,
            onPressed: _openProjectPage,
            trailing: const Icon(
              HugeIcons.strokeRoundedExternalLink,
              size: FoxyTheme.iconSizeSm,
            ),
            child: Text(
              context.t.resolve(SettingEntry.projectPage.actionLabel),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _disconnectDatabase() async {
    if (_disconnecting) return;
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: context.t.shell.setting.disconnectButton,
      description: context.t.shell.setting.disconnectDatabaseDescription,
      confirmText: context.t.shell.setting.disconnect,
      destructive: true,
    );
    if (!confirmed || !mounted) return;

    setState(() => _disconnecting = true);
    try {
      if (!await databaseSession.disconnect()) return;
      if (GetIt.instance.isRegistered<RouterFacade>()) {
        GetIt.instance.get<RouterFacade>().reset();
      }
      if (!mounted) return;
      await AutoRouter.of(context).root.replaceAll([const BootstrapRoute()]);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.exitingConnectionFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
      context.t.shell.setting.openUpdateLogFailed,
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
      context.t.shell.setting.openHomepageFailed,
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.saveUpdateSettingsFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.saveReminderFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.savingFontSettingsFailed(
          FoxyExceptions.describe(error),
        ),
      );
    } finally {
      if (mounted) setState(() => _savingFontFamily = false);
    }
  }

  Future<void> _setInterfaceLanguage(FoxyLanguageMode mode) async {
    final previous = stateViewModel.interfaceLanguage.value;
    if (mode == previous) return;
    stateViewModel.setInterfaceLanguage(mode);
    setState(() => _savingInterfaceLanguage = true);
    try {
      await GetIt.instance.get<ConfigUtil>().update({
        FoxyStateViewModel.interfaceLanguageConfigKey: mode.configValue,
      });
    } catch (error) {
      stateViewModel.setInterfaceLanguage(previous);
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.language.failed(FoxyExceptions.describe(error)),
      );
    } finally {
      if (mounted) setState(() => _savingInterfaceLanguage = false);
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.saveLocaleSettingsFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.savingThemeSettingsFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.saveColorSettingsFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
    final label = nightly ? 'Nightly' : context.t.shell.setting.stable;
    final warning = nightly && ReleaseChannel.installed != channel
        ? context.t.shell.setting.setUpdateChannel
        : '';
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: context.t.shell.setting.switchUpdateChannelConfirm(label),
      description: context.t.shell.setting.setUpdateChannelDescription(warning),
      confirmText: context.t.common.save,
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.saveUpdateChannelFailed(
          FoxyExceptions.describe(error),
        ),
      );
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
      DialogUtil.instance.successMessage(
        FoxyTexts.msg.shell.setting.modelServerConfigurationSaved,
      );
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.setting.modelServerConfigurationFailed(
          FoxyExceptions.describe(error),
        ),
      );
    } finally {
      if (mounted) setState(() => _editingAgentProvider = false);
    }
  }

  void _showCombinedExportDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => CombinedExportDialog(vm: dataSync.combinedExport),
    );
  }

  void _showExportDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => DbcExportDialog(vm: dataSync.dbcExport),
    );
  }

  void _showFeedbackDialog() {
    final collector =
        GetIt.instance.isRegistered<CollectFeedbackDiagnosticsUseCase>()
        ? GetIt.instance.get<CollectFeedbackDiagnosticsUseCase>()
        : CollectFeedbackDiagnosticsUseCase(
            configUtil: GetIt.instance.get<ConfigUtil>(),
            loadAppVersion: () async => updateViewModel.currentVersion.value,
          );
    final localeEnabled = stateViewModel.localeEnabled.value;
    DialogUtil.show<void>(
      context: context,
      builder: (context) => FeedbackDialog(
        loadDiagnostics: () => collector.execute(localeEnabled: localeEnabled),
      ),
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
      title: context.t.shell.setting.extractGameIcons,
      description: context.t.shell.setting.iconExtractDialogDescription,
      confirmText: context.t.shell.setting.startExtraction,
    );
    if (!confirmed || !mounted || dataSync.iconExtract.isRunning) return;
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => IconExtractDialog(vm: dataSync.iconExtract),
    );
  }

  Future<void> _showImportDialog() async {
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: context.t.shell.setting.importDbcFiles,
      description: context.t.shell.setting.importDialogDescription,
      confirmText: context.t.shell.setting.startImport,
      destructive: true,
    );
    if (!confirmed || !mounted || dataSync.dbcImport.isRunning) return;
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => DbcImportDialog(vm: dataSync.dbcImport),
    );
  }

  void _showMpqExportDialog() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => MpqExportDialog(vm: dataSync.mpqExport),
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
