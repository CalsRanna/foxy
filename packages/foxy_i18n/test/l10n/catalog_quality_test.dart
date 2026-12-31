import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_zh.dart';
import 'package:test/test.dart';

void main() {
  test('no official entry or branch is empty', () {
    for (final entries in [
      FoxyTranslationsZh.entries,
      FoxyTranslationsEn.entries,
    ]) {
      expect(entries.length, FoxyMessageId.values.length);
      for (final (index, entry) in entries.indexed) {
        final path = FoxyMessageId.values[index].path;
        _expectNonEmptyEntry(entry, path);
      }
    }
    expect(FoxyTexts.english.common.pagination.page, 'Page');
  });

  test('English catalog has no unexpected CJK characters or punctuation', () {
    final matchedAllowed = <String>{};
    for (final (index, entry) in FoxyTranslationsEn.entries.indexed) {
      final path = FoxyMessageId.values[index].path;
      for (final text in _literalSegments(entry)) {
        if (!_cjk.hasMatch(text)) continue;
        if (_allowedEnglishCjkPaths.contains(path)) {
          matchedAllowed.add(path);
          continue;
        }
        fail('Unexpected CJK character or punctuation in en-US $path: "$text"');
      }
    }
    expect(
      matchedAllowed,
      _allowedEnglishCjkPaths,
      reason: 'Remove stale paths from _allowedEnglishCjkPaths',
    );
  });

  test(
    'every pluralized English entry has distinct one and other branches',
    () {
      var pluralMapCount = 0;
      for (final (index, entry) in FoxyTranslationsEn.entries.indexed) {
        if (entry is! Map<String, Object>) continue;
        pluralMapCount++;
        final id = FoxyMessageId.values[index];
        expect(
          id.pluralSlot,
          isNotNull,
          reason: 'Plural map at ${id.path} must declare a pluralSlot',
        );
        expect(entry.keys.toSet(), {
          'one',
          'other',
        }, reason: 'Plural map at ${id.path} must define both one and other');
        final one = entry['one']!;
        final other = entry['other']!;
        _expectNonEmptyEntry(one, '${id.path}.one');
        _expectNonEmptyEntry(other, '${id.path}.other');
        expect(
          _templateSignature(one),
          isNot(_templateSignature(other)),
          reason:
              'Plural branches at ${id.path} should differ for one vs other',
        );

        final maxSlot = _maxArgSlot(entry);
        final singularArgs = List<Object>.generate(
          maxSlot + 1,
          (slot) => slot == id.pluralSlot ? 1 : 'x',
        );
        final pluralArgs = List<Object>.generate(
          maxSlot + 1,
          (slot) => slot == id.pluralSlot ? 2 : 'x',
        );
        final singularText = FoxyTexts.english.resolve(
          FoxyMessage.create(id, singularArgs),
        );
        final pluralText = FoxyTexts.english.resolve(
          FoxyMessage.create(id, pluralArgs),
        );
        expect(singularText.trim(), isNotEmpty, reason: id.path);
        expect(pluralText.trim(), isNotEmpty, reason: id.path);
        expect(
          singularText,
          isNot(pluralText),
          reason: 'Rendered singular/plural text matched for ${id.path}',
        );
      }
      expect(pluralMapCount, greaterThanOrEqualTo(6));
    },
  );

  test('catalog keys differ by more than case', () {
    final seen = <String, String>{};
    for (final id in FoxyMessageId.values) {
      final lower = id.path.toLowerCase();
      final previous = seen[lower];
      expect(
        previous,
        isNull,
        reason: '$previous and ${id.path} differ only by case',
      );
      seen[lower] = id.path;
    }
  });
}

/// English catalog paths that intentionally display a native Chinese autonym.
const _allowedEnglishCjkPaths = {'language.officialZh'};

/// Matches CJK ideographs, CJK punctuation (U+3000-303F), and full-width
/// punctuation (U+FF00-FFEF), consistent with `english_comments` and
/// `no_hardcoded_chinese_texts`.
final _cjk = RegExp(
  r'[\p{Script=Han}\u3000-\u303F\uFF00-\uFFEF]',
  unicode: true,
);

void _expectNonEmptyEntry(Object entry, String path) {
  switch (entry) {
    case String():
      expect(entry.trim(), isNotEmpty, reason: 'Empty entry at $path');
    case List<Object>():
      expect(entry, isNotEmpty, reason: 'Empty template parts at $path');
      final hasVisibleContent = entry.any(
        (part) => part is int || (part is String && part.trim().isNotEmpty),
      );
      expect(hasVisibleContent, isTrue, reason: 'Blank template at $path');
    case Map<String, Object>():
      expect(entry, isNotEmpty, reason: 'Empty plural map at $path');
      for (final branch in entry.entries) {
        _expectNonEmptyEntry(branch.value, '$path.${branch.key}');
      }
    default:
      fail('Unexpected compiled entry type at $path: ${entry.runtimeType}');
  }
}

Iterable<String> _literalSegments(Object entry) sync* {
  switch (entry) {
    case String():
      yield entry;
    case List<Object>():
      for (final part in entry) {
        if (part is String) yield part;
      }
    case Map<String, Object>():
      for (final value in entry.values) {
        yield* _literalSegments(value);
      }
  }
}

int _maxArgSlot(Object entry) {
  var maxSlot = -1;
  switch (entry) {
    case List<Object>():
      for (final part in entry) {
        if (part is int && part > maxSlot) maxSlot = part;
      }
    case Map<String, Object>():
      for (final value in entry.values) {
        final slot = _maxArgSlot(value);
        if (slot > maxSlot) maxSlot = slot;
      }
  }
  return maxSlot;
}

String _templateSignature(Object entry) => switch (entry) {
  String() => entry,
  List<Object>() =>
    entry.map((part) => part is int ? '{#$part}' : part as String).join(),
  _ => entry.toString(),
};
