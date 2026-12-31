import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_bonus_data_entity.g.dart';

/// Spell bonus data

@FoxyBriefEntity()
@FoxyFullEntity()
class SpellBonusDataEntity with _SpellBonusDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.spellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellBonusDataDirectBonus,
    description: FoxyMetadataSpellMessages.spellBonusDataDirectBonusDescription,
  )
  @FoxyFullField('direct_bonus')
  final double directBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellBonusDataDotBonus,
    description: FoxyMetadataSpellMessages.spellBonusDataDotBonusDescription,
  )
  @FoxyFullField('dot_bonus')
  final double dotBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellBonusDataApBonus,
    description: FoxyMetadataSpellMessages.spellBonusDataApBonusDescription,
  )
  @FoxyFullField('ap_bonus')
  final double apBonus;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellBonusDataApDotBonus,
    description: FoxyMetadataSpellMessages.spellBonusDataApDotBonusDescription,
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
