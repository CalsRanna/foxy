/// User-selected application theme preference persisted in `config.yaml`.
enum FoxyThemeMode {
  system('system'),
  light('light'),
  dark('dark');

  final String configValue;

  const FoxyThemeMode(this.configValue);

  static FoxyThemeMode fromConfig(Object? value) {
    return switch (value) {
      'light' => FoxyThemeMode.light,
      'dark' => FoxyThemeMode.dark,
      _ => FoxyThemeMode.system,
    };
  }
}
