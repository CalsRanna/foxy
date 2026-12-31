import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_npc_vendor_entity.g.dart';

/// Event-scoped vendor stock (`game_event_npc_vendor`).
@FoxyBriefEntity()
@FoxyBriefField.integer('creatureId')
@FoxyBriefField.text('creatureName')
@FoxyBriefField.text('itemName')
@FoxyFullEntity(table: 'game_event_npc_vendor')
class GameEventNpcVendorEntity with _GameEventNpcVendorEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.gameEventTitle,
    table: 'game_event',
    column: 'eventEntry',
  )
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataWorldMessages.gameEventNpcVendorGuid,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFullField('slot')
  final int slot;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureQuestItemItemId,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyBriefField()
  @FoxyFullField('incrtime')
  final int incrtime;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.npcVendorExtendedCost,
    table: 'foxy.dbc_item_extended_cost',
    column: 'ID',
  )
  @FoxyFullField('ExtendedCost')
  final int extendedCost;

  const GameEventNpcVendorEntity({
    this.eventEntry = 0,
    this.guid = 0,
    this.slot = 0,
    this.item = 0,
    this.maxcount = 0,
    this.incrtime = 0,
    this.extendedCost = 0,
  });

  factory GameEventNpcVendorEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventNpcVendorEntityMixin.fromJson(json);
}
