import 'package:foxy/feature/game_data/dialogue/semantics/gossip_menu_option_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'gossip_menu_option_entity.g.dart';

/// gossip_menu_option model (composite key: MenuID + OptionID).

@FoxyBriefEntity()
@FoxyBriefField.text('localeOptionText')
@FoxyFullEntity()
class GossipMenuOptionEntity with _GossipMenuOptionEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataGossipMenuOptionMenuId,
    dependsOn: ['menuId'],
    branches: GossipMenuOptionFieldSemantics.menuId,
  )
  @FoxyFullField('MenuID', key: true)
  final int menuId;

  @FoxyBriefField()
  @FoxyFullField('OptionID', key: true)
  final int optionId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataGossipMenuOptionOptionIcon,
    values: GossipMenuOptionConstants.gossipOptionIcons,
  )
  @FoxyFullField('OptionIcon')
  final int optionIcon;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataGossipMenuOptionOptionText,
    description: FoxyDefaults.metadataGossipMenuOptionOptionTextDescription,
  )
  @FoxyFullField('OptionText')
  final String optionText;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataGossipMenuOptionOptionBroadcastTextId,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('OptionBroadcastTextID')
  final int optionBroadcastTextId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreaturePickerType,
    values: GossipMenuOptionConstants.gossipOptionTypes,
  )
  @FoxyFullField('OptionType')
  final int optionType;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataGossipMenuOptionOptionNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('OptionNpcFlag')
  final int optionNpcFlag;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataGossipMenuOptionBoxCoded,
    values: GossipMenuOptionConstants.gossipBooleanOptions,
    description: FoxyDefaults.metadataGossipMenuOptionBoxCodedDescription,
  )
  @FoxyFullField('BoxCoded')
  final int boxCoded;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataGossipMenuOptionBoxMoney,
    description: FoxyDefaults.metadataGossipMenuOptionBoxMoneyDescription,
  )
  @FoxyFullField('BoxMoney')
  final int boxMoney;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataGossipMenuOptionBoxText,
    description: FoxyDefaults.metadataGossipMenuOptionBoxTextDescription,
  )
  @FoxyFullField('BoxText')
  final String boxText;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataGossipMenuOptionBoxBroadcastTextId,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BoxBroadcastTextID')
  final int boxBroadcastTextId;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataGossipMenuOptionActionMenuId,
    dependsOn: ['optionType', 'actionMenuId'],
    branches: GossipMenuOptionFieldSemantics.actionMenuId,
  )
  @FoxyFullField('ActionMenuID')
  final int actionMenuId;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataGossipMenuOptionActionPoiId,
    table: 'points_of_interest',
    column: 'ID',
  )
  @FoxyFullField('ActionPoiID')
  final int actionPoiId;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const GossipMenuOptionEntity({
    this.menuId = 0,
    this.optionId = 0,
    this.optionIcon = 0,
    this.optionText = '',
    this.optionBroadcastTextId = 0,
    this.optionType = 0,
    this.optionNpcFlag = 0,
    this.boxCoded = 0,
    this.boxMoney = 0,
    this.boxText = '',
    this.boxBroadcastTextId = 0,
    this.actionMenuId = 0,
    this.actionPoiId = 0,
    this.verifiedBuild = 0,
  });

  factory GossipMenuOptionEntity.fromJson(Map<String, dynamic> json) =>
      _GossipMenuOptionEntityMixin.fromJson(json);
}

extension BriefGossipMenuOptionEntityDisplay on BriefGossipMenuOptionEntity {
  String get displayText =>
      localeOptionText.isNotEmpty ? localeOptionText : optionText;
}

extension BriefGossipMenuOptionEntityLabel on BriefGossipMenuOptionEntity {
  /// Matching NPC flag labels, with the raw mask as a fallback.
  String get optionNpcFlagLabel => optionNpcFlagText(FoxyTexts.chinese);

  String optionNpcFlagText(FoxyTexts texts) => FlagItem.maskLabel(
    optionNpcFlag,
    CreatureFlags.npcFlagOptions,
    translate: texts.definition,
  );
}
