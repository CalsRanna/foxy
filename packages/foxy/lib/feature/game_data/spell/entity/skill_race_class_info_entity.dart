import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'skill_race_class_info_entity.g.dart';

/// SkillRaceClassInfo — race/class restrictions and tier reference per skill
@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_skill_race_class_info')
class SkillRaceClassInfoEntity with _SkillRaceClassInfoEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuSkillLineTitle,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('SkillID', key: true)
  final int skillId;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSkillLineAbilityRaceMask,
    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
  )
  @FoxyFullField('RaceMask')
  final int raceMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSkillLineAbilityClassMask,
    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
  )
  @FoxyFullField('ClassMask')
  final int classMask;

  @FoxyBriefField()
  @FoxyFullField('Flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFullField('MinLevel')
  final int minLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSkillRaceClassInfoSkillTierId,
    table: 'foxy.dbc_skill_tiers',
    column: 'ID',
  )
  @FoxyFullField('SkillTierID')
  final int skillTierId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSkillRaceClassInfoSkillCostIndex,
    table: 'foxy.dbc_skill_costs_data',
    column: 'ID',
  )
  @FoxyFullField('SkillCostIndex')
  final int skillCostIndex;

  const SkillRaceClassInfoEntity({
    this.id = 0,
    this.skillId = 0,
    this.raceMask = 0,
    this.classMask = 0,
    this.flags = 0,
    this.minLevel = 0,
    this.skillTierId = 0,
    this.skillCostIndex = 0,
  });

  factory SkillRaceClassInfoEntity.fromJson(Map<String, dynamic> json) =>
      _SkillRaceClassInfoEntityMixin.fromJson(json);
}
