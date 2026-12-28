import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'player_create_info_item_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity(table: 'playercreateinfo_item')
class PlayerCreateInfoItemEntity with _PlayerCreateInfoItemEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataPlayerCreateInfoActionRace,
    values: PlayerCreateInfoConstants.playerCreateItemRaceOptions,
  )
  @FoxyFullField('race', key: true)
  final int race;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataPlayerCreateInfoActionLabelClass,
    values: PlayerCreateInfoConstants.playerCreateItemClassOptions,
  )
  @FoxyFullField('class', key: true)
  final int class_;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureQuestItemItemId,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('itemid', key: true)
  final int itemId;

  @FoxyBriefField()
  @FoxyFullField('amount')
  final int amount;

  @FoxyBriefField()
  @FoxyFullField('Note')
  final String note;

  const PlayerCreateInfoItemEntity({
    this.race = 0,
    this.class_ = 0,
    this.itemId = 0,
    this.amount = 1,
    this.note = '',
  });

  factory PlayerCreateInfoItemEntity.fromJson(Map<String, dynamic> json) =>
      _PlayerCreateInfoItemEntityMixin.fromJson(json);
}

extension BriefPlayerCreateInfoItemEntityDisplay
    on BriefPlayerCreateInfoItemEntity {
  String get displayName =>
      itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
}

extension BriefPlayerCreateInfoItemEntityLabel
    on BriefPlayerCreateInfoItemEntity {
  /// Class label, with the numeric value as a fallback.
  String get classLabel =>
      PlayerCreateInfoConstants.playerCreateItemClassOptions[class_] ??
      class_.toString();

  /// Race label, with the numeric value as a fallback.
  String get raceLabel =>
      PlayerCreateInfoConstants.playerCreateItemRaceOptions[race] ??
      race.toString();
}
