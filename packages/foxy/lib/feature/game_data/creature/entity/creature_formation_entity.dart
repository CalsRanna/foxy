import 'package:foxy_annotation/foxy_annotation.dart';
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
  @FoxyFieldMeaning.reference('队长实例', table: 'creature', column: 'guid')
  @FoxyFullField('leaderGUID')
  final int leaderGuid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('成员实例', table: 'creature', column: 'guid')
  @FoxyFullField('memberGUID', key: true)
  final int memberGuid;

  @FoxyFullField('dist')
  final double dist;

  @FoxyFullField('angle')
  final double angle;

  @FoxyFieldMeaning.flags('编队行为', flags: CreatureFlags.formationOptions)
  @FoxyFullField('groupAI')
  final int groupAI;

  @FoxyFullField('point_1')
  final int point1;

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
