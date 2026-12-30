import 'package:foxy/feature/game_data/item/semantics/item_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'dbc_item_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('localeItemName')
@FoxyFullEntity(table: 'foxy.dbc_item')
class DbcItemEntity with _DbcItemEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemClassId,
    values: ItemEnums.itemClassOptions,
  )
  @FoxyFullField('ClassID')
  final int classId;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataDbcItemSubclassId,
    dependsOn: ['classId'],
    branches: ItemFieldSemantics.subclass,
  )
  @FoxyFullField('SubclassID')
  final int subclassId;

  @FoxyFullField('Sound_override_subclassID')
  final int soundOverrideSubclassId;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemMaterial,
    values: ItemEnums.itemMaterialOptions,
  )
  @FoxyFullField('Material')
  final int material;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataDbcItemDisplayInfoId,
    table: 'foxy.dbc_item_display_info',
    column: 'ID',
  )
  @FoxyFullField('DisplayInfoID')
  final int displayInfoId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemInventoryType,
    values: ItemEnums.itemInventoryTypeOptions,
  )
  @FoxyFullField('InventoryType')
  final int inventoryType;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemSheatheType,
    values: ItemEnums.itemSheathOptions,
  )
  @FoxyFullField('SheatheType')
  final int sheatheType;

  const DbcItemEntity({
    this.id = 0,
    this.classId = 0,
    this.subclassId = 0,
    this.soundOverrideSubclassId = 0,
    this.material = 0,
    this.displayInfoId = 0,
    this.inventoryType = 0,
    this.sheatheType = 0,
  });

  factory DbcItemEntity.fromJson(Map<String, dynamic> json) =>
      _DbcItemEntityMixin.fromJson(json);
}

extension BriefDbcItemEntityDisplay on BriefDbcItemEntity {
  String get displayItemName =>
      localeItemName.isNotEmpty ? localeItemName : itemName;
}
