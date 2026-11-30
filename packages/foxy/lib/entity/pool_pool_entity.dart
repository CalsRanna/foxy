import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';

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
