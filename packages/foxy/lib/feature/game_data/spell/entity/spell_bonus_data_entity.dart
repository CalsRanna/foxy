import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_bonus_data_entity.g.dart';

/// Spell bonus data

@FoxyBriefEntity()
@FoxyFullEntity()
class SpellBonusDataEntity with _SpellBonusDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellBonusDataDirectBonus,
    description: FoxyMetadataMessages.spellBonusDataDirectBonusDescription,
  )
  @FoxyFullField('direct_bonus')
  final double directBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellBonusDataDotBonus,
    description: FoxyMetadataMessages.spellBonusDataDotBonusDescription,
  )
  @FoxyFullField('dot_bonus')
  final double dotBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellBonusDataApBonus,
    description: FoxyMetadataMessages.spellBonusDataApBonusDescription,
  )
  @FoxyFullField('ap_bonus')
  final double apBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellBonusDataApDotBonus,
    description: FoxyMetadataMessages.spellBonusDataApDotBonusDescription,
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
