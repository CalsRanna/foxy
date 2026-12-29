import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_entity.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test(
    'All three related DBC definitions match the 3.3.5a physical formats',
    () {
      final visuals = DbcDefinitions.byTable['dbc_item_visuals']!;
      expect(visuals.fileName, 'ItemVisuals.dbc');
      expect(visuals.schema.format, 'niiiii');
      expect(visuals.schema.fields, hasLength(6));

      final effects = DbcDefinitions.byTable['dbc_item_visual_effects']!;
      expect(effects.fileName, 'ItemVisualEffects.dbc');
      expect(effects.schema.format, 'ns');
      expect(effects.schema.fields, hasLength(2));

      final conditions =
          DbcDefinitions.byTable['dbc_spell_item_enchantment_condition']!;
      expect(conditions.fileName, 'SpellItemEnchantmentCondition.dbc');
      expect(conditions.schema.format, 'nbbbbbiiiiibbbbbbbbbbiiiiibbbbb');
      expect(conditions.schema.fields, hasLength(31));
    },
  );

  test('Effect types map to labels and unknown values fall back', () {
    const item = BriefSpellItemEnchantmentEntity(effect0: 1);
    expect(FoxyTexts.chinese.resolve(item.effect0Label), '战斗触发法术');
    expect(
      FoxyTexts.chinese.resolve(
        const BriefSpellItemEnchantmentEntity(effect0: 99).effect0Label,
      ),
      '99',
    );
  });
}
