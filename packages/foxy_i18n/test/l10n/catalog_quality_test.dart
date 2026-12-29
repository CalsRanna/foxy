import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('no official label is empty', () {
    final empty = LanguageTemplate.english.terms.entries
        .where(
          (entry) =>
              entry.value is String && (entry.value as String).trim().isEmpty,
        )
        .map((entry) => entry.key)
        .toList();
    expect(empty, isEmpty);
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

  test('a locale intl has no rules for still selects a branch', () {
    final pack = LanguageEdition.community('xx-YY', {
      'common.yaml':
          'results:\n  one: "{count} result"\n  other: "{count} results"',
    });
    expect(pack.texts.common.results(1), '1 result');
    expect(pack.texts.common.results(2), '2 results');
    expect(pack.report.unreachablePluralForms, isEmpty);
  });

  test('a branch the locale can never select is reported', () {
    final pack = LanguageEdition.community('en', {
      'common.yaml': 'results:\n  one: "{count} result"\n  few: "{count} few"\n  other: "{count} results"',
    });
    expect(pack.report.unreachablePluralForms, ['few']);
  });

  test('the export template offers every overridable reference', () {
    final template = LanguageTemplate.english.terms;
    expect(template['modules.itemDisplayInfo.fields.id'], 'ID');
    expect(template['modules.gameTele.fields.name'], 'Name');
    expect(
      template['modules.achievement.fields.descriptionLangZhCN'],
      'Description',
    );
  });

  test('catalogFiles groups entries by their exact source yaml paths', () {
    final files = LanguageTemplate.english.catalogFiles();
    expect(
      files.keys,
      containsAll([
        'common.yaml',
        'game/item.yaml',
        'modules/item_template.yaml',
      ]),
    );
    expect(
      ((files['modules/item_template.yaml']!['fields']
          as Map<String, Object>)['name']),
      'Name',
    );
  });

  test('catalog keys differ by more than case', () {
    final seen = <String, String>{};
    for (final key in LanguageTemplate.chinese.terms.keys) {
      final lower = key.toLowerCase();
      final previous = seen[lower];
      expect(
        previous,
        isNull,
        reason: '$previous and $key differ only by case',
      );
      seen[lower] = key;
    }
  });
}
