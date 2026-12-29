import 'package:foxy_i18n/src/l10n/foxy_catalog_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_catalog_rules.dart';
import 'package:foxy_i18n/src/l10n/foxy_catalog_zh.dart';
import 'package:foxy_i18n/src/l10n/foxy_message.dart';
import 'package:foxy_i18n/src/l10n/foxy_terms.dart';
import 'package:foxy_i18n/src/l10n/foxy_text_id.dart';
import 'package:foxy_i18n/src/l10n/language_compiler.dart';
import 'package:foxy_i18n/src/l10n/language_plurals.dart';
import 'package:foxy_i18n/src/l10n/language_report.dart';
import 'package:foxy_i18n/src/l10n/language_schema.dart';

part 'foxy_texts_lookups.g.dart';
part 'language_edition.dart';
part 'language_template.dart';

/// One immutable selection. The widget tree replaces this object on every
/// switch, including switches between two packs with the same locale.
final class FoxyTexts extends FoxyTerms<String> {
  static const msg = FoxyTerms.msg;
  static final chinese = FoxyTexts._(_Table('zh-CN', FoxyCatalogZh.entries));
  static final english = FoxyTexts._(_Table('en-US', FoxyCatalogEn.entries));

  final _Table _table;

  FoxyTexts._(this._table) : super.forRenderer(_table.render);

  String get fallbackLocale => _table.fallback?.locale ?? 'zh-CN';
  String get locale => _table.locale;

  String resolve(FoxyMessage message) =>
      message.literal ?? _table.render(message.id!, message.args);

  String resolveField(FoxyFieldLabel label) {
    final literal = label.literal;
    if (literal != null) return literal;
    return _table.render(label.id!, label.args);
  }

  String resolveOr(FoxyMessage? message, String fallback) =>
      message == null ? fallback : resolve(message);

  /// Resolves a catalog path (or legacy alias) into a [FoxyMessage], returning
  /// `null` when unknown instead of throwing.
  static FoxyMessage? byPath(String path, [List<Object> arguments = const []]) {
    final schema = LanguageEdition._schema;
    final slot = schema.slots[schema.aliases[path] ?? path];
    if (slot == null) return null;
    return FoxyMessage.create(FoxyTextId.values[slot], arguments);
  }
}

final class _Table {
  final String locale;
  final _Table? fallback;
  final List<Object?> entries;

  const _Table(this.locale, this.entries, {this.fallback});

  String render(FoxyTextId id, [List<Object> args = const []]) =>
      _tryRender(id, args) ??
      fallback?._tryRender(id, args) ??
      FoxyTexts.chinese._table._tryRender(id, args)!;

  Object _selectPlural(
    Map<String, Object> forms,
    FoxyTextId id,
    List<Object> args,
  ) {
    final category = LanguagePlurals.category(
      locale,
      args[id.pluralSlot!] as int,
    );
    return forms[category] ?? forms['other']!;
  }

  String? _tryRender(FoxyTextId id, List<Object> args) {
    final entry = entries[id.index];
    if (entry == null) return null;
    final selected = switch (entry) {
      Map<String, Object> forms => _selectPlural(forms, id, args),
      _ => entry,
    };
    if (selected is String) return selected;
    final parts = selected as List<Object>;
    final result = StringBuffer();
    for (final part in parts) {
      if (part is int) {
        final value = args[part];
        if (value is FoxyMessage) {
          if (value.literal != null) {
            result.write(value.literal);
          } else {
            // Only the outer call may fall back to another language.
            final text = _tryRender(value.id!, value.args);
            if (text == null) return null;
            result.write(text);
          }
        } else {
          result.write(value);
        }
      } else {
        result.write(part);
      }
    }
    final text = result.toString();
    if (id.isField &&
        !identical(this, FoxyTexts.chinese._table) &&
        !FoxyCatalogRules.fitsField(text)) {
      return null;
    }
    return text;
  }
}
