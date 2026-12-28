import 'package:foxy_annotation/foxy_annotation.dart';

part 'spell_bonus_data_entity.g.dart';

/// Spell bonus data

@FoxyBriefEntity()
@FoxyFullEntity()
class SpellBonusDataEntity with _SpellBonusDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('法术', table: 'foxy.dbc_spell', column: 'ID')
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '直接法强加成',
    description: '直接伤害/治疗的法术强度加成系数；-1 表示禁用默认法强加成，0 表示走核心默认公式，正数按倍率覆盖。',
  )
  @FoxyFullField('direct_bonus')
  final double directBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '周期法强加成',
    description: 'DoT/HoT 每跳的法术强度加成系数；-1 禁用默认加成，0 走核心默认公式，正数按倍率覆盖。',
  )
  @FoxyFullField('dot_bonus')
  final double dotBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '直接攻强加成',
    description: '直接伤害/治疗的攻击强度加成系数；-1 禁用默认加成，0 走核心默认公式，正数按倍率覆盖。',
  )
  @FoxyFullField('ap_bonus')
  final double apBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '周期攻强加成',
    description: 'DoT/HoT 每跳的攻击强度加成系数；-1 禁用默认加成，0 走核心默认公式，正数按倍率覆盖。',
  )
  @FoxyFullField('ap_dot_bonus')
  final double apDotBonus;

  @FoxyBriefField()
  @FoxyFullField('comments')
  final String comments;

  const SpellBonusDataEntity({
    this.entry = 0,
    this.directBonus = 0.0,
    this.dotBonus = 0.0,
    this.apBonus = 0.0,
    this.apDotBonus = 0.0,
    this.comments = '',
  });

  factory SpellBonusDataEntity.fromJson(Map<String, dynamic> json) =>
      _SpellBonusDataEntityMixin.fromJson(json);
}
