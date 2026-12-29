import 'package:foxy_i18n/message.dart';
import 'package:test/test.dart';

/// Verifies that `package:foxy_i18n/message.dart` exposes compile-time message
/// identities without pulling in the runtime catalog, `intl`, or `yaml`.
void main() {
  test(
    'typed messages need no catalog, including fields and nested reasons',
    () {
      const msg = FoxyTerms.msg;
      expect(msg.common.save, FoxyMsg.commonSave);
      expect(
        msg.common.results(2),
        const FoxyMessage.of(FoxyTextId.commonResults, [2]),
      );
      final failure = msg.errors.saveFailed(msg.errors.duplicateKey);
      expect(failure.id, FoxyTextId.errorsSaveFailed);
      expect(failure.args, [FoxyMsg.errorsDuplicateKey]);
      expect(() => failure.args.clear(), throwsUnsupportedError);
      final report = msg.language.report(total: 9, current: 3, invalid: 1);
      expect(report.id, FoxyTextId.languageReport);
      expect(report.args, [3, 1, 9]);
      expect(
        msg.modules.itemTemplate.fields.firstType('3'),
        isA<FoxyFieldLabel>(),
      );
    },
  );

  test('message entrypoint supports const FoxyMessage and FoxyFieldLabel', () {
    const save = FoxyMsg.commonSave;
    const field = FoxyMsg.modulesItemTemplateFieldsName;
    const direct = FoxyMessage.of(FoxyTextId.commonSave);
    const directField = FoxyFieldLabel.of(
      FoxyTextId.modulesItemTemplateFieldsName,
    );

    expect(save, direct);
    expect(field, directField);
    expect(field, isA<FoxyFieldLabel>());
    expect(save.id, FoxyTextId.commonSave);
    expect(save.key, 'common.save');
    expect(field.id!.isField, isTrue);
  });
}
