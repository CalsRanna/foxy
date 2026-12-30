import 'package:foxy_i18n/message.dart';
import 'package:test/test.dart';

/// Verifies that `package:foxy_i18n/message.dart` exposes compile-time message
/// identities without pulling in the runtime catalog tables.
void main() {
  test(
    'typed messages need no catalog, including fields and nested reasons',
    () {
      const msg = FoxyMessageAccessors.msg;
      expect(msg.common.save, FoxyConstMessages.commonSave);
      expect(
        msg.common.results(2),
        const FoxyMessage.of(FoxyMessageId.commonResults, [2]),
      );
      final failure = msg.errors.saveFailed(msg.errors.duplicateKey);
      expect(failure.id, FoxyMessageId.errorsSaveFailed);
      expect(failure.args, [FoxyConstMessages.errorsDuplicateKey]);
      expect(() => failure.args.clear(), throwsUnsupportedError);
      final archiveError = msg.assets.noLocaleArchives(
        folders: 'zhCN',
        clientDir: '/wow',
      );
      expect(archiveError.id, FoxyMessageId.assetsNoLocaleArchives);
      expect(archiveError.args, ['/wow', 'zhCN']);
      expect(
        msg.modules.itemTemplate.fields.firstType('3'),
        isA<FoxyMessage>(),
      );
    },
  );

  test('message entrypoint supports const FoxyMessage', () {
    const save = FoxyConstMessages.commonSave;
    const field = FoxyConstMessages.modulesItemTemplateFieldsName;
    const direct = FoxyMessage.of(FoxyMessageId.commonSave);
    const directField = FoxyMessage.of(
      FoxyMessageId.modulesItemTemplateFieldsName,
    );

    expect(save, direct);
    expect(field, directField);
    expect(save.id, FoxyMessageId.commonSave);
    expect(save.key, 'common.save');
    expect(field.key, 'modules.itemTemplate.fields.name');
  });
}
