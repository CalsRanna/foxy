import 'package:intl/intl.dart';

/// Rendering and translator diagnostics must use the same plural rules.
abstract final class LanguagePlurals {
  static final _locales = <String, String>{};

  static String category(String locale, int count) => _select(
    _locales.putIfAbsent(locale, () {
      for (var n = 0; n <= 200; n++) {
        if (_select(locale, n) != 'other') return locale;
      }
      return 'en';
    }),
    count,
  );

  static String _select(String locale, int count) => Intl.pluralLogic<String>(
    count,
    locale: locale,
    useExplicitNumberCases: false,
    zero: 'zero',
    one: 'one',
    two: 'two',
    few: 'few',
    many: 'many',
    other: 'other',
  );
}
