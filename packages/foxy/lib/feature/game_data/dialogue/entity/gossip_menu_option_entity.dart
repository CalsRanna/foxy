import 'package:foxy/feature/game_data/dialogue/semantics/gossip_menu_option_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'gossip_menu_option_entity.g.dart';

/// gossip_menu_option model (composite key: MenuID + OptionID).

@FoxyBriefEntity()
@FoxyBriefField.text('localeOptionText')
@FoxyFullEntity()
class GossipMenuOptionEntity with _GossipMenuOptionEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '所属菜单组',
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
    '图标',
    values: GossipMenuOptionConstants.gossipOptionIcons,
  )
  @FoxyFullField('OptionIcon')
  final int optionIcon;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '选项文本',
    description: 'NPC 对话菜单中显示的选项文字；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$G男:女; 等占位符。',
  )
  @FoxyFullField('OptionText')
  final String optionText;

  @FoxyFieldMeaning.reference('选项广播文本', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('OptionBroadcastTextID')
  final int optionBroadcastTextId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '类型',
    values: GossipMenuOptionConstants.gossipOptionTypes,
  )
  @FoxyFullField('OptionType')
  final int optionType;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags('所需 NPC 标志', flags: CreatureFlags.npcFlagOptions)
  @FoxyFullField('OptionNpcFlag')
  final int optionNpcFlag;

  @FoxyFieldMeaning.enumValues(
    '需要输入文本',
    values: GossipMenuOptionConstants.gossipBooleanOptions,
    description: '启用后点击该选项会弹出文本/密码输入框，输入内容会传给服务端脚本校验。',
  )
  @FoxyFullField('BoxCoded')
  final int boxCoded;

  @FoxyFieldMeaning.number(
    '确认扣费',
    description: '点击该选项并确认后扣除的金钱，单位为铜币（1 金 = 10000 铜）；填 0 表示不收费。',
  )
  @FoxyFullField('BoxMoney')
  final int boxMoney;

  @FoxyFieldMeaning.text(
    '确认弹窗文本',
    description: '非空时点击选项会先弹出确认对话框；支持 \$N、\$C、\$R、\$B 等占位符。',
  )
  @FoxyFullField('BoxText')
  final String boxText;

  @FoxyFieldMeaning.reference('确认广播文本', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BoxBroadcastTextID')
  final int boxBroadcastTextId;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '目标菜单或商品列表',
    dependsOn: ['optionType', 'actionMenuId'],
    branches: GossipMenuOptionFieldSemantics.actionMenuId,
  )
  @FoxyFullField('ActionMenuID')
  final int actionMenuId;

  @FoxyFieldMeaning.reference('兴趣点', table: 'points_of_interest', column: 'ID')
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
  String get optionNpcFlagLabel =>
      FlagItem.maskLabel(optionNpcFlag, CreatureFlags.npcFlagOptions);
}
