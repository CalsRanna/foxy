import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'pool_pool_entity.g.dart';

/// Child-pool membership in a mother pool (`pool_pool`).
@FoxyBriefEntity()
@FoxyBriefField.text('childPoolDescription')
@FoxyFullEntity(table: 'pool_pool')
class PoolPoolEntity with _PoolPoolEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataPoolPoolPoolId,
    table: 'pool_template',
    column: 'entry',
  )
  @FoxyFullField('pool_id', key: true)
  final int poolId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataPoolPoolMotherPool,
    table: 'pool_template',
    column: 'entry',
  )
  @FoxyFullField('mother_pool', key: true)
  final int motherPool;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataPoolCreatureChance,
    description: FoxyMsg.metadataPoolPoolChanceDescription,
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
