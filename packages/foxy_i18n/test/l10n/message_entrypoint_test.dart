import 'package:foxy_i18n/message.dart';
import 'package:test/test.dart';

/// Verifies that `package:foxy_i18n/message.dart` exposes compile-time message
/// identities without pulling in the runtime catalog, `intl`, or `yaml`.
void main() {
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
