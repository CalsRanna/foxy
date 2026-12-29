part of 'foxy_texts.dart';

/// A loaded edition keeps translator diagnostics outside rendering state.
final class LanguageEdition {
  static final _schema = LanguageSchema(
    FoxyTextId.values.map(
      (id) => (
        path: id.path,
        ref: id.ref?.path,
        names: id.names,
        pluralSlot: id.pluralSlot,
      ),
    ),
    aliases: {
      for (final entry in _aliases.entries) entry.key: entry.value.path,
    },
  );

  final FoxyTexts texts;
  final LanguageReport report;

  factory LanguageEdition.community(
    String locale,
    Map<String, String> files, {
    FoxyTexts? fallback,
  }) {
    final resolvedFallback = fallback ?? FoxyTexts.chinese;
    if (!identical(resolvedFallback, FoxyTexts.chinese) &&
        !identical(resolvedFallback, FoxyTexts.english)) {
      throw ArgumentError.value(
        fallback,
        'fallback',
        'Fallback must be FoxyTexts.chinese or FoxyTexts.english',
      );
    }
    final result = LanguageCompiler(_schema)
        .compile(locale, _schema.read(files));
    final table = _Table(
      result.catalog.locale,
      result.catalog.entries,
      fallback: resolvedFallback._table,
    );
    return LanguageEdition._(FoxyTexts._(table), result.report);
  }

  const LanguageEdition._(this.texts, this.report);
}
