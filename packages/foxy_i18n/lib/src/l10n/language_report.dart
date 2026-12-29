import 'package:foxy_i18n/src/l10n/language_plurals.dart';

/// Coverage is measured after applying public references, before fallback.
final class LanguageReport {
  final int total;
  final List<String> missing;
  final List<PackIssue> issues;
  final String _locale;
  final Set<String> _pluralForms;

  late final List<String> invalid = List.unmodifiable([
    for (final issue in issues) issue.path,
  ]);
  late final List<String> unreachablePluralForms = _unreachable();

  LanguageReport({
    required String locale,
    required this.total,
    required List<String> missing,
    required List<PackIssue> issues,
    required Set<String> pluralForms,
  }) : _locale = locale,
       missing = List.unmodifiable(missing),
       issues = List.unmodifiable(issues),
       _pluralForms = Set.unmodifiable(pluralForms);

  int get translated => total - missing.length;

  List<String> _unreachable() {
    final unused = _pluralForms.toSet()..remove('other');
    for (var n = 0; n <= 200 && unused.isNotEmpty; n++) {
      unused.remove(LanguagePlurals.category(_locale, n));
    }
    return List.unmodifiable(unused.toList()..sort());
  }
}

/// Structured validation failure reported when loading a community pack entry.
final class PackFormatException extends FormatException {
  final PackIssueKind kind;

  const PackFormatException(this.kind, super.message);
}

/// One rejected entry in a community language pack with a machine-readable kind.
final class PackIssue {
  final String path;
  final PackIssueKind kind;
  final String detail;

  const PackIssue(this.path, this.kind, this.detail);

  @override
  int get hashCode => Object.hash(path, kind, detail);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PackIssue &&
          path == other.path &&
          kind == other.kind &&
          detail == other.detail;

  @override
  String toString() => 'PackIssue($path, ${kind.name}: $detail)';
}

/// Classification of per-entry validation issues in a community pack.
enum PackIssueKind {
  unknownKey,
  invalidPlural,
  disallowedReference,
  fieldTooWide,
  invalidPlaceholder,
  invalidFormat,
}
