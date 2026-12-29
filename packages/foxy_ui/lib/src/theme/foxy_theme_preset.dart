/// User-selected application color theme preset persisted in `config.yaml`.
enum FoxyThemePreset {
  foxy('foxy'),
  stormwind('stormwind'),
  orgrimmar('orgrimmar'),
  emerald('emerald'),
  dalaran('dalaran');

  final String configValue;

  const FoxyThemePreset(this.configValue);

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
