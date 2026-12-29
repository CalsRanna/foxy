import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_bonus_data_entity.g.dart';

/// Spell bonus data

@FoxyBriefEntity()
@FoxyFullEntity()
class SpellBonusDataEntity with _SpellBonusDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellBonusDataDirectBonus,
    description: FoxyDefaults.metadataSpellBonusDataDirectBonusDescription,
  )
  @FoxyFullField('direct_bonus')
  final double directBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellBonusDataDotBonus,
    description: FoxyDefaults.metadataSpellBonusDataDotBonusDescription,
  )
  @FoxyFullField('dot_bonus')
  final double dotBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellBonusDataApBonus,
    description: FoxyDefaults.metadataSpellBonusDataApBonusDescription,
  )
  @FoxyFullField('ap_bonus')
  final double apBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellBonusDataApDotBonus,
    description: FoxyDefaults.metadataSpellBonusDataApDotBonusDescription,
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
