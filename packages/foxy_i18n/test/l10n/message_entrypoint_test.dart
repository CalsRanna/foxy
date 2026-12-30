import 'package:foxy_i18n/message.dart';
import 'package:test/test.dart';

/// Verifies that `package:foxy_i18n/message.dart` exposes compile-time message
/// identities without pulling in the runtime catalog tables.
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
      final archiveError = msg.assets.noLocaleArchives(
        folders: 'zhCN',
        clientDir: '/wow',
      );
      expect(archiveError.id, FoxyTextId.assetsNoLocaleArchives);
      expect(archiveError.args, ['/wow', 'zhCN']);
      expect(
        msg.modules.itemTemplate.fields.firstType('3'),
        isA<FoxyMessage>(),
      );
    },
  );

  test('message entrypoint supports const FoxyMessage', () {
    const save = FoxyMsg.commonSave;
    const field = FoxyMsg.modulesItemTemplateFieldsName;
    const direct = FoxyMessage.of(FoxyTextId.commonSave);
    const directField = FoxyMessage.of(
      FoxyTextId.modulesItemTemplateFieldsName,
    );

    expect(save, direct);
    expect(field, directField);
    expect(save.id, FoxyTextId.commonSave);
    expect(save.key, 'common.save');
    expect(field.key, 'modules.itemTemplate.fields.name');
  });
}
