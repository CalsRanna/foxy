import 'package:foxy_i18n/src/l10n/foxy_message.dart';
import 'package:foxy_i18n/src/l10n/foxy_message_accessors.dart';
import 'package:foxy_i18n/src/l10n/foxy_message_ids.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_zh.dart';

/// One immutable built-in language selection.
final class FoxyTexts extends FoxyMessageAccessors<String> {
  static const msg = FoxyMessageAccessors.msg;
  static final chinese = FoxyTexts._(
    const _Table('zh-CN', FoxyTranslationsZh.entries),
  );
  static final english = FoxyTexts._(
    const _Table('en-US', FoxyTranslationsEn.entries),
  );

  final _Table _table;

  FoxyTexts._(this._table) : super.forRenderer(_table.render);

  String get locale => _table.locale;

  String resolve(FoxyMessage message) =>
      message.literal ?? _table.render(message.id!, message.args);

  String resolveOr(FoxyMessage? message, String fallback) =>
      message == null ? fallback : resolve(message);
}

final class _Table {
  final String locale;
  final List<Object> entries;

  const _Table(this.locale, this.entries);

  String render(FoxyMessageId id, [List<Object> args = const []]) {
    final entry = entries[id.index];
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
          result.write(value.literal ?? render(value.id!, value.args));
        } else {
          result.write(value);
        }
      } else {
        result.write(part);
      }
    }
    return result.toString();
  }

  Object _selectPlural(
    Map<String, Object> forms,
    FoxyMessageId id,
    List<Object> args,
  ) {
    final category = (args[id.pluralSlot!] as int) == 1 ? 'one' : 'other';
    return forms[category] ?? forms['other']!;
  }
}
