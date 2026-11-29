import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';

part 'spell_enchant_proc_data_entity.g.dart';

/// Weapon enchantment proc overrides (`spell_enchant_proc_data`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'spell_enchant_proc_data')
class SpellEnchantProcDataEntity with _SpellEnchantProcDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '法术附魔',
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFullField('customChance')
  final int customChance;

  @FoxyBriefField()
  @FoxyFullField('PPMChance')
  final double ppmChance;

  @FoxyFieldMeaning.flags('命中结果掩码', flags: SpellFlags.spellProcHitMaskOptions)
  @FoxyFullField('procEx')
  final int procEx;

  @FoxyFieldMeaning.flags(
    '附魔触发属性',
    flags: SpellFlags.enchantProcAttributeMaskOptions,
  )
  @FoxyFullField('attributeMask')
  final int attributeMask;

  const SpellEnchantProcDataEntity({
    this.entry = 0,
    this.customChance = 0,
    this.ppmChance = 0,
    this.procEx = 0,
    this.attributeMask = 0,
  });

  factory SpellEnchantProcDataEntity.fromJson(Map<String, dynamic> json) =>
      _SpellEnchantProcDataEntityMixin.fromJson(json);
}
