import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_on_kill_reputation_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'creature_onkill_reputation')
class CreatureOnKillReputationEntity with _CreatureOnKillReputationEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureDefaultTrainerCreatureId,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('creature_id', key: true)
  final int creatureID;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureOnKillReputationRewOnKillRepFaction1,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewOnKillRepFaction1')
  final int rewOnKillRepFaction1;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureOnKillReputationRewOnKillRepFaction2,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewOnKillRepFaction2')
  final int rewOnKillRepFaction2;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureOnKillReputationMaxStanding1,
    values: CreatureEnums.maxStandingOptions,
    description:
        FoxyMetadataMessages.creatureOnKillReputationMaxStanding1Description,
  )
  @FoxyFullField('MaxStanding1')
  final int maxStanding1;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureOnKillReputationMaxStanding2,
    values: CreatureEnums.maxStandingOptions,
    description:
        FoxyMetadataMessages.creatureOnKillReputationMaxStanding2Description,
  )
  @FoxyFullField('MaxStanding2')
  final int maxStanding2;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureOnKillReputationIsTeamAward1,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyMetadataMessages.creatureOnKillReputationIsTeamAward1Description,
  )
  @FoxyFullField('IsTeamAward1')
  final bool isTeamAward1;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureOnKillReputationIsTeamAward2,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyMetadataMessages.creatureOnKillReputationIsTeamAward2Description,
  )
  @FoxyFullField('IsTeamAward2')
  final bool isTeamAward2;

  @FoxyBriefField()
  @FoxyFullField('RewOnKillRepValue1')
  final double rewOnKillRepValue1;

  @FoxyBriefField()
  @FoxyFullField('RewOnKillRepValue2')
  final double rewOnKillRepValue2;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureOnKillReputationTeamDependent,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyMetadataMessages.creatureOnKillReputationTeamDependentDescription,
  )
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
