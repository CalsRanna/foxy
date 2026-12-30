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
    FoxyConstMessages.metadataCreatureFormationLeaderGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('leaderGUID')
  final int leaderGuid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureFormationMemberGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('memberGUID', key: true)
  final int memberGuid;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureFormationDist,
    description: FoxyConstMessages.metadataCreatureFormationDistDescription,
  )
  @FoxyFullField('dist')
  final double dist;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureFormationAngle,
    description: FoxyConstMessages.metadataCreatureFormationAngleDescription,
  )
  @FoxyFullField('angle')
  final double angle;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureFormationGroupAI,
    flags: CreatureFlags.formationOptions,
  )
  @FoxyFullField('groupAI')
  final int groupAI;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureFormationPoint1,
    specialValues: {
      0: FoxyConstMessages.metadataCreatureFormationPoint1SpecialValues,
    },
    description: FoxyConstMessages.metadataCreatureFormationPoint1Description,
  )
  @FoxyFullField('point_1')
  final int point1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureFormationPoint2,
    specialValues: {
      0: FoxyConstMessages.metadataCreatureFormationPoint1SpecialValues,
    },
    description: FoxyConstMessages.metadataCreatureFormationPoint2Description,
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
