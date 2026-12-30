import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'pool_game_object_entity.g.dart';

/// GameObject spawn membership in a pool (`pool_gameobject`).
@FoxyBriefEntity()
@FoxyBriefField.integer('gameObjectId')
@FoxyBriefField.text('gameObjectName')
@FoxyFullEntity(table: 'pool_gameobject')
class PoolGameObjectEntity with _PoolGameObjectEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGameObjectTitle,
    table: 'gameobject',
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
    description: FoxyConstMessages.metadataPoolGameObjectChanceDescription,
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
