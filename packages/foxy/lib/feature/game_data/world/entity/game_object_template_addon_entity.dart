import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_object_template_addon_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'gameobject_template_addon')
class GameObjectTemplateAddonEntity with _GameObjectTemplateAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGameObjectTemplateTitle,
    table: 'gameobject_template',
    column: 'entry',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuDbcFactionTemplateTitle,
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataGameObjectTemplateAddonFlags,
    flags: GameObjectConstants.gameObjectFlagItems,
  )
  @FoxyFullField('flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyBriefField()
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyFullField('artkit0')
  final int artkit0;

  @FoxyFullField('artkit1')
  final int artkit1;

  @FoxyFullField('artkit2')
  final int artkit2;

  @FoxyFullField('artkit3')
  final int artkit3;

  const GameObjectTemplateAddonEntity({
    this.entry = 0,
    this.faction = 0,
    this.flags = 0,
    this.minGold = 0,
    this.maxGold = 0,
    this.artkit0 = 0,
    this.artkit1 = 0,
    this.artkit2 = 0,
    this.artkit3 = 0,
  });

  factory GameObjectTemplateAddonEntity.fromJson(Map<String, dynamic> json) =>
      _GameObjectTemplateAddonEntityMixin.fromJson(json);
}
