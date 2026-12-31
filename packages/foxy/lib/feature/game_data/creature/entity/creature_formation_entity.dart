import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_formation_entity.g.dart';

typedef CreatureFormationRow = ({
  CreatureFormationEntity member,
  String templateName,
});

@FoxyBriefEntity()
@FoxyFullEntity(table: 'creature_formations')
class CreatureFormationEntity with _CreatureFormationEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureFormationLeaderGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('leaderGUID')
  final int leaderGuid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureFormationMemberGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('memberGUID', key: true)
  final int memberGuid;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureFormationDist,
    description: FoxyMetadataCreatureMessages.creatureFormationDistDescription,
  )
  @FoxyFullField('dist')
  final double dist;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureFormationAngle,
    description: FoxyMetadataCreatureMessages.creatureFormationAngleDescription,
  )
  @FoxyFullField('angle')
  final double angle;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureFormationGroupAI,
    flags: CreatureFlags.formationOptions,
  )
  @FoxyFullField('groupAI')
  final int groupAI;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureFormationPoint1,
    specialValues: {
      0: FoxyMetadataCreatureMessages.creatureFormationPoint1SpecialValues,
    },
    description:
        FoxyMetadataCreatureMessages.creatureFormationPoint1Description,
  )
  @FoxyFullField('point_1')
  final int point1;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureFormationPoint2,
    specialValues: {
      0: FoxyMetadataCreatureMessages.creatureFormationPoint1SpecialValues,
    },
    description:
        FoxyMetadataCreatureMessages.creatureFormationPoint2Description,
  )
  @FoxyFullField('point_2')
  final int point2;

  const CreatureFormationEntity({
    this.leaderGuid = 0,
    this.memberGuid = 0,
    this.dist = 0,
    this.angle = 0,
    this.groupAI = 0,
    this.point1 = 0,
    this.point2 = 0,
  });

  factory CreatureFormationEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureFormationEntityMixin.fromJson(json);

  bool get isLeader => leaderGuid == memberGuid;
}
