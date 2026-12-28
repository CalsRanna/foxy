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

  @FoxyFieldMeaning.number('跟随距离', description: '编队成员与队长之间保持的距离，单位为码。')
  @FoxyFullField('dist')
  final double dist;

  @FoxyFieldMeaning.number(
    '编队角度',
    description: '成员相对队长正前方的偏转角度，单位为角度（0–360°，0 为正前方，180 为正后方）。',
  )
  @FoxyFullField('angle')
  final double angle;

  @FoxyFieldMeaning.flags('编队行为', flags: CreatureFlags.formationOptions)
  @FoxyFullField('groupAI')
  final int groupAI;

  @FoxyFieldMeaning.number(
    '起始路径点',
    specialValues: {0: '全程保持编队'},
    description: '队长巡逻到达该路径点号时开始跟随编队；与结束路径点同为 0 表示全程保持编队。',
  )
  @FoxyFullField('point_1')
  final int point1;

  @FoxyFieldMeaning.number(
    '结束路径点',
    specialValues: {0: '全程保持编队'},
    description: '队长巡逻到达该路径点号时解除编队跟随；填 0 表示不限制结束点。',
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
