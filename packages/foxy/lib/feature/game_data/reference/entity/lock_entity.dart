import 'package:foxy/feature/game_data/reference/semantics/lock_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'lock_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_lock')
class LockEntity with _LockEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('锁条件类型 0', values: LockConstants.keyTypes)
  @FoxyFullField('Type0')
  final int type0;

  @FoxyFieldMeaning.enumValues('锁条件类型 1', values: LockConstants.keyTypes)
  @FoxyFullField('Type1')
  final int type1;

  @FoxyFieldMeaning.enumValues('锁条件类型 2', values: LockConstants.keyTypes)
  @FoxyFullField('Type2')
  final int type2;

  @FoxyFieldMeaning.enumValues('锁条件类型 3', values: LockConstants.keyTypes)
  @FoxyFullField('Type3')
  final int type3;

  @FoxyFieldMeaning.enumValues('锁条件类型 4', values: LockConstants.keyTypes)
  @FoxyFullField('Type4')
  final int type4;

  @FoxyFieldMeaning.enumValues('锁条件类型 5', values: LockConstants.keyTypes)
  @FoxyFullField('Type5')
  final int type5;

  @FoxyFieldMeaning.enumValues('锁条件类型 6', values: LockConstants.keyTypes)
  @FoxyFullField('Type6')
  final int type6;

  @FoxyFieldMeaning.enumValues('锁条件类型 7', values: LockConstants.keyTypes)
  @FoxyFullField('Type7')
  final int type7;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '开锁条件 0',
    dependsOn: ['type0'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index0')
  final int index0;

  @FoxyFieldMeaning.conditional(
    '开锁条件 1',
    dependsOn: ['type1'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index1')
  final int index1;

  @FoxyFieldMeaning.conditional(
    '开锁条件 2',
    dependsOn: ['type2'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index2')
  final int index2;

  @FoxyFieldMeaning.conditional(
    '开锁条件 3',
    dependsOn: ['type3'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index3')
  final int index3;

  @FoxyFieldMeaning.conditional(
    '开锁条件 4',
    dependsOn: ['type4'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index4')
  final int index4;

  @FoxyFieldMeaning.conditional(
    '开锁条件 5',
    dependsOn: ['type5'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index5')
  final int index5;

  @FoxyFieldMeaning.conditional(
    '开锁条件 6',
    dependsOn: ['type6'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index6')
  final int index6;

  @FoxyFieldMeaning.conditional(
    '开锁条件 7',
    dependsOn: ['type7'],
    branches: LockFieldSemantics.index,
  )
  @FoxyFullField('Index7')
  final int index7;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '所需技能等级 0',
    dependsOn: ['type0', 'index0'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill0')
  final int skill0;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 1',
    dependsOn: ['type1', 'index1'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill1')
  final int skill1;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 2',
    dependsOn: ['type2', 'index2'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill2')
  final int skill2;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 3',
    dependsOn: ['type3', 'index3'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill3')
  final int skill3;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 4',
    dependsOn: ['type4', 'index4'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill4')
  final int skill4;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 5',
    dependsOn: ['type5', 'index5'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill5')
  final int skill5;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 6',
    dependsOn: ['type6', 'index6'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill6')
  final int skill6;

  @FoxyFieldMeaning.conditional(
    '所需技能等级 7',
    dependsOn: ['type7', 'index7'],
    branches: LockFieldSemantics.skill,
  )
  @FoxyFullField('Skill7')
  final int skill7;

  @FoxyFullField('Action0')
  final int action0;

  @FoxyFullField('Action1')
  final int action1;

  @FoxyFullField('Action2')
  final int action2;

  @FoxyFullField('Action3')
  final int action3;

  @FoxyFullField('Action4')
  final int action4;

  @FoxyFullField('Action5')
  final int action5;

  @FoxyFullField('Action6')
  final int action6;

  @FoxyFullField('Action7')
  final int action7;

  const LockEntity({
    this.id = 0,
    this.type0 = 0,
    this.type1 = 0,
    this.type2 = 0,
    this.type3 = 0,
    this.type4 = 0,
    this.type5 = 0,
    this.type6 = 0,
    this.type7 = 0,
    this.index0 = 0,
    this.index1 = 0,
    this.index2 = 0,
    this.index3 = 0,
    this.index4 = 0,
    this.index5 = 0,
    this.index6 = 0,
    this.index7 = 0,
    this.skill0 = 0,
    this.skill1 = 0,
    this.skill2 = 0,
    this.skill3 = 0,
    this.skill4 = 0,
    this.skill5 = 0,
    this.skill6 = 0,
    this.skill7 = 0,
    this.action0 = 0,
    this.action1 = 0,
    this.action2 = 0,
    this.action3 = 0,
    this.action4 = 0,
    this.action5 = 0,
    this.action6 = 0,
    this.action7 = 0,
  });

  factory LockEntity.fromJson(Map<String, dynamic> json) =>
      _LockEntityMixin.fromJson(json);
}
