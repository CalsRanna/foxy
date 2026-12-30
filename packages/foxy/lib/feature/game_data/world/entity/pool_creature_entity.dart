import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'pool_creature_entity.g.dart';

/// Creature spawn membership in a pool (`pool_creature`).
@FoxyBriefEntity()
@FoxyBriefField.integer('creatureId')
@FoxyBriefField.text('creatureName')
@FoxyFullEntity(table: 'pool_creature')
class PoolCreatureEntity with _PoolCreatureEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuCreatureTitle,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuPoolTemplateTitle,
    table: 'pool_template',
    column: 'entry',
  )
  @FoxyFullField('pool_entry', key: true)
  final int poolEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataPoolCreatureChance,
    description: FoxyConstMessages.metadataPoolCreatureChanceDescription,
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
