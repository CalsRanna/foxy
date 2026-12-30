import 'package:foxy/shared/state/foxy_language_mode.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_theme_model.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class FoxyStateViewModel {
  static const themeModeConfigKey = 'theme_mode';
  static const themePresetConfigKey = 'theme_preset';
  static const fontFamilyConfigKey = 'font_family';
  static const interfaceLanguageConfigKey = 'interface_language';
  static const sidebarExpandedConfigKey = 'sidebar_expanded';
  static const autoUpdateCheckConfigKey = 'auto_check_update';
  static const updateChannelConfigKey = 'update_channel';
  static const dbcReminderConfigKey = 'dbc_reminder_enabled';

  final initialized = signal(false);
  final loading = signal(false);
  final errorMessage = signal<FoxyMessage?>(null);
  final hasLocaleTables = signal(false);
  final localeEnabled = signal(false);
  final themeMode = signal(FoxyThemeMode.system);
  final themePreset = signal(FoxyThemePreset.foxy);
  final fontFamily = signal<String?>(null);
  final interfaceLanguage = signal(FoxyLanguageMode.system);
  final sidebarExpanded = signal(false);
  final autoUpdateCheckEnabled = signal(true);
  final updateChannel = signal(ReleaseChannel.installed);
  final dbcReminderEnabled = signal(true);

  Future<void> initSignals() async {
    if (initialized.value) return;
    initialized.value = true;
  }

  /// Loads app-level UI preferences from `config.yaml` before the first frame.
  ///
  /// Best-effort: failures fall back to defaults so startup never blocks.
  Future<void> loadPreferences(ConfigUtil configUtil) async {
    try {
      final config = await configUtil.load();
      interfaceLanguage.value = FoxyLanguageMode.fromConfig(
        config[interfaceLanguageConfigKey],
      );
      themeMode.value = FoxyThemeMode.fromConfig(config[themeModeConfigKey]);
      themePreset.value = FoxyThemePreset.fromConfig(
        config[themePresetConfigKey],
      );
      fontFamily.value = parseFontFamily(config[fontFamilyConfigKey]);
      sidebarExpanded.value = config[sidebarExpandedConfigKey] == true;
      autoUpdateCheckEnabled.value = config[autoUpdateCheckConfigKey] != false;
      updateChannel.value = ReleaseChannel.values.firstWhere(
        (channel) => channel.name == config[updateChannelConfigKey],
        orElse: () => ReleaseChannel.installed,
      );
      dbcReminderEnabled.value = config[dbcReminderConfigKey] != false;
    } catch (_) {
      // Keep default preferences when config cannot be read.
    }
  }

  Future<void> refresh() => initSignals();

  void resetSession() {
    initialized.value = false;
    loading.value = false;
    errorMessage.value = null;
    hasLocaleTables.value = false;
    localeEnabled.value = false;
    if (GetIt.instance.isRegistered<LocaleQuerySettings>()) {
      GetIt.instance.get<LocaleQuerySettings>().reset();
    }
  }

  void setAutoUpdateCheckEnabled(bool enabled) {
    autoUpdateCheckEnabled.value = enabled;
  }

  void setDbcReminderEnabled(bool enabled) {
    dbcReminderEnabled.value = enabled;
  }

  void setFontFamily(String? family) {
    fontFamily.value = parseFontFamily(family);
  }

  void setInterfaceLanguage(FoxyLanguageMode mode) {
    interfaceLanguage.value = mode;
  }

  void setLocaleSettings({
    required bool hasLocaleTables,
    required bool localeEnabled,
  }) {
    this.hasLocaleTables.value = hasLocaleTables;
    this.localeEnabled.value = localeEnabled;
    GetIt.instance.get<LocaleQuerySettings>().update(
      localeEnabled: localeEnabled,
    );
    initialized.value = true;
    errorMessage.value = null;
  }

  void setSidebarExpanded(bool expanded) {
    sidebarExpanded.value = expanded;
  }

  void setThemeMode(FoxyThemeMode mode) {
    themeMode.value = mode;
  }

  void setThemePreset(FoxyThemePreset preset) {
    themePreset.value = preset;
  }

  /// Normalizes a persisted `font_family` config value; blank or non-string
  /// values resolve to `null` (system default).
  static String? parseFontFamily(Object? raw) {
    if (raw is! String) return null;
    final trimmed = raw.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
