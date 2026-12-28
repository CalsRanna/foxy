import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'spell_enchant_proc_data_entity.g.dart';

/// Weapon enchantment proc overrides (`spell_enchant_proc_data`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'spell_enchant_proc_data')
class SpellEnchantProcDataEntity with _SpellEnchantProcDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '物品附魔',
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '自定义触发几率',
    specialValues: {0: '使用 PPM 或默认几率'},
    description: '固定触发百分比（0–100）；填 0 时优先使用 PPMChance 或核心默认几率。',
  )
  @FoxyFullField('customChance')
  final int customChance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '每分钟触发率',
    description: '每分钟期望触发次数（PPM），按武器攻速自动换算单次触发率。',
  )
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
