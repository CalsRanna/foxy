import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_zh.dart';
import 'package:test/test.dart';

void main() {
  test('no official label is empty', () {
    for (final entries in [
      FoxyTranslationsZh.entries,
      FoxyTranslationsEn.entries,
    ]) {
      for (final (index, entry) in entries.indexed) {
        if (entry is String) {
          expect(
            entry.trim(),
            isNotEmpty,
            reason: 'Empty entry at ${FoxyMessageId.values[index].path}',
          );
        }
      }
    }
    expect(FoxyTexts.english.common.pagination.page, 'Page');
  });

  test('every plural entry has a singular branch', () {
    final en = FoxyTexts.english;
    expect(en.sync.skipped.emptyTables(1), ', skipped 1 empty table');
    expect(en.sync.skipped.emptyTables(2), ', skipped 2 empty tables');
    expect(en.sync.skipped.files(1), ', skipped 1 file');
    expect(en.sync.skipped.files(2), ', skipped 2 files');
    expect(en.sync.skipped.existing(1), ', skipped 1 existing icon');
    expect(en.sync.skipped.existing(2), ', skipped 2 existing icons');
    expect(en.feedback.errorLogIncluded(1), contains('1 line,'));
    expect(en.feedback.errorLogIncluded(2), contains('2 lines,'));
  });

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
