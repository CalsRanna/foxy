import 'package:foxy_annotation/foxy_annotation.dart';

part 'pool_creature_entity.g.dart';

/// Creature spawn membership in a pool (`pool_creature`).
@FoxyBriefEntity()
@FoxyBriefField.integer('creatureId')
@FoxyBriefField.text('creatureName')
@FoxyFullEntity(table: 'pool_creature')
class PoolCreatureEntity with _PoolCreatureEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('生物实例', table: 'creature', column: 'guid')
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('刷新池', table: 'pool_template', column: 'entry')
  @FoxyFullField('pool_entry', key: true)
  final int poolEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '刷新几率',
    description: '该刷怪点在池中被抽中的概率百分比（0–100）；填 0 表示与池内其他 0 几率项平分剩余概率。',
  )
  @FoxyFullField('chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const PoolCreatureEntity({
    this.guid = 0,
    this.poolEntry = 0,
    this.chance = 0.0,
    this.description = '',
  });

  factory PoolCreatureEntity.fromJson(Map<String, dynamic> json) =>
      _PoolCreatureEntityMixin.fromJson(json);
}
