import 'package:foxy_annotation/foxy_annotation.dart';

part 'pool_game_object_entity.g.dart';

/// GameObject spawn membership in a pool (`pool_gameobject`).
@FoxyBriefEntity()
@FoxyBriefField.integer('gameObjectId')
@FoxyBriefField.text('gameObjectName')
@FoxyFullEntity(table: 'pool_gameobject')
class PoolGameObjectEntity with _PoolGameObjectEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('游戏对象实例', table: 'gameobject', column: 'guid')
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('刷新池', table: 'pool_template', column: 'entry')
  @FoxyFullField('pool_entry', key: true)
  final int poolEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '刷新几率',
    description: '该游戏对象刷新点在池中被抽中的概率百分比（0–100）；填 0 表示与池内其他 0 几率项平分剩余概率。',
  )
  @FoxyFullField('chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const PoolGameObjectEntity({
    this.guid = 0,
    this.poolEntry = 0,
    this.chance = 0.0,
    this.description = '',
  });

  factory PoolGameObjectEntity.fromJson(Map<String, dynamic> json) =>
      _PoolGameObjectEntityMixin.fromJson(json);
}
