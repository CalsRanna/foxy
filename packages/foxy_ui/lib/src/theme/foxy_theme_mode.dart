import 'package:foxy_ui/src/foxy_ui_defaults.dart';

/// User-selected application theme preference persisted in `config.yaml`.
enum FoxyThemeMode {
  system('system', FoxyUiDefaults.uiDefaultsThemeModeSystem),
  light('light', FoxyUiDefaults.uiDefaultsThemeModeLight),
  dark('dark', FoxyUiDefaults.uiDefaultsThemeModeDark);

  final String configValue;
  final String label;

  const FoxyThemeMode(this.configValue, this.label);

  static FoxyThemeMode fromConfig(Object? value) {
    return switch (value) {
      'light' => FoxyThemeMode.light,
      'dark' => FoxyThemeMode.dark,
      _ => FoxyThemeMode.system,
    };
  }
}
