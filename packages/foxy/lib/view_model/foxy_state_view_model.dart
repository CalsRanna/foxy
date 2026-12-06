import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/model/theme/foxy_theme_mode.dart';
import 'package:foxy/model/theme/foxy_theme_preset.dart';
import 'package:foxy/repository/locale_query_settings.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class FoxyStateViewModel {
  static const themeModeConfigKey = 'theme_mode';
  static const themePresetConfigKey = 'theme_preset';
  static const fontFamilyConfigKey = 'font_family';
  static const sidebarExpandedConfigKey = 'sidebar_expanded';

  final initialized = signal(false);
  final loading = signal(false);
  final errorMessage = signal<String?>(null);
  final hasLocaleTables = signal(false);
  final localeEnabled = signal(false);
  final themeMode = signal(FoxyThemeMode.system);
  final themePreset = signal(FoxyThemePreset.foxy);
  final fontFamily = signal<String?>(null);
  final sidebarExpanded = signal(false);

  void dispose() {
    initialized.value = false;
    loading.value = false;
    errorMessage.value = null;
    hasLocaleTables.value = false;
    localeEnabled.value = false;
    if (GetIt.instance.isRegistered<LocaleQuerySettings>()) {
      GetIt.instance.get<LocaleQuerySettings>().reset();
    }
  }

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
      themeMode.value = FoxyThemeMode.fromConfig(config[themeModeConfigKey]);
      themePreset.value = FoxyThemePreset.fromConfig(
        config[themePresetConfigKey],
      );
      fontFamily.value = parseFontFamily(config[fontFamilyConfigKey]);
      sidebarExpanded.value = config[sidebarExpandedConfigKey] == true;
    } catch (_) {
      // Keep default preferences when config cannot be read.
    }
  }

  Future<void> refresh() => initSignals();

  void setFontFamily(String? family) {
    fontFamily.value = parseFontFamily(family);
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
