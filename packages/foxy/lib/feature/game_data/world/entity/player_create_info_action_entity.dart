import 'package:foxy/feature/game_data/world/semantics/player_create_info_action_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'player_create_info_action_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('spellName')
@FoxyBriefField.text('itemName')
@FoxyFullEntity(table: 'playercreateinfo_action')
class PlayerCreateInfoActionEntity with _PlayerCreateInfoActionEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.playerCreateInfoActionRace,
    values: PlayerCreateInfoConstants.playerRaceOptions,
  )
  @FoxyFullField('race', key: true)
  final int race;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.playerCreateInfoActionLabelClass,
    values: PlayerCreateInfoConstants.playerClassOptions,
  )
  @FoxyFullField('class', key: true)
  final int class_;

  @FoxyBriefField()
  @FoxyFullField('button', key: true)
  final int button;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.playerCreateInfoActionAction,
    dependsOn: ['type'],
    branches: PlayerCreateInfoActionFieldSemantics.action,
  )
  @FoxyFullField('action')
  final int action;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.pickerType,
    values: PlayerCreateInfoConstants.playerActionButtonTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  const PlayerCreateInfoActionEntity({
    this.race = 0,
    this.class_ = 0,
    this.button = 0,
    this.action = 0,
    this.type = 0,
  });

  factory PlayerCreateInfoActionEntity.fromJson(Map<String, dynamic> json) =>
      _PlayerCreateInfoActionEntityMixin.fromJson(json);
}

extension BriefPlayerCreateInfoActionEntityLabel
    on BriefPlayerCreateInfoActionEntity {
  String get actionLabel => switch (type) {
    0 when spellName.isNotEmpty => spellName,
    128 when itemName.isNotEmpty => itemName,
    _ => action.toString(),
  };

  /// Action button type label, with the numeric value as a fallback.
  FoxyMessage get typeLabel =>
      PlayerCreateInfoConstants.playerActionButtonTypeOptions[type] ??
      FoxyMessage.literal(type.toString());
}
