import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'skill_line_ability_entity.g.dart';

/// SkillLineAbility — links spells to a skill line (recipes, training)
@FoxyBriefEntity()
@FoxyBriefField.text('spellNameEnUS')
@FoxyBriefField.text('spellNameZhCN')
@FoxyBriefField.text('spellDescriptionEnUS')
@FoxyBriefField.text('spellDescriptionZhCN')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity(table: 'foxy.dbc_skill_line_ability')
class SkillLineAbilityEntity with _SkillLineAbilityEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuSkillLineTitle,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('SkillLine', key: true)
  final int skillLine;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('Spell')
  final int spell;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.skillLineAbilityRaceMask,
    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
  )
  @FoxyFullField('RaceMask')
  final int raceMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.skillLineAbilityClassMask,
    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
  )
  @FoxyFullField('ClassMask')
  final int classMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.skillLineAbilityExcludeRace,
    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
  )
  @FoxyFullField('ExcludeRace')
  final int excludeRace;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.skillLineAbilityExcludeClass,
    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
  )
  @FoxyFullField('ExcludeClass')
  final int excludeClass;

  @FoxyBriefField()
  @FoxyFullField('MinSkillLineRank')
  final int minSkillLineRank;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.skillLineAbilitySupercededBySpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SupercededBySpell')
  final int supercededBySpell;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.skillLineAbilityAcquireMethod,
    values: SkillLineConstants.skillAcquireMethodOptions,
  )
  @FoxyFullField('AcquireMethod')
  final int acquireMethod;

  @FoxyFullField('TrivialSkillLineRankHigh')
  final int trivialSkillLineRankHigh;

  @FoxyFullField('TrivialSkillLineRankLow')
  final int trivialSkillLineRankLow;

  @FoxyFullField('CharacterPoints0')
  final int characterPoints0;

  @FoxyFullField('CharacterPoints1')
  final int characterPoints1;

  const SkillLineAbilityEntity({
    this.id = 0,
    this.skillLine = 0,
    this.spell = 0,
    this.raceMask = 0,
    this.classMask = 0,
    this.excludeRace = 0,
    this.excludeClass = 0,
    this.minSkillLineRank = 0,
    this.supercededBySpell = 0,
    this.acquireMethod = 0,
    this.trivialSkillLineRankHigh = 0,
    this.trivialSkillLineRankLow = 0,
    this.characterPoints0 = 0,
    this.characterPoints1 = 0,
  });

  factory SkillLineAbilityEntity.fromJson(Map<String, dynamic> json) =>
      _SkillLineAbilityEntityMixin.fromJson(json);
}

extension BriefSkillLineAbilityEntityDisplay on BriefSkillLineAbilityEntity {
  String get displaySpellDescription => spellDescriptionZhCN.isNotEmpty
      ? spellDescriptionZhCN
      : spellDescriptionEnUS;

  String get displaySpellName =>
      spellNameZhCN.isNotEmpty ? spellNameZhCN : spellNameEnUS;
}
