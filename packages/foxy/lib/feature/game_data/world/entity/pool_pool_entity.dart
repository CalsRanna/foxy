import 'package:foxy_annotation/foxy_annotation.dart';

part 'pool_pool_entity.g.dart';

/// Child-pool membership in a mother pool (`pool_pool`).
@FoxyBriefEntity()
@FoxyBriefField.text('childPoolDescription')
@FoxyFullEntity(table: 'pool_pool')
class PoolPoolEntity with _PoolPoolEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('子刷新池', table: 'pool_template', column: 'entry')
  @FoxyFullField('pool_id', key: true)
  final int poolId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('父刷新池', table: 'pool_template', column: 'entry')
  @FoxyFullField('mother_pool', key: true)
  final int motherPool;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '刷新几率',
    description: '该子池在父池中被抽中的概率百分比（0–100）；填 0 表示与同父池内其他 0 几率子池平分剩余概率。',
  )
  @FoxyFullField('chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const PoolPoolEntity({
    this.poolId = 0,
    this.motherPool = 0,
    this.chance = 0.0,
    this.description = '',
  });

  factory PoolPoolEntity.fromJson(Map<String, dynamic> json) =>
      _PoolPoolEntityMixin.fromJson(json);
}
