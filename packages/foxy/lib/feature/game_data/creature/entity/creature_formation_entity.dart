import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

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
    FoxyDefaults.metadataCreatureFormationLeaderGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('leaderGUID')
  final int leaderGuid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureFormationMemberGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('memberGUID', key: true)
  final int memberGuid;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureFormationDist,
    description: FoxyDefaults.metadataCreatureFormationDistDescription,
  )
  @FoxyFullField('dist')
  final double dist;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureFormationAngle,
    description: FoxyDefaults.metadataCreatureFormationAngleDescription,
  )
  @FoxyFullField('angle')
  final double angle;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureFormationGroupAI,
    flags: CreatureFlags.formationOptions,
  )
  @FoxyFullField('groupAI')
  final int groupAI;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureFormationPoint1,
    specialValues: {
      0: FoxyDefaults.metadataCreatureFormationPoint1SpecialValues,
    },
    description: FoxyDefaults.metadataCreatureFormationPoint1Description,
  )
  @FoxyFullField('point_1')
  final int point1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureFormationPoint2,
    specialValues: {
      0: FoxyDefaults.metadataCreatureFormationPoint1SpecialValues,
    },
    description: FoxyDefaults.metadataCreatureFormationPoint2Description,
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
