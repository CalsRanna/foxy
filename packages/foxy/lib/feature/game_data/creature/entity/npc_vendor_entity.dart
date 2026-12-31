import 'package:foxy/feature/game_data/creature/semantics/npc_vendor_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'npc_vendor_entity.g.dart';

/// NPC vendor items — maps to the npc_vendor table (composite key: entry +
/// item + ExtendedCost)

@FoxyBriefEntity()
@FoxyBriefField.text('creatureName')
@FoxyBriefField.text('creatureLocaleName')
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class NpcVendorEntity with _NpcVendorEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.npcVendorSlot,
    specialValues: {0: FoxyMetadataCreatureMessages.npcVendorSlotSpecialValues},
    description: FoxyMetadataCreatureMessages.npcVendorSlotDescription,
  )
  @FoxyFullField('slot')
  final int slot;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyMetadataCreatureMessages.npcVendorItem,
    dependsOn: ['item'],
    branches: NpcVendorFieldSemantics.item,
    description: FoxyMetadataCreatureMessages.npcVendorItemDescription,
  )
  @FoxyFullField('item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.npcVendorMaxcount,
    specialValues: {
      0: FoxyMetadataCreatureMessages.npcVendorMaxcountSpecialValues,
    },
    description: FoxyMetadataCreatureMessages.npcVendorMaxcountDescription,
  )
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.npcVendorIncrtime,
    description: FoxyMetadataCreatureMessages.npcVendorIncrtimeDescription,
  )
  @FoxyFullField('incrtime')
  final int incrtime;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.npcVendorExtendedCost,
    table: 'foxy.dbc_item_extended_cost',
    column: 'ID',
  )
  @FoxyFullField('ExtendedCost', key: true)
  final int extendedCost;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const NpcVendorEntity({
    this.entry = 0,
    this.slot = 0,
    this.item = 0,
    this.maxcount = 0,
    this.incrtime = 0,
    this.extendedCost = 0,
    this.verifiedBuild = 0,
  });

  factory NpcVendorEntity.fromJson(Map<String, dynamic> json) =>
      _NpcVendorEntityMixin.fromJson(json);
}

extension BriefNpcVendorEntityDisplay on BriefNpcVendorEntity {
  String get displayCreatureName =>
      creatureLocaleName.isNotEmpty ? creatureLocaleName : creatureName;

  String displayNameFor(FoxyTexts texts) {
    if (item < 0) {
      return texts.shared.npcVendorEntity.commodityList('${-item}');
    }
    return itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
  }
}
