import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'player_create_info_skill_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('skillName')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity(table: 'playercreateinfo_skills')
class PlayerCreateInfoSkillEntity with _PlayerCreateInfoSkillEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSkillLineAbilityRaceMask,
    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
  )
  @FoxyFullField('raceMask', key: true)
  final int raceMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSkillLineAbilityClassMask,
    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
  )
  @FoxyFullField('classMask', key: true)
  final int classMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataPlayerCreateInfoSkillSkill,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('skill', key: true)
  final int skill;

  @FoxyBriefField()
  @FoxyFullField('rank')
  final int rank;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const PlayerCreateInfoSkillEntity({
    this.raceMask = 0,
    this.classMask = 0,
    this.skill = 0,
    this.rank = 0,
    this.comment = '',
  });

  factory PlayerCreateInfoSkillEntity.fromJson(Map<String, dynamic> json) =>
      _PlayerCreateInfoSkillEntityMixin.fromJson(json);
}

extension BriefPlayerCreateInfoSkillEntityLabel
    on BriefPlayerCreateInfoSkillEntity {
  /// Matching class labels, with the raw mask as a fallback.
  String get classMaskLabel => classMaskText(FoxyTexts.chinese);

  /// Matching race labels, with the raw mask as a fallback.
  String get raceMaskLabel => raceMaskText(FoxyTexts.chinese);

  String classMaskText(FoxyTexts texts) => FlagItem.maskLabel(
    classMask,
    PlayerCreateInfoConstants.playerCreateClassMaskFlags,
    translate: texts.definition,
  );

  String raceMaskText(FoxyTexts texts) => FlagItem.maskLabel(
    raceMask,
    PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
    translate: texts.definition,
  );
}
