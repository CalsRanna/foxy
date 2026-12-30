import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_object_addon_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'gameobject_addon')
class GameObjectAddonEntity with _GameObjectAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGameObjectTitle,
    table: 'gameobject',
    column: 'guid',
  )
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyFullField('parent_rotation0')
  final double parentRotation0;

  @FoxyFullField('parent_rotation1')
  final double parentRotation1;

  @FoxyFullField('parent_rotation2')
  final double parentRotation2;

  @FoxyFullField('parent_rotation3')
  final double parentRotation3;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataGameObjectAddonInvisibilityType,
    values: GameObjectConstants.invisibilityTypeOptions,
  )
  @FoxyFullField('invisibilityType')
  final int invisibilityType;

  @FoxyBriefField()
  @FoxyFullField('invisibilityValue')
  final int invisibilityValue;

  const GameObjectAddonEntity({
    this.guid = 0,
    this.parentRotation0 = 0,
    this.parentRotation1 = 0,
    this.parentRotation2 = 0,
    this.parentRotation3 = 1,
    this.invisibilityType = 0,
    this.invisibilityValue = 0,
  });

  factory GameObjectAddonEntity.fromJson(Map<String, dynamic> json) =>
      _GameObjectAddonEntityMixin.fromJson(json);
}
