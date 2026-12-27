import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'creature_on_kill_reputation_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'creature_onkill_reputation')
class CreatureOnKillReputationEntity with _CreatureOnKillReputationEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('生物', table: 'creature_template', column: 'entry')
  @FoxyFullField('creature_id', key: true)
  final int creatureID;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('阵营1', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RewOnKillRepFaction1')
  final int rewOnKillRepFaction1;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('阵营2', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RewOnKillRepFaction2')
  final int rewOnKillRepFaction2;

  @FoxyFieldMeaning.enumValues(
    '最高声望 1',
    values: CreatureEnums.maxStandingOptions,
  )
  @FoxyFullField('MaxStanding1')
  final int maxStanding1;

  @FoxyFieldMeaning.enumValues(
    '最高声望 2',
    values: CreatureEnums.maxStandingOptions,
  )
  @FoxyFullField('MaxStanding2')
  final int maxStanding2;

  @FoxyFieldMeaning.enumValues('包括声望组 1', values: CreatureEnums.booleanOptions)
  @FoxyFullField('IsTeamAward1')
  final bool isTeamAward1;

  @FoxyFieldMeaning.enumValues('包括声望组 2', values: CreatureEnums.booleanOptions)
  @FoxyFullField('IsTeamAward2')
  final bool isTeamAward2;

  @FoxyBriefField()
  @FoxyFullField('RewOnKillRepValue1')
  final double rewOnKillRepValue1;

  @FoxyBriefField()
  @FoxyFullField('RewOnKillRepValue2')
  final double rewOnKillRepValue2;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('区分阵营', values: CreatureEnums.booleanOptions)
  @FoxyFullField('TeamDependent')
  final int teamDependent;

  const CreatureOnKillReputationEntity({
    this.creatureID = 0,
    this.rewOnKillRepFaction1 = 0,
    this.rewOnKillRepFaction2 = 0,
    this.maxStanding1 = 0,
    this.maxStanding2 = 0,
    this.isTeamAward1 = false,
    this.isTeamAward2 = false,
    this.rewOnKillRepValue1 = 0.0,
    this.rewOnKillRepValue2 = 0.0,
    this.teamDependent = 0,
  });

  factory CreatureOnKillReputationEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureOnKillReputationEntityMixin.fromJson(json);
}
