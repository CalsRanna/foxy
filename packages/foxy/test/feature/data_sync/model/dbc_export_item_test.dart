import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  final definition = DbcDefinitions.byTable['dbc_spell_duration']!;

  group('DbcExportItem', () {
    test('Successful counts cover empty and populated tables', () {
      final empty = DbcExportItem(definition: definition, recordCount: 0);
      final filled = DbcExportItem(definition: definition, recordCount: 12);

      expect(empty.countFailed, isFalse);
      expect(empty.canSelect, isTrue);
      expect(empty.countLabel(FoxyTexts.chinese), '空表');

      expect(filled.countLabel(FoxyTexts.chinese), '12 条');
      expect(filled.countLabel(FoxyTexts.english), '12 rows');
      expect(filled.canSelect, isTrue);
    });

    test(
      'A failed count disables selection and displays the count-failed label',
      () {
        final failed = DbcExportItem(
          definition: definition,
          countError: 'Table not found',
          selected: false,
        );

        expect(failed.countFailed, isTrue);
        expect(failed.canSelect, isFalse);
        expect(failed.countLabel(FoxyTexts.chinese), '计数失败');
        expect(failed.selected, isFalse);
      },
    );

    test('copyWith retains countError and recordCount', () {
      final failed = DbcExportItem(
        definition: definition,
        countError: 'boom',
        selected: false,
      );
      final toggled = failed.copyWith(selected: true);

      expect(FoxyTexts.chinese.resolve(toggled.countFailureMessage!), 'boom');
      expect(toggled.recordCount, isNull);
      expect(toggled.selected, isTrue);
    });
  });
}
