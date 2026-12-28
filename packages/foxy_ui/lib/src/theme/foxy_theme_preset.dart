import 'package:foxy_ui/src/foxy_ui_defaults.dart';

/// User-selected application color theme preset persisted in `config.yaml`.
enum FoxyThemePreset {
  foxy('foxy', FoxyUiDefaults.uiDefaultsThemePresetFoxy),
  stormwind('stormwind', FoxyUiDefaults.uiDefaultsThemePresetStormwind),
  orgrimmar('orgrimmar', FoxyUiDefaults.uiDefaultsThemePresetOrgrimmar),
  emerald('emerald', FoxyUiDefaults.uiDefaultsThemePresetEmerald),
  dalaran('dalaran', FoxyUiDefaults.uiDefaultsThemePresetDalaran);

  final String configValue;
  final String label;

  const FoxyThemePreset(this.configValue, this.label);

  static FoxyThemePreset fromConfig(Object? value) {
    return switch (value) {
      'stormwind' => FoxyThemePreset.stormwind,
      'orgrimmar' => FoxyThemePreset.orgrimmar,
      'emerald' => FoxyThemePreset.emerald,
      'dalaran' => FoxyThemePreset.dalaran,
      _ => FoxyThemePreset.foxy,
    };
  }
}
