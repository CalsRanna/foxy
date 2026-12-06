/// User-selected application color theme preset persisted in `config.yaml`.
enum FoxyThemePreset {
  foxy('foxy', '狐橙暖石'),
  stormwind('stormwind', '暴风城'),
  orgrimmar('orgrimmar', '奥格瑞玛'),
  emerald('emerald', '翡翠梦境'),
  dalaran('dalaran', '达拉然');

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
