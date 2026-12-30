import 'package:foxy_i18n/foxy_i18n.dart';

/// User-selected interface language preference persisted in `config.yaml`.
enum FoxyLanguageMode {
  system('system'),
  zh('zh-CN'),
  en('en-US');

  final String configValue;

  const FoxyLanguageMode(this.configValue);

  FoxyTexts? get texts => switch (this) {
    FoxyLanguageMode.system => null,
    FoxyLanguageMode.zh => FoxyTexts.chinese,
    FoxyLanguageMode.en => FoxyTexts.english,
  };

  FoxyTexts resolve(String systemLanguageCode) =>
      texts ?? systemTexts(systemLanguageCode);

  static FoxyLanguageMode fromConfig(Object? value) {
    return switch (value) {
      'zh-CN' => FoxyLanguageMode.zh,
      'en-US' => FoxyLanguageMode.en,
      _ => FoxyLanguageMode.system,
    };
  }

  static FoxyTexts systemTexts(String languageCode) =>
      languageCode == 'zh' ? FoxyTexts.chinese : FoxyTexts.english;
}
