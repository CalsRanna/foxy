import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_details_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_enchant_proc_data_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_proc_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell_item_enchantment/spell_item_enchantment_detail_page.dart';

void main() {
  test('SpellProcEntity serializes all 16 AzerothCore spell_proc columns', () {
    expect(const SpellProcEntity().toJson().keys.toSet(), {
      'SpellId',
      'SchoolMask',
      'SpellFamilyName',
      'SpellFamilyMask0',
      'SpellFamilyMask1',
      'SpellFamilyMask2',
      'ProcFlags',
      'SpellTypeMask',
      'SpellPhaseMask',
      'HitMask',
      'AttributesMask',
      'DisableEffectsMask',
      'ProcsPerMinute',
      'Chance',
      'Cooldown',
      'Charges',
    });
  });

  test('QuestDetailsEntity serializes all 10 quest_details columns', () {
    expect(const QuestDetailsEntity().toJson().keys.toSet(), {
      'ID',
      'Emote1',
      'Emote2',
      'Emote3',
      'Emote4',
      'EmoteDelay1',
      'EmoteDelay2',
      'EmoteDelay3',
      'EmoteDelay4',
      'VerifiedBuild',
    });
  });

  test('SpellEnchantProcDataEntity serializes all 5 spell_enchant_proc_data columns', () {
    expect(const SpellEnchantProcDataEntity().toJson().keys.toSet(), {
      'entry',
      'customChance',
      'PPMChance',
      'procEx',
      'attributeMask',
    });
  });

  test('SpellItemEnchantmentDetailPage disables proc tab until record is persisted', () {
    expect(SpellItemEnchantmentDetailPage.disabledTabIndexes(null, 2), {1});
    expect(SpellItemEnchantmentDetailPage.disabledTabIndexes(0, 2), {1});
    expect(SpellItemEnchantmentDetailPage.disabledTabIndexes(10, 2), isEmpty);
  });
}
