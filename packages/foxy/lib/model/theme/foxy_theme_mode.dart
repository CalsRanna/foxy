/// User-selected application theme preference persisted in `config.yaml`.
enum FoxyThemeMode {
  system('system', '跟随系统'),
  light('light', '浅色'),
  dark('dark', '深色');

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
