import 'package:foxy_i18n/src/l10n/language_report.dart';
import 'package:foxy_i18n/src/l10n/language_schema.dart';

/// Foxy-specific catalog conventions shared by generation, import and display.
abstract final class FoxyCatalogRules {
  static const _staticNamespaces = {'metadata', 'filters', 'uiDefaults'};
  static final _filterLabel = RegExp(
    r'^[^\s()\uFF08\uFF09]+(?: [^\s()\uFF08\uFF09]+)*\uFF08[A-Za-z0-9_ /.]+\uFF09$',
  );

  // Match the form label budget before any community text reaches Flutter.
  static final _wide = RegExp(
    r'[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff\u{20000}-\u{2fa1f}\u3000-\u303f\uff01-\uff60]',
    unicode: true,
  );

  /// Static definitions are consumed through FoxyMsg, including numeric keys.
  static bool constantsOnly(String path) =>
      path.startsWith('game.') ||
      _staticNamespaces.contains(path.split('.').first);

  static bool fitsField(String source) {
    final label = source.replaceAll(RegExp(r'[ \t\r\n]'), '');
    final width = label.runes.length + _wide.allMatches(label).length;
    return width > 0 && width <= 12 && !source.contains('\n');
  }

  static bool isFieldLabel(String path) => path.contains('.fields.');

  static void validateBase(LanguageTerm term, String? text) {
    final path = term.path;
    if (path.startsWith('filters.') &&
        (text == null || !_filterLabel.hasMatch(text))) {
      throw FormatException('Invalid filter label format: $path');
    }
    if (!constantsOnly(path)) return;
    if (term.names.isNotEmpty ||
        (term.ref != null && !path.startsWith('game.'))) {
      throw FormatException('Expected static metadata: $path');
    }
  }

  static void validateTemplate(String path, String text) {
    if (isFieldLabel(path) &&
        !fitsField(text.replaceAll(LanguageSchema.parameter, '0'))) {
      throw PackFormatException(
        PackIssueKind.fieldTooWide,
        'Invalid field label width: $path',
      );
    }
  }
}
