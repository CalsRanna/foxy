// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i124;
import 'package:flutter/material.dart' as _i125;
import 'package:foxy/app/catalog/setting_section.dart' as _i142;
import 'package:foxy/feature/agent/model/agent_record_context.dart' as _i126;
import 'package:foxy/feature/agent/page/agent_page.dart' as _i3;
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart'
    as _i129;
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart'
    as _i138;
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart'
    as _i145;
import 'package:foxy/feature/game_data/creature/page/creature/creature_detail_page.dart'
    as _i13;
import 'package:foxy/feature/game_data/creature/page/creature/creature_list_page.dart'
    as _i14;
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_detail_page.dart'
    as _i17;
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_list_page.dart'
    as _i18;
import 'package:foxy/feature/game_data/creature/page/creature_text/creature_text_detail_page.dart'
    as _i19;
import 'package:foxy/feature/game_data/creature/page/creature_text/creature_text_list_page.dart'
    as _i20;
import 'package:foxy/feature/game_data/creature/page/npc_vendor/npc_vendor_detail_page.dart'
    as _i80;
import 'package:foxy/feature/game_data/creature/page/npc_vendor/npc_vendor_list_page.dart'
    as _i81;
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_detail_page.dart'
    as _i120;
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_list_page.dart'
    as _i121;
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_detail_page.dart'
    as _i122;
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_list_page.dart'
    as _i123;
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart'
    as _i134;
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart'
    as _i135;
import 'package:foxy/feature/game_data/dialogue/page/broadcast_text/broadcast_text_detail_page.dart'
    as _i9;
import 'package:foxy/feature/game_data/dialogue/page/broadcast_text/broadcast_text_list_page.dart'
    as _i10;
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_detail_page.dart'
    as _i34;
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_list_page.dart'
    as _i35;
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_detail_page.dart'
    as _i52;
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_list_page.dart'
    as _i53;
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_menu_option_detail_page.dart'
    as _i54;
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_menu_option_list_page.dart'
    as _i55;
import 'package:foxy/feature/game_data/dialogue/page/npc_text/npc_text_detail_page.dart'
    as _i78;
import 'package:foxy/feature/game_data/dialogue/page/npc_text/npc_text_list_page.dart'
    as _i79;
import 'package:foxy/feature/game_data/dialogue/page/page_text/page_text_detail_page.dart'
    as _i82;
import 'package:foxy/feature/game_data/dialogue/page/page_text/page_text_list_page.dart'
    as _i83;
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart'
    as _i136;
import 'package:foxy/feature/game_data/item/page/currency_type/currency_type_detail_page.dart'
    as _i21;
import 'package:foxy/feature/game_data/item/page/currency_type/currency_type_list_page.dart'
    as _i22;
import 'package:foxy/feature/game_data/item/page/gem_property/gem_property_detail_page.dart'
    as _i48;
import 'package:foxy/feature/game_data/item/page/gem_property/gem_property_list_page.dart'
    as _i49;
import 'package:foxy/feature/game_data/item/page/glyph_property/glyph_property_detail_page.dart'
    as _i50;
import 'package:foxy/feature/game_data/item/page/glyph_property/glyph_property_list_page.dart'
    as _i51;
import 'package:foxy/feature/game_data/item/page/item_display_info/item_display_info_detail_page.dart'
    as _i61;
import 'package:foxy/feature/game_data/item/page/item_display_info/item_display_info_list_page.dart'
    as _i62;
import 'package:foxy/feature/game_data/item/page/item_enchantment_template/item_enchantment_template_detail_page.dart'
    as _i63;
import 'package:foxy/feature/game_data/item/page/item_enchantment_template/item_enchantment_template_list_page.dart'
    as _i64;
import 'package:foxy/feature/game_data/item/page/item_extended_cost/item_extended_cost_detail_page.dart'
    as _i65;
import 'package:foxy/feature/game_data/item/page/item_extended_cost/item_extended_cost_list_page.dart'
    as _i66;
import 'package:foxy/feature/game_data/item/page/item_random_properties/item_random_properties_detail_page.dart'
    as _i67;
import 'package:foxy/feature/game_data/item/page/item_random_properties/item_random_properties_list_page.dart'
    as _i68;
import 'package:foxy/feature/game_data/item/page/item_random_suffix/item_random_suffix_detail_page.dart'
    as _i69;
import 'package:foxy/feature/game_data/item/page/item_random_suffix/item_random_suffix_list_page.dart'
    as _i70;
import 'package:foxy/feature/game_data/item/page/item_set/item_set_detail_page.dart'
    as _i71;
import 'package:foxy/feature/game_data/item/page/item_set/item_set_list_page.dart'
    as _i72;
import 'package:foxy/feature/game_data/item/page/item_template/item_template_detail_page.dart'
    as _i73;
import 'package:foxy/feature/game_data/item/page/item_template/item_template_list_page.dart'
    as _i74;
import 'package:foxy/feature/game_data/item/page/scaling_stat_distribution/scaling_stat_distribution_detail_page.dart'
    as _i101;
import 'package:foxy/feature/game_data/item/page/scaling_stat_distribution/scaling_stat_distribution_list_page.dart'
    as _i102;
import 'package:foxy/feature/game_data/item/page/scaling_stat_value/scaling_stat_value_detail_page.dart'
    as _i103;
import 'package:foxy/feature/game_data/item/page/scaling_stat_value/scaling_stat_value_list_page.dart'
    as _i104;
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart'
    as _i128;
import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart'
    as _i131;
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart'
    as _i132;
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart'
    as _i133;
import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart'
    as _i137;
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart'
    as _i139;
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart'
    as _i141;
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart'
    as _i143;
import 'package:foxy/feature/game_data/loot/page/creature_loot_template/creature_loot_template_detail_page.dart'
    as _i15;
import 'package:foxy/feature/game_data/loot/page/creature_loot_template/creature_loot_template_list_page.dart'
    as _i16;
import 'package:foxy/feature/game_data/loot/page/disenchant_loot_template/disenchant_loot_template_detail_page.dart'
    as _i30;
import 'package:foxy/feature/game_data/loot/page/disenchant_loot_template/disenchant_loot_template_list_page.dart'
    as _i31;
import 'package:foxy/feature/game_data/loot/page/fishing_loot_template/fishing_loot_template_detail_page.dart'
    as _i36;
import 'package:foxy/feature/game_data/loot/page/fishing_loot_template/fishing_loot_template_list_page.dart'
    as _i37;
import 'package:foxy/feature/game_data/loot/page/game_object_loot_template/game_object_loot_template_detail_page.dart'
    as _i42;
import 'package:foxy/feature/game_data/loot/page/game_object_loot_template/game_object_loot_template_list_page.dart'
    as _i43;
import 'package:foxy/feature/game_data/loot/page/mail_loot_template/mail_loot_template_detail_page.dart'
    as _i75;
import 'package:foxy/feature/game_data/loot/page/mail_loot_template/mail_loot_template_list_page.dart'
    as _i76;
import 'package:foxy/feature/game_data/loot/page/pickpocketing_loot_template/pickpocketing_loot_template_detail_page.dart'
    as _i84;
import 'package:foxy/feature/game_data/loot/page/pickpocketing_loot_template/pickpocketing_loot_template_list_page.dart'
    as _i85;
import 'package:foxy/feature/game_data/loot/page/reference_loot_template/reference_loot_template_detail_page.dart'
    as _i98;
import 'package:foxy/feature/game_data/loot/page/reference_loot_template/reference_loot_template_list_page.dart'
    as _i99;
import 'package:foxy/feature/game_data/loot/page/skinning_loot_template/skinning_loot_template_detail_page.dart'
    as _i108;
import 'package:foxy/feature/game_data/loot/page/skinning_loot_template/skinning_loot_template_list_page.dart'
    as _i109;
import 'package:foxy/feature/game_data/quest/page/quest_faction_reward/quest_faction_reward_detail_page.dart'
    as _i90;
import 'package:foxy/feature/game_data/quest/page/quest_faction_reward/quest_faction_reward_list_page.dart'
    as _i91;
import 'package:foxy/feature/game_data/quest/page/quest_info/quest_info_detail_page.dart'
    as _i92;
import 'package:foxy/feature/game_data/quest/page/quest_info/quest_info_list_page.dart'
    as _i93;
import 'package:foxy/feature/game_data/quest/page/quest_sort/quest_sort_detail_page.dart'
    as _i94;
import 'package:foxy/feature/game_data/quest/page/quest_sort/quest_sort_list_page.dart'
    as _i95;
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_template_detail_page.dart'
    as _i96;
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_template_list_page.dart'
    as _i97;
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart'
    as _i127;
import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart'
    as _i130;
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart'
    as _i144;
import 'package:foxy/feature/game_data/rule/page/condition/condition_detail_page.dart'
    as _i11;
import 'package:foxy/feature/game_data/rule/page/condition/condition_list_page.dart'
    as _i12;
import 'package:foxy/feature/game_data/rule/page/disable/disable_detail_page.dart'
    as _i28;
import 'package:foxy/feature/game_data/rule/page/disable/disable_list_page.dart'
    as _i29;
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_detail_page.dart'
    as _i110;
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_list_page.dart'
    as _i111;
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_line_detail_page.dart'
    as _i106;
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_line_list_page.dart'
    as _i107;
import 'package:foxy/feature/game_data/spell/page/spell/spell_detail_page.dart'
    as _i112;
import 'package:foxy/feature/game_data/spell/page/spell/spell_list_page.dart'
    as _i117;
import 'package:foxy/feature/game_data/spell/page/spell_group/spell_group_detail_page.dart'
    as _i113;
import 'package:foxy/feature/game_data/spell/page/spell_group/spell_group_list_page.dart'
    as _i114;
import 'package:foxy/feature/game_data/spell/page/spell_item_enchantment/spell_item_enchantment_detail_page.dart'
    as _i115;
import 'package:foxy/feature/game_data/spell/page/spell_item_enchantment/spell_item_enchantment_list_page.dart'
    as _i116;
import 'package:foxy/feature/game_data/spell/page/talent/talent_detail_page.dart'
    as _i118;
import 'package:foxy/feature/game_data/spell/page/talent/talent_list_page.dart'
    as _i119;
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart'
    as _i140;
import 'package:foxy/feature/game_data/world/page/achievement/achievement_detail_page.dart'
    as _i1;
import 'package:foxy/feature/game_data/world/page/achievement/achievement_list_page.dart'
    as _i2;
import 'package:foxy/feature/game_data/world/page/area_table/area_table_detail_page.dart'
    as _i4;
import 'package:foxy/feature/game_data/world/page/area_table/area_table_list_page.dart'
    as _i5;
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_detail_page.dart'
    as _i6;
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_list_page.dart'
    as _i7;
import 'package:foxy/feature/game_data/world/page/dbc_faction/dbc_faction_detail_page.dart'
    as _i24;
import 'package:foxy/feature/game_data/world/page/dbc_faction/dbc_faction_list_page.dart'
    as _i25;
import 'package:foxy/feature/game_data/world/page/dbc_faction_template/dbc_faction_template_detail_page.dart'
    as _i26;
import 'package:foxy/feature/game_data/world/page/dbc_faction_template/dbc_faction_template_list_page.dart'
    as _i27;
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_template_detail_page.dart'
    as _i32;
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_template_list_page.dart'
    as _i33;
import 'package:foxy/feature/game_data/world/page/game_event/game_event_detail_page.dart'
    as _i38;
import 'package:foxy/feature/game_data/world/page/game_event/game_event_list_page.dart'
    as _i39;
import 'package:foxy/feature/game_data/world/page/game_object/game_object_detail_page.dart'
    as _i40;
import 'package:foxy/feature/game_data/world/page/game_object/game_object_list_page.dart'
    as _i41;
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_detail_page.dart'
    as _i44;
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_list_page.dart'
    as _i45;
import 'package:foxy/feature/game_data/world/page/game_tele/game_tele_detail_page.dart'
    as _i46;
import 'package:foxy/feature/game_data/world/page/game_tele/game_tele_list_page.dart'
    as _i47;
import 'package:foxy/feature/game_data/world/page/holiday/holiday_detail_page.dart'
    as _i56;
import 'package:foxy/feature/game_data/world/page/holiday/holiday_list_page.dart'
    as _i57;
import 'package:foxy/feature/game_data/world/page/instance_template/instance_template_detail_page.dart'
    as _i58;
import 'package:foxy/feature/game_data/world/page/instance_template/instance_template_list_page.dart'
    as _i59;
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_detail_page.dart'
    as _i86;
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_list_page.dart'
    as _i87;
import 'package:foxy/feature/game_data/world/page/pool_template/pool_template_detail_page.dart'
    as _i88;
import 'package:foxy/feature/game_data/world/page/pool_template/pool_template_list_page.dart'
    as _i89;
import 'package:foxy/feature/integrity/page/integrity_check_page.dart' as _i60;
import 'package:foxy/feature/shell/page/bootstrap/bootstrap_page.dart' as _i8;
import 'package:foxy/feature/shell/page/dashboard/dashboard_page.dart' as _i23;
import 'package:foxy/feature/shell/page/more/more_page.dart' as _i77;
import 'package:foxy/feature/shell/page/scaffold/scaffold_page.dart' as _i100;
import 'package:foxy/feature/shell/page/setting/setting_page.dart' as _i105;

/// generated route for
/// [_i1.AchievementDetailPage]
class AchievementDetailRoute
    extends _i124.PageRouteInfo<AchievementDetailRouteArgs> {
  AchievementDetailRoute({
    _i125.Key? key,
    int? achievementKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         AchievementDetailRoute.name,
         args: AchievementDetailRouteArgs(
           key: key,
           achievementKey: achievementKey,
         ),
         initialChildren: children,
       );

  static const String name = 'AchievementDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AchievementDetailRouteArgs>(
        orElse: () => const AchievementDetailRouteArgs(),
      );
      return _i1.AchievementDetailPage(
        key: args.key,
        achievementKey: args.achievementKey,
      );
    },
  );
}

class AchievementDetailRouteArgs {
  const AchievementDetailRouteArgs({this.key, this.achievementKey});

  final _i125.Key? key;

  final int? achievementKey;

  @override
  String toString() {
    return 'AchievementDetailRouteArgs{key: $key, achievementKey: $achievementKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AchievementDetailRouteArgs) return false;
    return key == other.key && achievementKey == other.achievementKey;
  }

  @override
  int get hashCode => key.hashCode ^ achievementKey.hashCode;
}

/// generated route for
/// [_i2.AchievementListPage]
class AchievementListRoute extends _i124.PageRouteInfo<void> {
  const AchievementListRoute({List<_i124.PageRouteInfo>? children})
    : super(AchievementListRoute.name, initialChildren: children);

  static const String name = 'AchievementListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i2.AchievementListPage();
    },
  );
}

/// generated route for
/// [_i3.AgentPage]
class AgentRoute extends _i124.PageRouteInfo<AgentRouteArgs> {
  AgentRoute({
    _i125.Key? key,
    _i126.AgentRecordContext? initialRecordContext,
    int contextLaunchToken = 0,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         AgentRoute.name,
         args: AgentRouteArgs(
           key: key,
           initialRecordContext: initialRecordContext,
           contextLaunchToken: contextLaunchToken,
         ),
         initialChildren: children,
       );

  static const String name = 'AgentRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AgentRouteArgs>(
        orElse: () => const AgentRouteArgs(),
      );
      return _i3.AgentPage(
        key: args.key,
        initialRecordContext: args.initialRecordContext,
        contextLaunchToken: args.contextLaunchToken,
      );
    },
  );
}

class AgentRouteArgs {
  const AgentRouteArgs({
    this.key,
    this.initialRecordContext,
    this.contextLaunchToken = 0,
  });

  final _i125.Key? key;

  final _i126.AgentRecordContext? initialRecordContext;

  final int contextLaunchToken;

  @override
  String toString() {
    return 'AgentRouteArgs{key: $key, initialRecordContext: $initialRecordContext, contextLaunchToken: $contextLaunchToken}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AgentRouteArgs) return false;
    return key == other.key &&
        initialRecordContext == other.initialRecordContext &&
        contextLaunchToken == other.contextLaunchToken;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      initialRecordContext.hashCode ^
      contextLaunchToken.hashCode;
}

/// generated route for
/// [_i4.AreaTableDetailPage]
class AreaTableDetailRoute
    extends _i124.PageRouteInfo<AreaTableDetailRouteArgs> {
  AreaTableDetailRoute({
    _i125.Key? key,
    int? areaTableKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         AreaTableDetailRoute.name,
         args: AreaTableDetailRouteArgs(key: key, areaTableKey: areaTableKey),
         initialChildren: children,
       );

  static const String name = 'AreaTableDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AreaTableDetailRouteArgs>(
        orElse: () => const AreaTableDetailRouteArgs(),
      );
      return _i4.AreaTableDetailPage(
        key: args.key,
        areaTableKey: args.areaTableKey,
      );
    },
  );
}

class AreaTableDetailRouteArgs {
  const AreaTableDetailRouteArgs({this.key, this.areaTableKey});

  final _i125.Key? key;

  final int? areaTableKey;

  @override
  String toString() {
    return 'AreaTableDetailRouteArgs{key: $key, areaTableKey: $areaTableKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AreaTableDetailRouteArgs) return false;
    return key == other.key && areaTableKey == other.areaTableKey;
  }

  @override
  int get hashCode => key.hashCode ^ areaTableKey.hashCode;
}

/// generated route for
/// [_i5.AreaTableListPage]
class AreaTableListRoute extends _i124.PageRouteInfo<void> {
  const AreaTableListRoute({List<_i124.PageRouteInfo>? children})
    : super(AreaTableListRoute.name, initialChildren: children);

  static const String name = 'AreaTableListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i5.AreaTableListPage();
    },
  );
}

/// generated route for
/// [_i6.AreaTriggerDetailPage]
class AreaTriggerDetailRoute
    extends _i124.PageRouteInfo<AreaTriggerDetailRouteArgs> {
  AreaTriggerDetailRoute({
    _i125.Key? key,
    int? areaTriggerKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         AreaTriggerDetailRoute.name,
         args: AreaTriggerDetailRouteArgs(
           key: key,
           areaTriggerKey: areaTriggerKey,
         ),
         initialChildren: children,
       );

  static const String name = 'AreaTriggerDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AreaTriggerDetailRouteArgs>(
        orElse: () => const AreaTriggerDetailRouteArgs(),
      );
      return _i6.AreaTriggerDetailPage(
        key: args.key,
        areaTriggerKey: args.areaTriggerKey,
      );
    },
  );
}

class AreaTriggerDetailRouteArgs {
  const AreaTriggerDetailRouteArgs({this.key, this.areaTriggerKey});

  final _i125.Key? key;

  final int? areaTriggerKey;

  @override
  String toString() {
    return 'AreaTriggerDetailRouteArgs{key: $key, areaTriggerKey: $areaTriggerKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AreaTriggerDetailRouteArgs) return false;
    return key == other.key && areaTriggerKey == other.areaTriggerKey;
  }

  @override
  int get hashCode => key.hashCode ^ areaTriggerKey.hashCode;
}

/// generated route for
/// [_i7.AreaTriggerListPage]
class AreaTriggerListRoute extends _i124.PageRouteInfo<void> {
  const AreaTriggerListRoute({List<_i124.PageRouteInfo>? children})
    : super(AreaTriggerListRoute.name, initialChildren: children);

  static const String name = 'AreaTriggerListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i7.AreaTriggerListPage();
    },
  );
}

/// generated route for
/// [_i8.BootstrapPage]
class BootstrapRoute extends _i124.PageRouteInfo<void> {
  const BootstrapRoute({List<_i124.PageRouteInfo>? children})
    : super(BootstrapRoute.name, initialChildren: children);

  static const String name = 'BootstrapRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i8.BootstrapPage();
    },
  );
}

/// generated route for
/// [_i9.BroadcastTextDetailPage]
class BroadcastTextDetailRoute
    extends _i124.PageRouteInfo<BroadcastTextDetailRouteArgs> {
  BroadcastTextDetailRoute({
    _i125.Key? key,
    int? broadcastTextKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         BroadcastTextDetailRoute.name,
         args: BroadcastTextDetailRouteArgs(
           key: key,
           broadcastTextKey: broadcastTextKey,
         ),
         initialChildren: children,
       );

  static const String name = 'BroadcastTextDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BroadcastTextDetailRouteArgs>(
        orElse: () => const BroadcastTextDetailRouteArgs(),
      );
      return _i9.BroadcastTextDetailPage(
        key: args.key,
        broadcastTextKey: args.broadcastTextKey,
      );
    },
  );
}

class BroadcastTextDetailRouteArgs {
  const BroadcastTextDetailRouteArgs({this.key, this.broadcastTextKey});

  final _i125.Key? key;

  final int? broadcastTextKey;

  @override
  String toString() {
    return 'BroadcastTextDetailRouteArgs{key: $key, broadcastTextKey: $broadcastTextKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BroadcastTextDetailRouteArgs) return false;
    return key == other.key && broadcastTextKey == other.broadcastTextKey;
  }

  @override
  int get hashCode => key.hashCode ^ broadcastTextKey.hashCode;
}

/// generated route for
/// [_i10.BroadcastTextListPage]
class BroadcastTextListRoute extends _i124.PageRouteInfo<void> {
  const BroadcastTextListRoute({List<_i124.PageRouteInfo>? children})
    : super(BroadcastTextListRoute.name, initialChildren: children);

  static const String name = 'BroadcastTextListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i10.BroadcastTextListPage();
    },
  );
}

/// generated route for
/// [_i11.ConditionDetailPage]
class ConditionDetailRoute
    extends _i124.PageRouteInfo<ConditionDetailRouteArgs> {
  ConditionDetailRoute({
    _i125.Key? key,
    _i127.ConditionKey? conditionKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ConditionDetailRoute.name,
         args: ConditionDetailRouteArgs(key: key, conditionKey: conditionKey),
         initialChildren: children,
       );

  static const String name = 'ConditionDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConditionDetailRouteArgs>(
        orElse: () => const ConditionDetailRouteArgs(),
      );
      return _i11.ConditionDetailPage(
        key: args.key,
        conditionKey: args.conditionKey,
      );
    },
  );
}

class ConditionDetailRouteArgs {
  const ConditionDetailRouteArgs({this.key, this.conditionKey});

  final _i125.Key? key;

  final _i127.ConditionKey? conditionKey;

  @override
  String toString() {
    return 'ConditionDetailRouteArgs{key: $key, conditionKey: $conditionKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConditionDetailRouteArgs) return false;
    return key == other.key && conditionKey == other.conditionKey;
  }

  @override
  int get hashCode => key.hashCode ^ conditionKey.hashCode;
}

/// generated route for
/// [_i12.ConditionListPage]
class ConditionListRoute extends _i124.PageRouteInfo<void> {
  const ConditionListRoute({List<_i124.PageRouteInfo>? children})
    : super(ConditionListRoute.name, initialChildren: children);

  static const String name = 'ConditionListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i12.ConditionListPage();
    },
  );
}

/// generated route for
/// [_i13.CreatureDetailPage]
class CreatureDetailRoute extends _i124.PageRouteInfo<CreatureDetailRouteArgs> {
  CreatureDetailRoute({
    _i125.Key? key,
    int? creatureKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         CreatureDetailRoute.name,
         args: CreatureDetailRouteArgs(key: key, creatureKey: creatureKey),
         initialChildren: children,
       );

  static const String name = 'CreatureDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatureDetailRouteArgs>(
        orElse: () => const CreatureDetailRouteArgs(),
      );
      return _i13.CreatureDetailPage(
        key: args.key,
        creatureKey: args.creatureKey,
      );
    },
  );
}

class CreatureDetailRouteArgs {
  const CreatureDetailRouteArgs({this.key, this.creatureKey});

  final _i125.Key? key;

  final int? creatureKey;

  @override
  String toString() {
    return 'CreatureDetailRouteArgs{key: $key, creatureKey: $creatureKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreatureDetailRouteArgs) return false;
    return key == other.key && creatureKey == other.creatureKey;
  }

  @override
  int get hashCode => key.hashCode ^ creatureKey.hashCode;
}

/// generated route for
/// [_i14.CreatureListPage]
class CreatureListRoute extends _i124.PageRouteInfo<void> {
  const CreatureListRoute({List<_i124.PageRouteInfo>? children})
    : super(CreatureListRoute.name, initialChildren: children);

  static const String name = 'CreatureListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i14.CreatureListPage();
    },
  );
}

/// generated route for
/// [_i15.CreatureLootTemplateDetailPage]
class CreatureLootTemplateDetailRoute
    extends _i124.PageRouteInfo<CreatureLootTemplateDetailRouteArgs> {
  CreatureLootTemplateDetailRoute({
    _i125.Key? key,
    _i128.CreatureLootTemplateKey? creatureLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         CreatureLootTemplateDetailRoute.name,
         args: CreatureLootTemplateDetailRouteArgs(
           key: key,
           creatureLootTemplateKey: creatureLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CreatureLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatureLootTemplateDetailRouteArgs>(
        orElse: () => const CreatureLootTemplateDetailRouteArgs(),
      );
      return _i15.CreatureLootTemplateDetailPage(
        key: args.key,
        creatureLootTemplateKey: args.creatureLootTemplateKey,
      );
    },
  );
}

class CreatureLootTemplateDetailRouteArgs {
  const CreatureLootTemplateDetailRouteArgs({
    this.key,
    this.creatureLootTemplateKey,
  });

  final _i125.Key? key;

  final _i128.CreatureLootTemplateKey? creatureLootTemplateKey;

  @override
  String toString() {
    return 'CreatureLootTemplateDetailRouteArgs{key: $key, creatureLootTemplateKey: $creatureLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreatureLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        creatureLootTemplateKey == other.creatureLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ creatureLootTemplateKey.hashCode;
}

/// generated route for
/// [_i16.CreatureLootTemplateListPage]
class CreatureLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const CreatureLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(CreatureLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'CreatureLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i16.CreatureLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i17.CreatureTemplateDetailPage]
class CreatureTemplateDetailRoute
    extends _i124.PageRouteInfo<CreatureTemplateDetailRouteArgs> {
  CreatureTemplateDetailRoute({
    _i125.Key? key,
    int? creatureTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         CreatureTemplateDetailRoute.name,
         args: CreatureTemplateDetailRouteArgs(
           key: key,
           creatureTemplateKey: creatureTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CreatureTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatureTemplateDetailRouteArgs>(
        orElse: () => const CreatureTemplateDetailRouteArgs(),
      );
      return _i17.CreatureTemplateDetailPage(
        key: args.key,
        creatureTemplateKey: args.creatureTemplateKey,
      );
    },
  );
}

class CreatureTemplateDetailRouteArgs {
  const CreatureTemplateDetailRouteArgs({this.key, this.creatureTemplateKey});

  final _i125.Key? key;

  final int? creatureTemplateKey;

  @override
  String toString() {
    return 'CreatureTemplateDetailRouteArgs{key: $key, creatureTemplateKey: $creatureTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreatureTemplateDetailRouteArgs) return false;
    return key == other.key && creatureTemplateKey == other.creatureTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ creatureTemplateKey.hashCode;
}

/// generated route for
/// [_i18.CreatureTemplateListPage]
class CreatureTemplateListRoute extends _i124.PageRouteInfo<void> {
  const CreatureTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(CreatureTemplateListRoute.name, initialChildren: children);

  static const String name = 'CreatureTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i18.CreatureTemplateListPage();
    },
  );
}

/// generated route for
/// [_i19.CreatureTextDetailPage]
class CreatureTextDetailRoute
    extends _i124.PageRouteInfo<CreatureTextDetailRouteArgs> {
  CreatureTextDetailRoute({
    _i125.Key? key,
    _i129.CreatureTextKey? creatureTextKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         CreatureTextDetailRoute.name,
         args: CreatureTextDetailRouteArgs(
           key: key,
           creatureTextKey: creatureTextKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CreatureTextDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatureTextDetailRouteArgs>(
        orElse: () => const CreatureTextDetailRouteArgs(),
      );
      return _i19.CreatureTextDetailPage(
        key: args.key,
        creatureTextKey: args.creatureTextKey,
      );
    },
  );
}

class CreatureTextDetailRouteArgs {
  const CreatureTextDetailRouteArgs({this.key, this.creatureTextKey});

  final _i125.Key? key;

  final _i129.CreatureTextKey? creatureTextKey;

  @override
  String toString() {
    return 'CreatureTextDetailRouteArgs{key: $key, creatureTextKey: $creatureTextKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreatureTextDetailRouteArgs) return false;
    return key == other.key && creatureTextKey == other.creatureTextKey;
  }

  @override
  int get hashCode => key.hashCode ^ creatureTextKey.hashCode;
}

/// generated route for
/// [_i20.CreatureTextListPage]
class CreatureTextListRoute extends _i124.PageRouteInfo<void> {
  const CreatureTextListRoute({List<_i124.PageRouteInfo>? children})
    : super(CreatureTextListRoute.name, initialChildren: children);

  static const String name = 'CreatureTextListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i20.CreatureTextListPage();
    },
  );
}

/// generated route for
/// [_i21.CurrencyTypeDetailPage]
class CurrencyTypeDetailRoute
    extends _i124.PageRouteInfo<CurrencyTypeDetailRouteArgs> {
  CurrencyTypeDetailRoute({
    _i125.Key? key,
    int? currencyTypeKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         CurrencyTypeDetailRoute.name,
         args: CurrencyTypeDetailRouteArgs(
           key: key,
           currencyTypeKey: currencyTypeKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CurrencyTypeDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CurrencyTypeDetailRouteArgs>(
        orElse: () => const CurrencyTypeDetailRouteArgs(),
      );
      return _i21.CurrencyTypeDetailPage(
        key: args.key,
        currencyTypeKey: args.currencyTypeKey,
      );
    },
  );
}

class CurrencyTypeDetailRouteArgs {
  const CurrencyTypeDetailRouteArgs({this.key, this.currencyTypeKey});

  final _i125.Key? key;

  final int? currencyTypeKey;

  @override
  String toString() {
    return 'CurrencyTypeDetailRouteArgs{key: $key, currencyTypeKey: $currencyTypeKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CurrencyTypeDetailRouteArgs) return false;
    return key == other.key && currencyTypeKey == other.currencyTypeKey;
  }

  @override
  int get hashCode => key.hashCode ^ currencyTypeKey.hashCode;
}

/// generated route for
/// [_i22.CurrencyTypeListPage]
class CurrencyTypeListRoute extends _i124.PageRouteInfo<void> {
  const CurrencyTypeListRoute({List<_i124.PageRouteInfo>? children})
    : super(CurrencyTypeListRoute.name, initialChildren: children);

  static const String name = 'CurrencyTypeListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i22.CurrencyTypeListPage();
    },
  );
}

/// generated route for
/// [_i23.DashboardPage]
class DashboardRoute extends _i124.PageRouteInfo<void> {
  const DashboardRoute({List<_i124.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i23.DashboardPage();
    },
  );
}

/// generated route for
/// [_i24.DbcFactionDetailPage]
class DbcFactionDetailRoute
    extends _i124.PageRouteInfo<DbcFactionDetailRouteArgs> {
  DbcFactionDetailRoute({
    _i125.Key? key,
    int? dbcFactionKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         DbcFactionDetailRoute.name,
         args: DbcFactionDetailRouteArgs(
           key: key,
           dbcFactionKey: dbcFactionKey,
         ),
         initialChildren: children,
       );

  static const String name = 'DbcFactionDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DbcFactionDetailRouteArgs>(
        orElse: () => const DbcFactionDetailRouteArgs(),
      );
      return _i24.DbcFactionDetailPage(
        key: args.key,
        dbcFactionKey: args.dbcFactionKey,
      );
    },
  );
}

class DbcFactionDetailRouteArgs {
  const DbcFactionDetailRouteArgs({this.key, this.dbcFactionKey});

  final _i125.Key? key;

  final int? dbcFactionKey;

  @override
  String toString() {
    return 'DbcFactionDetailRouteArgs{key: $key, dbcFactionKey: $dbcFactionKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DbcFactionDetailRouteArgs) return false;
    return key == other.key && dbcFactionKey == other.dbcFactionKey;
  }

  @override
  int get hashCode => key.hashCode ^ dbcFactionKey.hashCode;
}

/// generated route for
/// [_i25.DbcFactionListPage]
class DbcFactionListRoute extends _i124.PageRouteInfo<void> {
  const DbcFactionListRoute({List<_i124.PageRouteInfo>? children})
    : super(DbcFactionListRoute.name, initialChildren: children);

  static const String name = 'DbcFactionListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i25.DbcFactionListPage();
    },
  );
}

/// generated route for
/// [_i26.DbcFactionTemplateDetailPage]
class DbcFactionTemplateDetailRoute
    extends _i124.PageRouteInfo<DbcFactionTemplateDetailRouteArgs> {
  DbcFactionTemplateDetailRoute({
    _i125.Key? key,
    int? dbcFactionTemplateKey,
    int? initialFaction,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         DbcFactionTemplateDetailRoute.name,
         args: DbcFactionTemplateDetailRouteArgs(
           key: key,
           dbcFactionTemplateKey: dbcFactionTemplateKey,
           initialFaction: initialFaction,
         ),
         initialChildren: children,
       );

  static const String name = 'DbcFactionTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DbcFactionTemplateDetailRouteArgs>(
        orElse: () => const DbcFactionTemplateDetailRouteArgs(),
      );
      return _i26.DbcFactionTemplateDetailPage(
        key: args.key,
        dbcFactionTemplateKey: args.dbcFactionTemplateKey,
        initialFaction: args.initialFaction,
      );
    },
  );
}

class DbcFactionTemplateDetailRouteArgs {
  const DbcFactionTemplateDetailRouteArgs({
    this.key,
    this.dbcFactionTemplateKey,
    this.initialFaction,
  });

  final _i125.Key? key;

  final int? dbcFactionTemplateKey;

  final int? initialFaction;

  @override
  String toString() {
    return 'DbcFactionTemplateDetailRouteArgs{key: $key, dbcFactionTemplateKey: $dbcFactionTemplateKey, initialFaction: $initialFaction}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DbcFactionTemplateDetailRouteArgs) return false;
    return key == other.key &&
        dbcFactionTemplateKey == other.dbcFactionTemplateKey &&
        initialFaction == other.initialFaction;
  }

  @override
  int get hashCode =>
      key.hashCode ^ dbcFactionTemplateKey.hashCode ^ initialFaction.hashCode;
}

/// generated route for
/// [_i27.DbcFactionTemplateListPage]
class DbcFactionTemplateListRoute extends _i124.PageRouteInfo<void> {
  const DbcFactionTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(DbcFactionTemplateListRoute.name, initialChildren: children);

  static const String name = 'DbcFactionTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i27.DbcFactionTemplateListPage();
    },
  );
}

/// generated route for
/// [_i28.DisableDetailPage]
class DisableDetailRoute extends _i124.PageRouteInfo<DisableDetailRouteArgs> {
  DisableDetailRoute({
    _i125.Key? key,
    _i130.DisableKey? disableKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         DisableDetailRoute.name,
         args: DisableDetailRouteArgs(key: key, disableKey: disableKey),
         initialChildren: children,
       );

  static const String name = 'DisableDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DisableDetailRouteArgs>(
        orElse: () => const DisableDetailRouteArgs(),
      );
      return _i28.DisableDetailPage(key: args.key, disableKey: args.disableKey);
    },
  );
}

class DisableDetailRouteArgs {
  const DisableDetailRouteArgs({this.key, this.disableKey});

  final _i125.Key? key;

  final _i130.DisableKey? disableKey;

  @override
  String toString() {
    return 'DisableDetailRouteArgs{key: $key, disableKey: $disableKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DisableDetailRouteArgs) return false;
    return key == other.key && disableKey == other.disableKey;
  }

  @override
  int get hashCode => key.hashCode ^ disableKey.hashCode;
}

/// generated route for
/// [_i29.DisableListPage]
class DisableListRoute extends _i124.PageRouteInfo<void> {
  const DisableListRoute({List<_i124.PageRouteInfo>? children})
    : super(DisableListRoute.name, initialChildren: children);

  static const String name = 'DisableListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i29.DisableListPage();
    },
  );
}

/// generated route for
/// [_i30.DisenchantLootTemplateDetailPage]
class DisenchantLootTemplateDetailRoute
    extends _i124.PageRouteInfo<DisenchantLootTemplateDetailRouteArgs> {
  DisenchantLootTemplateDetailRoute({
    _i125.Key? key,
    _i131.DisenchantLootTemplateKey? disenchantLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         DisenchantLootTemplateDetailRoute.name,
         args: DisenchantLootTemplateDetailRouteArgs(
           key: key,
           disenchantLootTemplateKey: disenchantLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'DisenchantLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DisenchantLootTemplateDetailRouteArgs>(
        orElse: () => const DisenchantLootTemplateDetailRouteArgs(),
      );
      return _i30.DisenchantLootTemplateDetailPage(
        key: args.key,
        disenchantLootTemplateKey: args.disenchantLootTemplateKey,
      );
    },
  );
}

class DisenchantLootTemplateDetailRouteArgs {
  const DisenchantLootTemplateDetailRouteArgs({
    this.key,
    this.disenchantLootTemplateKey,
  });

  final _i125.Key? key;

  final _i131.DisenchantLootTemplateKey? disenchantLootTemplateKey;

  @override
  String toString() {
    return 'DisenchantLootTemplateDetailRouteArgs{key: $key, disenchantLootTemplateKey: $disenchantLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DisenchantLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        disenchantLootTemplateKey == other.disenchantLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ disenchantLootTemplateKey.hashCode;
}

/// generated route for
/// [_i31.DisenchantLootTemplateListPage]
class DisenchantLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const DisenchantLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(DisenchantLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'DisenchantLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i31.DisenchantLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i32.DungeonAccessTemplateDetailPage]
class DungeonAccessTemplateDetailRoute
    extends _i124.PageRouteInfo<DungeonAccessTemplateDetailRouteArgs> {
  DungeonAccessTemplateDetailRoute({
    _i125.Key? key,
    int? dungeonAccessTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         DungeonAccessTemplateDetailRoute.name,
         args: DungeonAccessTemplateDetailRouteArgs(
           key: key,
           dungeonAccessTemplateKey: dungeonAccessTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'DungeonAccessTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DungeonAccessTemplateDetailRouteArgs>(
        orElse: () => const DungeonAccessTemplateDetailRouteArgs(),
      );
      return _i32.DungeonAccessTemplateDetailPage(
        key: args.key,
        dungeonAccessTemplateKey: args.dungeonAccessTemplateKey,
      );
    },
  );
}

class DungeonAccessTemplateDetailRouteArgs {
  const DungeonAccessTemplateDetailRouteArgs({
    this.key,
    this.dungeonAccessTemplateKey,
  });

  final _i125.Key? key;

  final int? dungeonAccessTemplateKey;

  @override
  String toString() {
    return 'DungeonAccessTemplateDetailRouteArgs{key: $key, dungeonAccessTemplateKey: $dungeonAccessTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DungeonAccessTemplateDetailRouteArgs) return false;
    return key == other.key &&
        dungeonAccessTemplateKey == other.dungeonAccessTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ dungeonAccessTemplateKey.hashCode;
}

/// generated route for
/// [_i33.DungeonAccessTemplateListPage]
class DungeonAccessTemplateListRoute extends _i124.PageRouteInfo<void> {
  const DungeonAccessTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(DungeonAccessTemplateListRoute.name, initialChildren: children);

  static const String name = 'DungeonAccessTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i33.DungeonAccessTemplateListPage();
    },
  );
}

/// generated route for
/// [_i34.EmoteTextDetailPage]
class EmoteTextDetailRoute
    extends _i124.PageRouteInfo<EmoteTextDetailRouteArgs> {
  EmoteTextDetailRoute({
    _i125.Key? key,
    int? emoteTextKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         EmoteTextDetailRoute.name,
         args: EmoteTextDetailRouteArgs(key: key, emoteTextKey: emoteTextKey),
         initialChildren: children,
       );

  static const String name = 'EmoteTextDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EmoteTextDetailRouteArgs>(
        orElse: () => const EmoteTextDetailRouteArgs(),
      );
      return _i34.EmoteTextDetailPage(
        key: args.key,
        emoteTextKey: args.emoteTextKey,
      );
    },
  );
}

class EmoteTextDetailRouteArgs {
  const EmoteTextDetailRouteArgs({this.key, this.emoteTextKey});

  final _i125.Key? key;

  final int? emoteTextKey;

  @override
  String toString() {
    return 'EmoteTextDetailRouteArgs{key: $key, emoteTextKey: $emoteTextKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EmoteTextDetailRouteArgs) return false;
    return key == other.key && emoteTextKey == other.emoteTextKey;
  }

  @override
  int get hashCode => key.hashCode ^ emoteTextKey.hashCode;
}

/// generated route for
/// [_i35.EmoteTextListPage]
class EmoteTextListRoute extends _i124.PageRouteInfo<void> {
  const EmoteTextListRoute({List<_i124.PageRouteInfo>? children})
    : super(EmoteTextListRoute.name, initialChildren: children);

  static const String name = 'EmoteTextListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i35.EmoteTextListPage();
    },
  );
}

/// generated route for
/// [_i36.FishingLootTemplateDetailPage]
class FishingLootTemplateDetailRoute
    extends _i124.PageRouteInfo<FishingLootTemplateDetailRouteArgs> {
  FishingLootTemplateDetailRoute({
    _i125.Key? key,
    _i132.FishingLootTemplateKey? fishingLootTemplateKey,
    int? initialEntry,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         FishingLootTemplateDetailRoute.name,
         args: FishingLootTemplateDetailRouteArgs(
           key: key,
           fishingLootTemplateKey: fishingLootTemplateKey,
           initialEntry: initialEntry,
         ),
         initialChildren: children,
       );

  static const String name = 'FishingLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FishingLootTemplateDetailRouteArgs>(
        orElse: () => const FishingLootTemplateDetailRouteArgs(),
      );
      return _i36.FishingLootTemplateDetailPage(
        key: args.key,
        fishingLootTemplateKey: args.fishingLootTemplateKey,
        initialEntry: args.initialEntry,
      );
    },
  );
}

class FishingLootTemplateDetailRouteArgs {
  const FishingLootTemplateDetailRouteArgs({
    this.key,
    this.fishingLootTemplateKey,
    this.initialEntry,
  });

  final _i125.Key? key;

  final _i132.FishingLootTemplateKey? fishingLootTemplateKey;

  final int? initialEntry;

  @override
  String toString() {
    return 'FishingLootTemplateDetailRouteArgs{key: $key, fishingLootTemplateKey: $fishingLootTemplateKey, initialEntry: $initialEntry}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FishingLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        fishingLootTemplateKey == other.fishingLootTemplateKey &&
        initialEntry == other.initialEntry;
  }

  @override
  int get hashCode =>
      key.hashCode ^ fishingLootTemplateKey.hashCode ^ initialEntry.hashCode;
}

/// generated route for
/// [_i37.FishingLootTemplateListPage]
class FishingLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const FishingLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(FishingLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'FishingLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i37.FishingLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i38.GameEventDetailPage]
class GameEventDetailRoute
    extends _i124.PageRouteInfo<GameEventDetailRouteArgs> {
  GameEventDetailRoute({
    _i125.Key? key,
    int? gameEventKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GameEventDetailRoute.name,
         args: GameEventDetailRouteArgs(key: key, gameEventKey: gameEventKey),
         initialChildren: children,
       );

  static const String name = 'GameEventDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GameEventDetailRouteArgs>(
        orElse: () => const GameEventDetailRouteArgs(),
      );
      return _i38.GameEventDetailPage(
        key: args.key,
        gameEventKey: args.gameEventKey,
      );
    },
  );
}

class GameEventDetailRouteArgs {
  const GameEventDetailRouteArgs({this.key, this.gameEventKey});

  final _i125.Key? key;

  final int? gameEventKey;

  @override
  String toString() {
    return 'GameEventDetailRouteArgs{key: $key, gameEventKey: $gameEventKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameEventDetailRouteArgs) return false;
    return key == other.key && gameEventKey == other.gameEventKey;
  }

  @override
  int get hashCode => key.hashCode ^ gameEventKey.hashCode;
}

/// generated route for
/// [_i39.GameEventListPage]
class GameEventListRoute extends _i124.PageRouteInfo<void> {
  const GameEventListRoute({List<_i124.PageRouteInfo>? children})
    : super(GameEventListRoute.name, initialChildren: children);

  static const String name = 'GameEventListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i39.GameEventListPage();
    },
  );
}

/// generated route for
/// [_i40.GameObjectDetailPage]
class GameObjectDetailRoute
    extends _i124.PageRouteInfo<GameObjectDetailRouteArgs> {
  GameObjectDetailRoute({
    _i125.Key? key,
    int? gameObjectKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GameObjectDetailRoute.name,
         args: GameObjectDetailRouteArgs(
           key: key,
           gameObjectKey: gameObjectKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GameObjectDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GameObjectDetailRouteArgs>(
        orElse: () => const GameObjectDetailRouteArgs(),
      );
      return _i40.GameObjectDetailPage(
        key: args.key,
        gameObjectKey: args.gameObjectKey,
      );
    },
  );
}

class GameObjectDetailRouteArgs {
  const GameObjectDetailRouteArgs({this.key, this.gameObjectKey});

  final _i125.Key? key;

  final int? gameObjectKey;

  @override
  String toString() {
    return 'GameObjectDetailRouteArgs{key: $key, gameObjectKey: $gameObjectKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameObjectDetailRouteArgs) return false;
    return key == other.key && gameObjectKey == other.gameObjectKey;
  }

  @override
  int get hashCode => key.hashCode ^ gameObjectKey.hashCode;
}

/// generated route for
/// [_i41.GameObjectListPage]
class GameObjectListRoute extends _i124.PageRouteInfo<void> {
  const GameObjectListRoute({List<_i124.PageRouteInfo>? children})
    : super(GameObjectListRoute.name, initialChildren: children);

  static const String name = 'GameObjectListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i41.GameObjectListPage();
    },
  );
}

/// generated route for
/// [_i42.GameObjectLootTemplateDetailPage]
class GameObjectLootTemplateDetailRoute
    extends _i124.PageRouteInfo<GameObjectLootTemplateDetailRouteArgs> {
  GameObjectLootTemplateDetailRoute({
    _i125.Key? key,
    _i133.GameObjectLootTemplateKey? gameObjectLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GameObjectLootTemplateDetailRoute.name,
         args: GameObjectLootTemplateDetailRouteArgs(
           key: key,
           gameObjectLootTemplateKey: gameObjectLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GameObjectLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GameObjectLootTemplateDetailRouteArgs>(
        orElse: () => const GameObjectLootTemplateDetailRouteArgs(),
      );
      return _i42.GameObjectLootTemplateDetailPage(
        key: args.key,
        gameObjectLootTemplateKey: args.gameObjectLootTemplateKey,
      );
    },
  );
}

class GameObjectLootTemplateDetailRouteArgs {
  const GameObjectLootTemplateDetailRouteArgs({
    this.key,
    this.gameObjectLootTemplateKey,
  });

  final _i125.Key? key;

  final _i133.GameObjectLootTemplateKey? gameObjectLootTemplateKey;

  @override
  String toString() {
    return 'GameObjectLootTemplateDetailRouteArgs{key: $key, gameObjectLootTemplateKey: $gameObjectLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameObjectLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        gameObjectLootTemplateKey == other.gameObjectLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ gameObjectLootTemplateKey.hashCode;
}

/// generated route for
/// [_i43.GameObjectLootTemplateListPage]
class GameObjectLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const GameObjectLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(GameObjectLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'GameObjectLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i43.GameObjectLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i44.GameObjectTemplateDetailPage]
class GameObjectTemplateDetailRoute
    extends _i124.PageRouteInfo<GameObjectTemplateDetailRouteArgs> {
  GameObjectTemplateDetailRoute({
    _i125.Key? key,
    int? gameObjectTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GameObjectTemplateDetailRoute.name,
         args: GameObjectTemplateDetailRouteArgs(
           key: key,
           gameObjectTemplateKey: gameObjectTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GameObjectTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GameObjectTemplateDetailRouteArgs>(
        orElse: () => const GameObjectTemplateDetailRouteArgs(),
      );
      return _i44.GameObjectTemplateDetailPage(
        key: args.key,
        gameObjectTemplateKey: args.gameObjectTemplateKey,
      );
    },
  );
}

class GameObjectTemplateDetailRouteArgs {
  const GameObjectTemplateDetailRouteArgs({
    this.key,
    this.gameObjectTemplateKey,
  });

  final _i125.Key? key;

  final int? gameObjectTemplateKey;

  @override
  String toString() {
    return 'GameObjectTemplateDetailRouteArgs{key: $key, gameObjectTemplateKey: $gameObjectTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameObjectTemplateDetailRouteArgs) return false;
    return key == other.key &&
        gameObjectTemplateKey == other.gameObjectTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ gameObjectTemplateKey.hashCode;
}

/// generated route for
/// [_i45.GameObjectTemplateListPage]
class GameObjectTemplateListRoute extends _i124.PageRouteInfo<void> {
  const GameObjectTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(GameObjectTemplateListRoute.name, initialChildren: children);

  static const String name = 'GameObjectTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i45.GameObjectTemplateListPage();
    },
  );
}

/// generated route for
/// [_i46.GameTeleDetailPage]
class GameTeleDetailRoute extends _i124.PageRouteInfo<GameTeleDetailRouteArgs> {
  GameTeleDetailRoute({
    _i125.Key? key,
    int? gameTeleKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GameTeleDetailRoute.name,
         args: GameTeleDetailRouteArgs(key: key, gameTeleKey: gameTeleKey),
         initialChildren: children,
       );

  static const String name = 'GameTeleDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GameTeleDetailRouteArgs>(
        orElse: () => const GameTeleDetailRouteArgs(),
      );
      return _i46.GameTeleDetailPage(
        key: args.key,
        gameTeleKey: args.gameTeleKey,
      );
    },
  );
}

class GameTeleDetailRouteArgs {
  const GameTeleDetailRouteArgs({this.key, this.gameTeleKey});

  final _i125.Key? key;

  final int? gameTeleKey;

  @override
  String toString() {
    return 'GameTeleDetailRouteArgs{key: $key, gameTeleKey: $gameTeleKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameTeleDetailRouteArgs) return false;
    return key == other.key && gameTeleKey == other.gameTeleKey;
  }

  @override
  int get hashCode => key.hashCode ^ gameTeleKey.hashCode;
}

/// generated route for
/// [_i47.GameTeleListPage]
class GameTeleListRoute extends _i124.PageRouteInfo<void> {
  const GameTeleListRoute({List<_i124.PageRouteInfo>? children})
    : super(GameTeleListRoute.name, initialChildren: children);

  static const String name = 'GameTeleListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i47.GameTeleListPage();
    },
  );
}

/// generated route for
/// [_i48.GemPropertyDetailPage]
class GemPropertyDetailRoute
    extends _i124.PageRouteInfo<GemPropertyDetailRouteArgs> {
  GemPropertyDetailRoute({
    _i125.Key? key,
    int? gemPropertyKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GemPropertyDetailRoute.name,
         args: GemPropertyDetailRouteArgs(
           key: key,
           gemPropertyKey: gemPropertyKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GemPropertyDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GemPropertyDetailRouteArgs>(
        orElse: () => const GemPropertyDetailRouteArgs(),
      );
      return _i48.GemPropertyDetailPage(
        key: args.key,
        gemPropertyKey: args.gemPropertyKey,
      );
    },
  );
}

class GemPropertyDetailRouteArgs {
  const GemPropertyDetailRouteArgs({this.key, this.gemPropertyKey});

  final _i125.Key? key;

  final int? gemPropertyKey;

  @override
  String toString() {
    return 'GemPropertyDetailRouteArgs{key: $key, gemPropertyKey: $gemPropertyKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GemPropertyDetailRouteArgs) return false;
    return key == other.key && gemPropertyKey == other.gemPropertyKey;
  }

  @override
  int get hashCode => key.hashCode ^ gemPropertyKey.hashCode;
}

/// generated route for
/// [_i49.GemPropertyListPage]
class GemPropertyListRoute extends _i124.PageRouteInfo<void> {
  const GemPropertyListRoute({List<_i124.PageRouteInfo>? children})
    : super(GemPropertyListRoute.name, initialChildren: children);

  static const String name = 'GemPropertyListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i49.GemPropertyListPage();
    },
  );
}

/// generated route for
/// [_i50.GlyphPropertyDetailPage]
class GlyphPropertyDetailRoute
    extends _i124.PageRouteInfo<GlyphPropertyDetailRouteArgs> {
  GlyphPropertyDetailRoute({
    _i125.Key? key,
    int? glyphPropertyKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GlyphPropertyDetailRoute.name,
         args: GlyphPropertyDetailRouteArgs(
           key: key,
           glyphPropertyKey: glyphPropertyKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GlyphPropertyDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GlyphPropertyDetailRouteArgs>(
        orElse: () => const GlyphPropertyDetailRouteArgs(),
      );
      return _i50.GlyphPropertyDetailPage(
        key: args.key,
        glyphPropertyKey: args.glyphPropertyKey,
      );
    },
  );
}

class GlyphPropertyDetailRouteArgs {
  const GlyphPropertyDetailRouteArgs({this.key, this.glyphPropertyKey});

  final _i125.Key? key;

  final int? glyphPropertyKey;

  @override
  String toString() {
    return 'GlyphPropertyDetailRouteArgs{key: $key, glyphPropertyKey: $glyphPropertyKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GlyphPropertyDetailRouteArgs) return false;
    return key == other.key && glyphPropertyKey == other.glyphPropertyKey;
  }

  @override
  int get hashCode => key.hashCode ^ glyphPropertyKey.hashCode;
}

/// generated route for
/// [_i51.GlyphPropertyListPage]
class GlyphPropertyListRoute extends _i124.PageRouteInfo<void> {
  const GlyphPropertyListRoute({List<_i124.PageRouteInfo>? children})
    : super(GlyphPropertyListRoute.name, initialChildren: children);

  static const String name = 'GlyphPropertyListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i51.GlyphPropertyListPage();
    },
  );
}

/// generated route for
/// [_i52.GossipMenuDetailPage]
class GossipMenuDetailRoute
    extends _i124.PageRouteInfo<GossipMenuDetailRouteArgs> {
  GossipMenuDetailRoute({
    _i125.Key? key,
    _i134.GossipMenuKey? gossipMenuKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GossipMenuDetailRoute.name,
         args: GossipMenuDetailRouteArgs(
           key: key,
           gossipMenuKey: gossipMenuKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GossipMenuDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GossipMenuDetailRouteArgs>(
        orElse: () => const GossipMenuDetailRouteArgs(),
      );
      return _i52.GossipMenuDetailPage(
        key: args.key,
        gossipMenuKey: args.gossipMenuKey,
      );
    },
  );
}

class GossipMenuDetailRouteArgs {
  const GossipMenuDetailRouteArgs({this.key, this.gossipMenuKey});

  final _i125.Key? key;

  final _i134.GossipMenuKey? gossipMenuKey;

  @override
  String toString() {
    return 'GossipMenuDetailRouteArgs{key: $key, gossipMenuKey: $gossipMenuKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GossipMenuDetailRouteArgs) return false;
    return key == other.key && gossipMenuKey == other.gossipMenuKey;
  }

  @override
  int get hashCode => key.hashCode ^ gossipMenuKey.hashCode;
}

/// generated route for
/// [_i53.GossipMenuListPage]
class GossipMenuListRoute extends _i124.PageRouteInfo<void> {
  const GossipMenuListRoute({List<_i124.PageRouteInfo>? children})
    : super(GossipMenuListRoute.name, initialChildren: children);

  static const String name = 'GossipMenuListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i53.GossipMenuListPage();
    },
  );
}

/// generated route for
/// [_i54.GossipMenuOptionDetailPage]
class GossipMenuOptionDetailRoute
    extends _i124.PageRouteInfo<GossipMenuOptionDetailRouteArgs> {
  GossipMenuOptionDetailRoute({
    _i125.Key? key,
    _i135.GossipMenuOptionKey? gossipMenuOptionKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         GossipMenuOptionDetailRoute.name,
         args: GossipMenuOptionDetailRouteArgs(
           key: key,
           gossipMenuOptionKey: gossipMenuOptionKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GossipMenuOptionDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GossipMenuOptionDetailRouteArgs>(
        orElse: () => const GossipMenuOptionDetailRouteArgs(),
      );
      return _i54.GossipMenuOptionDetailPage(
        key: args.key,
        gossipMenuOptionKey: args.gossipMenuOptionKey,
      );
    },
  );
}

class GossipMenuOptionDetailRouteArgs {
  const GossipMenuOptionDetailRouteArgs({this.key, this.gossipMenuOptionKey});

  final _i125.Key? key;

  final _i135.GossipMenuOptionKey? gossipMenuOptionKey;

  @override
  String toString() {
    return 'GossipMenuOptionDetailRouteArgs{key: $key, gossipMenuOptionKey: $gossipMenuOptionKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GossipMenuOptionDetailRouteArgs) return false;
    return key == other.key && gossipMenuOptionKey == other.gossipMenuOptionKey;
  }

  @override
  int get hashCode => key.hashCode ^ gossipMenuOptionKey.hashCode;
}

/// generated route for
/// [_i55.GossipMenuOptionListPage]
class GossipMenuOptionListRoute extends _i124.PageRouteInfo<void> {
  const GossipMenuOptionListRoute({List<_i124.PageRouteInfo>? children})
    : super(GossipMenuOptionListRoute.name, initialChildren: children);

  static const String name = 'GossipMenuOptionListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i55.GossipMenuOptionListPage();
    },
  );
}

/// generated route for
/// [_i56.HolidayDetailPage]
class HolidayDetailRoute extends _i124.PageRouteInfo<HolidayDetailRouteArgs> {
  HolidayDetailRoute({
    _i125.Key? key,
    int? holidayKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         HolidayDetailRoute.name,
         args: HolidayDetailRouteArgs(key: key, holidayKey: holidayKey),
         initialChildren: children,
       );

  static const String name = 'HolidayDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HolidayDetailRouteArgs>(
        orElse: () => const HolidayDetailRouteArgs(),
      );
      return _i56.HolidayDetailPage(key: args.key, holidayKey: args.holidayKey);
    },
  );
}

class HolidayDetailRouteArgs {
  const HolidayDetailRouteArgs({this.key, this.holidayKey});

  final _i125.Key? key;

  final int? holidayKey;

  @override
  String toString() {
    return 'HolidayDetailRouteArgs{key: $key, holidayKey: $holidayKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HolidayDetailRouteArgs) return false;
    return key == other.key && holidayKey == other.holidayKey;
  }

  @override
  int get hashCode => key.hashCode ^ holidayKey.hashCode;
}

/// generated route for
/// [_i57.HolidayListPage]
class HolidayListRoute extends _i124.PageRouteInfo<void> {
  const HolidayListRoute({List<_i124.PageRouteInfo>? children})
    : super(HolidayListRoute.name, initialChildren: children);

  static const String name = 'HolidayListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i57.HolidayListPage();
    },
  );
}

/// generated route for
/// [_i58.InstanceTemplateDetailPage]
class InstanceTemplateDetailRoute
    extends _i124.PageRouteInfo<InstanceTemplateDetailRouteArgs> {
  InstanceTemplateDetailRoute({
    _i125.Key? key,
    int? instanceTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         InstanceTemplateDetailRoute.name,
         args: InstanceTemplateDetailRouteArgs(
           key: key,
           instanceTemplateKey: instanceTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'InstanceTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InstanceTemplateDetailRouteArgs>(
        orElse: () => const InstanceTemplateDetailRouteArgs(),
      );
      return _i58.InstanceTemplateDetailPage(
        key: args.key,
        instanceTemplateKey: args.instanceTemplateKey,
      );
    },
  );
}

class InstanceTemplateDetailRouteArgs {
  const InstanceTemplateDetailRouteArgs({this.key, this.instanceTemplateKey});

  final _i125.Key? key;

  final int? instanceTemplateKey;

  @override
  String toString() {
    return 'InstanceTemplateDetailRouteArgs{key: $key, instanceTemplateKey: $instanceTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InstanceTemplateDetailRouteArgs) return false;
    return key == other.key && instanceTemplateKey == other.instanceTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ instanceTemplateKey.hashCode;
}

/// generated route for
/// [_i59.InstanceTemplateListPage]
class InstanceTemplateListRoute extends _i124.PageRouteInfo<void> {
  const InstanceTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(InstanceTemplateListRoute.name, initialChildren: children);

  static const String name = 'InstanceTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i59.InstanceTemplateListPage();
    },
  );
}

/// generated route for
/// [_i60.IntegrityCheckPage]
class IntegrityCheckRoute extends _i124.PageRouteInfo<void> {
  const IntegrityCheckRoute({List<_i124.PageRouteInfo>? children})
    : super(IntegrityCheckRoute.name, initialChildren: children);

  static const String name = 'IntegrityCheckRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i60.IntegrityCheckPage();
    },
  );
}

/// generated route for
/// [_i61.ItemDisplayInfoDetailPage]
class ItemDisplayInfoDetailRoute
    extends _i124.PageRouteInfo<ItemDisplayInfoDetailRouteArgs> {
  ItemDisplayInfoDetailRoute({
    _i125.Key? key,
    int? itemDisplayInfoKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemDisplayInfoDetailRoute.name,
         args: ItemDisplayInfoDetailRouteArgs(
           key: key,
           itemDisplayInfoKey: itemDisplayInfoKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemDisplayInfoDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemDisplayInfoDetailRouteArgs>(
        orElse: () => const ItemDisplayInfoDetailRouteArgs(),
      );
      return _i61.ItemDisplayInfoDetailPage(
        key: args.key,
        itemDisplayInfoKey: args.itemDisplayInfoKey,
      );
    },
  );
}

class ItemDisplayInfoDetailRouteArgs {
  const ItemDisplayInfoDetailRouteArgs({this.key, this.itemDisplayInfoKey});

  final _i125.Key? key;

  final int? itemDisplayInfoKey;

  @override
  String toString() {
    return 'ItemDisplayInfoDetailRouteArgs{key: $key, itemDisplayInfoKey: $itemDisplayInfoKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemDisplayInfoDetailRouteArgs) return false;
    return key == other.key && itemDisplayInfoKey == other.itemDisplayInfoKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemDisplayInfoKey.hashCode;
}

/// generated route for
/// [_i62.ItemDisplayInfoListPage]
class ItemDisplayInfoListRoute extends _i124.PageRouteInfo<void> {
  const ItemDisplayInfoListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemDisplayInfoListRoute.name, initialChildren: children);

  static const String name = 'ItemDisplayInfoListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i62.ItemDisplayInfoListPage();
    },
  );
}

/// generated route for
/// [_i63.ItemEnchantmentTemplateDetailPage]
class ItemEnchantmentTemplateDetailRoute
    extends _i124.PageRouteInfo<ItemEnchantmentTemplateDetailRouteArgs> {
  ItemEnchantmentTemplateDetailRoute({
    _i125.Key? key,
    _i136.ItemEnchantmentTemplateKey? itemEnchantmentTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemEnchantmentTemplateDetailRoute.name,
         args: ItemEnchantmentTemplateDetailRouteArgs(
           key: key,
           itemEnchantmentTemplateKey: itemEnchantmentTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemEnchantmentTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemEnchantmentTemplateDetailRouteArgs>(
        orElse: () => const ItemEnchantmentTemplateDetailRouteArgs(),
      );
      return _i63.ItemEnchantmentTemplateDetailPage(
        key: args.key,
        itemEnchantmentTemplateKey: args.itemEnchantmentTemplateKey,
      );
    },
  );
}

class ItemEnchantmentTemplateDetailRouteArgs {
  const ItemEnchantmentTemplateDetailRouteArgs({
    this.key,
    this.itemEnchantmentTemplateKey,
  });

  final _i125.Key? key;

  final _i136.ItemEnchantmentTemplateKey? itemEnchantmentTemplateKey;

  @override
  String toString() {
    return 'ItemEnchantmentTemplateDetailRouteArgs{key: $key, itemEnchantmentTemplateKey: $itemEnchantmentTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemEnchantmentTemplateDetailRouteArgs) return false;
    return key == other.key &&
        itemEnchantmentTemplateKey == other.itemEnchantmentTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemEnchantmentTemplateKey.hashCode;
}

/// generated route for
/// [_i64.ItemEnchantmentTemplateListPage]
class ItemEnchantmentTemplateListRoute extends _i124.PageRouteInfo<void> {
  const ItemEnchantmentTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemEnchantmentTemplateListRoute.name, initialChildren: children);

  static const String name = 'ItemEnchantmentTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i64.ItemEnchantmentTemplateListPage();
    },
  );
}

/// generated route for
/// [_i65.ItemExtendedCostDetailPage]
class ItemExtendedCostDetailRoute
    extends _i124.PageRouteInfo<ItemExtendedCostDetailRouteArgs> {
  ItemExtendedCostDetailRoute({
    _i125.Key? key,
    int? itemExtendedCostKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemExtendedCostDetailRoute.name,
         args: ItemExtendedCostDetailRouteArgs(
           key: key,
           itemExtendedCostKey: itemExtendedCostKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemExtendedCostDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemExtendedCostDetailRouteArgs>(
        orElse: () => const ItemExtendedCostDetailRouteArgs(),
      );
      return _i65.ItemExtendedCostDetailPage(
        key: args.key,
        itemExtendedCostKey: args.itemExtendedCostKey,
      );
    },
  );
}

class ItemExtendedCostDetailRouteArgs {
  const ItemExtendedCostDetailRouteArgs({this.key, this.itemExtendedCostKey});

  final _i125.Key? key;

  final int? itemExtendedCostKey;

  @override
  String toString() {
    return 'ItemExtendedCostDetailRouteArgs{key: $key, itemExtendedCostKey: $itemExtendedCostKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemExtendedCostDetailRouteArgs) return false;
    return key == other.key && itemExtendedCostKey == other.itemExtendedCostKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemExtendedCostKey.hashCode;
}

/// generated route for
/// [_i66.ItemExtendedCostListPage]
class ItemExtendedCostListRoute extends _i124.PageRouteInfo<void> {
  const ItemExtendedCostListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemExtendedCostListRoute.name, initialChildren: children);

  static const String name = 'ItemExtendedCostListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i66.ItemExtendedCostListPage();
    },
  );
}

/// generated route for
/// [_i67.ItemRandomPropertiesDetailPage]
class ItemRandomPropertiesDetailRoute
    extends _i124.PageRouteInfo<ItemRandomPropertiesDetailRouteArgs> {
  ItemRandomPropertiesDetailRoute({
    _i125.Key? key,
    int? itemRandomPropertiesKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemRandomPropertiesDetailRoute.name,
         args: ItemRandomPropertiesDetailRouteArgs(
           key: key,
           itemRandomPropertiesKey: itemRandomPropertiesKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemRandomPropertiesDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemRandomPropertiesDetailRouteArgs>(
        orElse: () => const ItemRandomPropertiesDetailRouteArgs(),
      );
      return _i67.ItemRandomPropertiesDetailPage(
        key: args.key,
        itemRandomPropertiesKey: args.itemRandomPropertiesKey,
      );
    },
  );
}

class ItemRandomPropertiesDetailRouteArgs {
  const ItemRandomPropertiesDetailRouteArgs({
    this.key,
    this.itemRandomPropertiesKey,
  });

  final _i125.Key? key;

  final int? itemRandomPropertiesKey;

  @override
  String toString() {
    return 'ItemRandomPropertiesDetailRouteArgs{key: $key, itemRandomPropertiesKey: $itemRandomPropertiesKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemRandomPropertiesDetailRouteArgs) return false;
    return key == other.key &&
        itemRandomPropertiesKey == other.itemRandomPropertiesKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemRandomPropertiesKey.hashCode;
}

/// generated route for
/// [_i68.ItemRandomPropertiesListPage]
class ItemRandomPropertiesListRoute extends _i124.PageRouteInfo<void> {
  const ItemRandomPropertiesListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemRandomPropertiesListRoute.name, initialChildren: children);

  static const String name = 'ItemRandomPropertiesListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i68.ItemRandomPropertiesListPage();
    },
  );
}

/// generated route for
/// [_i69.ItemRandomSuffixDetailPage]
class ItemRandomSuffixDetailRoute
    extends _i124.PageRouteInfo<ItemRandomSuffixDetailRouteArgs> {
  ItemRandomSuffixDetailRoute({
    _i125.Key? key,
    int? itemRandomSuffixKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemRandomSuffixDetailRoute.name,
         args: ItemRandomSuffixDetailRouteArgs(
           key: key,
           itemRandomSuffixKey: itemRandomSuffixKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemRandomSuffixDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemRandomSuffixDetailRouteArgs>(
        orElse: () => const ItemRandomSuffixDetailRouteArgs(),
      );
      return _i69.ItemRandomSuffixDetailPage(
        key: args.key,
        itemRandomSuffixKey: args.itemRandomSuffixKey,
      );
    },
  );
}

class ItemRandomSuffixDetailRouteArgs {
  const ItemRandomSuffixDetailRouteArgs({this.key, this.itemRandomSuffixKey});

  final _i125.Key? key;

  final int? itemRandomSuffixKey;

  @override
  String toString() {
    return 'ItemRandomSuffixDetailRouteArgs{key: $key, itemRandomSuffixKey: $itemRandomSuffixKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemRandomSuffixDetailRouteArgs) return false;
    return key == other.key && itemRandomSuffixKey == other.itemRandomSuffixKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemRandomSuffixKey.hashCode;
}

/// generated route for
/// [_i70.ItemRandomSuffixListPage]
class ItemRandomSuffixListRoute extends _i124.PageRouteInfo<void> {
  const ItemRandomSuffixListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemRandomSuffixListRoute.name, initialChildren: children);

  static const String name = 'ItemRandomSuffixListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i70.ItemRandomSuffixListPage();
    },
  );
}

/// generated route for
/// [_i71.ItemSetDetailPage]
class ItemSetDetailRoute extends _i124.PageRouteInfo<ItemSetDetailRouteArgs> {
  ItemSetDetailRoute({
    _i125.Key? key,
    int? itemSetKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemSetDetailRoute.name,
         args: ItemSetDetailRouteArgs(key: key, itemSetKey: itemSetKey),
         initialChildren: children,
       );

  static const String name = 'ItemSetDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemSetDetailRouteArgs>(
        orElse: () => const ItemSetDetailRouteArgs(),
      );
      return _i71.ItemSetDetailPage(key: args.key, itemSetKey: args.itemSetKey);
    },
  );
}

class ItemSetDetailRouteArgs {
  const ItemSetDetailRouteArgs({this.key, this.itemSetKey});

  final _i125.Key? key;

  final int? itemSetKey;

  @override
  String toString() {
    return 'ItemSetDetailRouteArgs{key: $key, itemSetKey: $itemSetKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemSetDetailRouteArgs) return false;
    return key == other.key && itemSetKey == other.itemSetKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemSetKey.hashCode;
}

/// generated route for
/// [_i72.ItemSetListPage]
class ItemSetListRoute extends _i124.PageRouteInfo<void> {
  const ItemSetListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemSetListRoute.name, initialChildren: children);

  static const String name = 'ItemSetListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i72.ItemSetListPage();
    },
  );
}

/// generated route for
/// [_i73.ItemTemplateDetailPage]
class ItemTemplateDetailRoute
    extends _i124.PageRouteInfo<ItemTemplateDetailRouteArgs> {
  ItemTemplateDetailRoute({
    _i125.Key? key,
    int? itemTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ItemTemplateDetailRoute.name,
         args: ItemTemplateDetailRouteArgs(
           key: key,
           itemTemplateKey: itemTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemTemplateDetailRouteArgs>(
        orElse: () => const ItemTemplateDetailRouteArgs(),
      );
      return _i73.ItemTemplateDetailPage(
        key: args.key,
        itemTemplateKey: args.itemTemplateKey,
      );
    },
  );
}

class ItemTemplateDetailRouteArgs {
  const ItemTemplateDetailRouteArgs({this.key, this.itemTemplateKey});

  final _i125.Key? key;

  final int? itemTemplateKey;

  @override
  String toString() {
    return 'ItemTemplateDetailRouteArgs{key: $key, itemTemplateKey: $itemTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ItemTemplateDetailRouteArgs) return false;
    return key == other.key && itemTemplateKey == other.itemTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ itemTemplateKey.hashCode;
}

/// generated route for
/// [_i74.ItemTemplateListPage]
class ItemTemplateListRoute extends _i124.PageRouteInfo<void> {
  const ItemTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(ItemTemplateListRoute.name, initialChildren: children);

  static const String name = 'ItemTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i74.ItemTemplateListPage();
    },
  );
}

/// generated route for
/// [_i75.MailLootTemplateDetailPage]
class MailLootTemplateDetailRoute
    extends _i124.PageRouteInfo<MailLootTemplateDetailRouteArgs> {
  MailLootTemplateDetailRoute({
    _i125.Key? key,
    _i137.MailLootTemplateKey? mailLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         MailLootTemplateDetailRoute.name,
         args: MailLootTemplateDetailRouteArgs(
           key: key,
           mailLootTemplateKey: mailLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'MailLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MailLootTemplateDetailRouteArgs>(
        orElse: () => const MailLootTemplateDetailRouteArgs(),
      );
      return _i75.MailLootTemplateDetailPage(
        key: args.key,
        mailLootTemplateKey: args.mailLootTemplateKey,
      );
    },
  );
}

class MailLootTemplateDetailRouteArgs {
  const MailLootTemplateDetailRouteArgs({this.key, this.mailLootTemplateKey});

  final _i125.Key? key;

  final _i137.MailLootTemplateKey? mailLootTemplateKey;

  @override
  String toString() {
    return 'MailLootTemplateDetailRouteArgs{key: $key, mailLootTemplateKey: $mailLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MailLootTemplateDetailRouteArgs) return false;
    return key == other.key && mailLootTemplateKey == other.mailLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ mailLootTemplateKey.hashCode;
}

/// generated route for
/// [_i76.MailLootTemplateListPage]
class MailLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const MailLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(MailLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'MailLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i76.MailLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i77.MorePage]
class MoreRoute extends _i124.PageRouteInfo<void> {
  const MoreRoute({List<_i124.PageRouteInfo>? children})
    : super(MoreRoute.name, initialChildren: children);

  static const String name = 'MoreRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i77.MorePage();
    },
  );
}

/// generated route for
/// [_i78.NpcTextDetailPage]
class NpcTextDetailRoute extends _i124.PageRouteInfo<NpcTextDetailRouteArgs> {
  NpcTextDetailRoute({
    _i125.Key? key,
    int? npcTextKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         NpcTextDetailRoute.name,
         args: NpcTextDetailRouteArgs(key: key, npcTextKey: npcTextKey),
         initialChildren: children,
       );

  static const String name = 'NpcTextDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NpcTextDetailRouteArgs>(
        orElse: () => const NpcTextDetailRouteArgs(),
      );
      return _i78.NpcTextDetailPage(key: args.key, npcTextKey: args.npcTextKey);
    },
  );
}

class NpcTextDetailRouteArgs {
  const NpcTextDetailRouteArgs({this.key, this.npcTextKey});

  final _i125.Key? key;

  final int? npcTextKey;

  @override
  String toString() {
    return 'NpcTextDetailRouteArgs{key: $key, npcTextKey: $npcTextKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NpcTextDetailRouteArgs) return false;
    return key == other.key && npcTextKey == other.npcTextKey;
  }

  @override
  int get hashCode => key.hashCode ^ npcTextKey.hashCode;
}

/// generated route for
/// [_i79.NpcTextListPage]
class NpcTextListRoute extends _i124.PageRouteInfo<void> {
  const NpcTextListRoute({List<_i124.PageRouteInfo>? children})
    : super(NpcTextListRoute.name, initialChildren: children);

  static const String name = 'NpcTextListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i79.NpcTextListPage();
    },
  );
}

/// generated route for
/// [_i80.NpcVendorDetailPage]
class NpcVendorDetailRoute
    extends _i124.PageRouteInfo<NpcVendorDetailRouteArgs> {
  NpcVendorDetailRoute({
    _i125.Key? key,
    _i138.NpcVendorKey? npcVendorKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         NpcVendorDetailRoute.name,
         args: NpcVendorDetailRouteArgs(key: key, npcVendorKey: npcVendorKey),
         initialChildren: children,
       );

  static const String name = 'NpcVendorDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NpcVendorDetailRouteArgs>(
        orElse: () => const NpcVendorDetailRouteArgs(),
      );
      return _i80.NpcVendorDetailPage(
        key: args.key,
        npcVendorKey: args.npcVendorKey,
      );
    },
  );
}

class NpcVendorDetailRouteArgs {
  const NpcVendorDetailRouteArgs({this.key, this.npcVendorKey});

  final _i125.Key? key;

  final _i138.NpcVendorKey? npcVendorKey;

  @override
  String toString() {
    return 'NpcVendorDetailRouteArgs{key: $key, npcVendorKey: $npcVendorKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NpcVendorDetailRouteArgs) return false;
    return key == other.key && npcVendorKey == other.npcVendorKey;
  }

  @override
  int get hashCode => key.hashCode ^ npcVendorKey.hashCode;
}

/// generated route for
/// [_i81.NpcVendorListPage]
class NpcVendorListRoute extends _i124.PageRouteInfo<void> {
  const NpcVendorListRoute({List<_i124.PageRouteInfo>? children})
    : super(NpcVendorListRoute.name, initialChildren: children);

  static const String name = 'NpcVendorListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i81.NpcVendorListPage();
    },
  );
}

/// generated route for
/// [_i82.PageTextDetailPage]
class PageTextDetailRoute extends _i124.PageRouteInfo<PageTextDetailRouteArgs> {
  PageTextDetailRoute({
    _i125.Key? key,
    int? pageTextKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         PageTextDetailRoute.name,
         args: PageTextDetailRouteArgs(key: key, pageTextKey: pageTextKey),
         initialChildren: children,
       );

  static const String name = 'PageTextDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PageTextDetailRouteArgs>(
        orElse: () => const PageTextDetailRouteArgs(),
      );
      return _i82.PageTextDetailPage(
        key: args.key,
        pageTextKey: args.pageTextKey,
      );
    },
  );
}

class PageTextDetailRouteArgs {
  const PageTextDetailRouteArgs({this.key, this.pageTextKey});

  final _i125.Key? key;

  final int? pageTextKey;

  @override
  String toString() {
    return 'PageTextDetailRouteArgs{key: $key, pageTextKey: $pageTextKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PageTextDetailRouteArgs) return false;
    return key == other.key && pageTextKey == other.pageTextKey;
  }

  @override
  int get hashCode => key.hashCode ^ pageTextKey.hashCode;
}

/// generated route for
/// [_i83.PageTextListPage]
class PageTextListRoute extends _i124.PageRouteInfo<void> {
  const PageTextListRoute({List<_i124.PageRouteInfo>? children})
    : super(PageTextListRoute.name, initialChildren: children);

  static const String name = 'PageTextListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i83.PageTextListPage();
    },
  );
}

/// generated route for
/// [_i84.PickpocketingLootTemplateDetailPage]
class PickpocketingLootTemplateDetailRoute
    extends _i124.PageRouteInfo<PickpocketingLootTemplateDetailRouteArgs> {
  PickpocketingLootTemplateDetailRoute({
    _i125.Key? key,
    _i139.PickpocketingLootTemplateKey? pickpocketingLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         PickpocketingLootTemplateDetailRoute.name,
         args: PickpocketingLootTemplateDetailRouteArgs(
           key: key,
           pickpocketingLootTemplateKey: pickpocketingLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'PickpocketingLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PickpocketingLootTemplateDetailRouteArgs>(
        orElse: () => const PickpocketingLootTemplateDetailRouteArgs(),
      );
      return _i84.PickpocketingLootTemplateDetailPage(
        key: args.key,
        pickpocketingLootTemplateKey: args.pickpocketingLootTemplateKey,
      );
    },
  );
}

class PickpocketingLootTemplateDetailRouteArgs {
  const PickpocketingLootTemplateDetailRouteArgs({
    this.key,
    this.pickpocketingLootTemplateKey,
  });

  final _i125.Key? key;

  final _i139.PickpocketingLootTemplateKey? pickpocketingLootTemplateKey;

  @override
  String toString() {
    return 'PickpocketingLootTemplateDetailRouteArgs{key: $key, pickpocketingLootTemplateKey: $pickpocketingLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PickpocketingLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        pickpocketingLootTemplateKey == other.pickpocketingLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ pickpocketingLootTemplateKey.hashCode;
}

/// generated route for
/// [_i85.PickpocketingLootTemplateListPage]
class PickpocketingLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const PickpocketingLootTemplateListRoute({
    List<_i124.PageRouteInfo>? children,
  }) : super(
         PickpocketingLootTemplateListRoute.name,
         initialChildren: children,
       );

  static const String name = 'PickpocketingLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i85.PickpocketingLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i86.PlayerCreateInfoDetailPage]
class PlayerCreateInfoDetailRoute
    extends _i124.PageRouteInfo<PlayerCreateInfoDetailRouteArgs> {
  PlayerCreateInfoDetailRoute({
    _i125.Key? key,
    _i140.PlayerCreateInfoKey? playerCreateInfoKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         PlayerCreateInfoDetailRoute.name,
         args: PlayerCreateInfoDetailRouteArgs(
           key: key,
           playerCreateInfoKey: playerCreateInfoKey,
         ),
         initialChildren: children,
       );

  static const String name = 'PlayerCreateInfoDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlayerCreateInfoDetailRouteArgs>(
        orElse: () => const PlayerCreateInfoDetailRouteArgs(),
      );
      return _i86.PlayerCreateInfoDetailPage(
        key: args.key,
        playerCreateInfoKey: args.playerCreateInfoKey,
      );
    },
  );
}

class PlayerCreateInfoDetailRouteArgs {
  const PlayerCreateInfoDetailRouteArgs({this.key, this.playerCreateInfoKey});

  final _i125.Key? key;

  final _i140.PlayerCreateInfoKey? playerCreateInfoKey;

  @override
  String toString() {
    return 'PlayerCreateInfoDetailRouteArgs{key: $key, playerCreateInfoKey: $playerCreateInfoKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlayerCreateInfoDetailRouteArgs) return false;
    return key == other.key && playerCreateInfoKey == other.playerCreateInfoKey;
  }

  @override
  int get hashCode => key.hashCode ^ playerCreateInfoKey.hashCode;
}

/// generated route for
/// [_i87.PlayerCreateInfoListPage]
class PlayerCreateInfoListRoute extends _i124.PageRouteInfo<void> {
  const PlayerCreateInfoListRoute({List<_i124.PageRouteInfo>? children})
    : super(PlayerCreateInfoListRoute.name, initialChildren: children);

  static const String name = 'PlayerCreateInfoListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i87.PlayerCreateInfoListPage();
    },
  );
}

/// generated route for
/// [_i88.PoolTemplateDetailPage]
class PoolTemplateDetailRoute
    extends _i124.PageRouteInfo<PoolTemplateDetailRouteArgs> {
  PoolTemplateDetailRoute({
    _i125.Key? key,
    int? poolTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         PoolTemplateDetailRoute.name,
         args: PoolTemplateDetailRouteArgs(
           key: key,
           poolTemplateKey: poolTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'PoolTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PoolTemplateDetailRouteArgs>(
        orElse: () => const PoolTemplateDetailRouteArgs(),
      );
      return _i88.PoolTemplateDetailPage(
        key: args.key,
        poolTemplateKey: args.poolTemplateKey,
      );
    },
  );
}

class PoolTemplateDetailRouteArgs {
  const PoolTemplateDetailRouteArgs({this.key, this.poolTemplateKey});

  final _i125.Key? key;

  final int? poolTemplateKey;

  @override
  String toString() {
    return 'PoolTemplateDetailRouteArgs{key: $key, poolTemplateKey: $poolTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PoolTemplateDetailRouteArgs) return false;
    return key == other.key && poolTemplateKey == other.poolTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ poolTemplateKey.hashCode;
}

/// generated route for
/// [_i89.PoolTemplateListPage]
class PoolTemplateListRoute extends _i124.PageRouteInfo<void> {
  const PoolTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(PoolTemplateListRoute.name, initialChildren: children);

  static const String name = 'PoolTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i89.PoolTemplateListPage();
    },
  );
}

/// generated route for
/// [_i90.QuestFactionRewardDetailPage]
class QuestFactionRewardDetailRoute
    extends _i124.PageRouteInfo<QuestFactionRewardDetailRouteArgs> {
  QuestFactionRewardDetailRoute({
    _i125.Key? key,
    int? questFactionRewardKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         QuestFactionRewardDetailRoute.name,
         args: QuestFactionRewardDetailRouteArgs(
           key: key,
           questFactionRewardKey: questFactionRewardKey,
         ),
         initialChildren: children,
       );

  static const String name = 'QuestFactionRewardDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestFactionRewardDetailRouteArgs>(
        orElse: () => const QuestFactionRewardDetailRouteArgs(),
      );
      return _i90.QuestFactionRewardDetailPage(
        key: args.key,
        questFactionRewardKey: args.questFactionRewardKey,
      );
    },
  );
}

class QuestFactionRewardDetailRouteArgs {
  const QuestFactionRewardDetailRouteArgs({
    this.key,
    this.questFactionRewardKey,
  });

  final _i125.Key? key;

  final int? questFactionRewardKey;

  @override
  String toString() {
    return 'QuestFactionRewardDetailRouteArgs{key: $key, questFactionRewardKey: $questFactionRewardKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuestFactionRewardDetailRouteArgs) return false;
    return key == other.key &&
        questFactionRewardKey == other.questFactionRewardKey;
  }

  @override
  int get hashCode => key.hashCode ^ questFactionRewardKey.hashCode;
}

/// generated route for
/// [_i91.QuestFactionRewardListPage]
class QuestFactionRewardListRoute extends _i124.PageRouteInfo<void> {
  const QuestFactionRewardListRoute({List<_i124.PageRouteInfo>? children})
    : super(QuestFactionRewardListRoute.name, initialChildren: children);

  static const String name = 'QuestFactionRewardListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i91.QuestFactionRewardListPage();
    },
  );
}

/// generated route for
/// [_i92.QuestInfoDetailPage]
class QuestInfoDetailRoute
    extends _i124.PageRouteInfo<QuestInfoDetailRouteArgs> {
  QuestInfoDetailRoute({
    _i125.Key? key,
    int? questInfoKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         QuestInfoDetailRoute.name,
         args: QuestInfoDetailRouteArgs(key: key, questInfoKey: questInfoKey),
         initialChildren: children,
       );

  static const String name = 'QuestInfoDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestInfoDetailRouteArgs>(
        orElse: () => const QuestInfoDetailRouteArgs(),
      );
      return _i92.QuestInfoDetailPage(
        key: args.key,
        questInfoKey: args.questInfoKey,
      );
    },
  );
}

class QuestInfoDetailRouteArgs {
  const QuestInfoDetailRouteArgs({this.key, this.questInfoKey});

  final _i125.Key? key;

  final int? questInfoKey;

  @override
  String toString() {
    return 'QuestInfoDetailRouteArgs{key: $key, questInfoKey: $questInfoKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuestInfoDetailRouteArgs) return false;
    return key == other.key && questInfoKey == other.questInfoKey;
  }

  @override
  int get hashCode => key.hashCode ^ questInfoKey.hashCode;
}

/// generated route for
/// [_i93.QuestInfoListPage]
class QuestInfoListRoute extends _i124.PageRouteInfo<void> {
  const QuestInfoListRoute({List<_i124.PageRouteInfo>? children})
    : super(QuestInfoListRoute.name, initialChildren: children);

  static const String name = 'QuestInfoListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i93.QuestInfoListPage();
    },
  );
}

/// generated route for
/// [_i94.QuestSortDetailPage]
class QuestSortDetailRoute
    extends _i124.PageRouteInfo<QuestSortDetailRouteArgs> {
  QuestSortDetailRoute({
    _i125.Key? key,
    int? questSortKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         QuestSortDetailRoute.name,
         args: QuestSortDetailRouteArgs(key: key, questSortKey: questSortKey),
         initialChildren: children,
       );

  static const String name = 'QuestSortDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestSortDetailRouteArgs>(
        orElse: () => const QuestSortDetailRouteArgs(),
      );
      return _i94.QuestSortDetailPage(
        key: args.key,
        questSortKey: args.questSortKey,
      );
    },
  );
}

class QuestSortDetailRouteArgs {
  const QuestSortDetailRouteArgs({this.key, this.questSortKey});

  final _i125.Key? key;

  final int? questSortKey;

  @override
  String toString() {
    return 'QuestSortDetailRouteArgs{key: $key, questSortKey: $questSortKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuestSortDetailRouteArgs) return false;
    return key == other.key && questSortKey == other.questSortKey;
  }

  @override
  int get hashCode => key.hashCode ^ questSortKey.hashCode;
}

/// generated route for
/// [_i95.QuestSortListPage]
class QuestSortListRoute extends _i124.PageRouteInfo<void> {
  const QuestSortListRoute({List<_i124.PageRouteInfo>? children})
    : super(QuestSortListRoute.name, initialChildren: children);

  static const String name = 'QuestSortListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i95.QuestSortListPage();
    },
  );
}

/// generated route for
/// [_i96.QuestTemplateDetailPage]
class QuestTemplateDetailRoute
    extends _i124.PageRouteInfo<QuestTemplateDetailRouteArgs> {
  QuestTemplateDetailRoute({
    _i125.Key? key,
    int? questTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         QuestTemplateDetailRoute.name,
         args: QuestTemplateDetailRouteArgs(
           key: key,
           questTemplateKey: questTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'QuestTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestTemplateDetailRouteArgs>(
        orElse: () => const QuestTemplateDetailRouteArgs(),
      );
      return _i96.QuestTemplateDetailPage(
        key: args.key,
        questTemplateKey: args.questTemplateKey,
      );
    },
  );
}

class QuestTemplateDetailRouteArgs {
  const QuestTemplateDetailRouteArgs({this.key, this.questTemplateKey});

  final _i125.Key? key;

  final int? questTemplateKey;

  @override
  String toString() {
    return 'QuestTemplateDetailRouteArgs{key: $key, questTemplateKey: $questTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuestTemplateDetailRouteArgs) return false;
    return key == other.key && questTemplateKey == other.questTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ questTemplateKey.hashCode;
}

/// generated route for
/// [_i97.QuestTemplateListPage]
class QuestTemplateListRoute extends _i124.PageRouteInfo<void> {
  const QuestTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(QuestTemplateListRoute.name, initialChildren: children);

  static const String name = 'QuestTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i97.QuestTemplateListPage();
    },
  );
}

/// generated route for
/// [_i98.ReferenceLootTemplateDetailPage]
class ReferenceLootTemplateDetailRoute
    extends _i124.PageRouteInfo<ReferenceLootTemplateDetailRouteArgs> {
  ReferenceLootTemplateDetailRoute({
    _i125.Key? key,
    _i141.ReferenceLootTemplateKey? referenceLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ReferenceLootTemplateDetailRoute.name,
         args: ReferenceLootTemplateDetailRouteArgs(
           key: key,
           referenceLootTemplateKey: referenceLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ReferenceLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReferenceLootTemplateDetailRouteArgs>(
        orElse: () => const ReferenceLootTemplateDetailRouteArgs(),
      );
      return _i98.ReferenceLootTemplateDetailPage(
        key: args.key,
        referenceLootTemplateKey: args.referenceLootTemplateKey,
      );
    },
  );
}

class ReferenceLootTemplateDetailRouteArgs {
  const ReferenceLootTemplateDetailRouteArgs({
    this.key,
    this.referenceLootTemplateKey,
  });

  final _i125.Key? key;

  final _i141.ReferenceLootTemplateKey? referenceLootTemplateKey;

  @override
  String toString() {
    return 'ReferenceLootTemplateDetailRouteArgs{key: $key, referenceLootTemplateKey: $referenceLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReferenceLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        referenceLootTemplateKey == other.referenceLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ referenceLootTemplateKey.hashCode;
}

/// generated route for
/// [_i99.ReferenceLootTemplateListPage]
class ReferenceLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const ReferenceLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(ReferenceLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'ReferenceLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i99.ReferenceLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i100.ScaffoldPage]
class ScaffoldRoute extends _i124.PageRouteInfo<void> {
  const ScaffoldRoute({List<_i124.PageRouteInfo>? children})
    : super(ScaffoldRoute.name, initialChildren: children);

  static const String name = 'ScaffoldRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i100.ScaffoldPage();
    },
  );
}

/// generated route for
/// [_i101.ScalingStatDistributionDetailPage]
class ScalingStatDistributionDetailRoute
    extends _i124.PageRouteInfo<ScalingStatDistributionDetailRouteArgs> {
  ScalingStatDistributionDetailRoute({
    _i125.Key? key,
    int? scalingStatDistributionKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ScalingStatDistributionDetailRoute.name,
         args: ScalingStatDistributionDetailRouteArgs(
           key: key,
           scalingStatDistributionKey: scalingStatDistributionKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ScalingStatDistributionDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScalingStatDistributionDetailRouteArgs>(
        orElse: () => const ScalingStatDistributionDetailRouteArgs(),
      );
      return _i101.ScalingStatDistributionDetailPage(
        key: args.key,
        scalingStatDistributionKey: args.scalingStatDistributionKey,
      );
    },
  );
}

class ScalingStatDistributionDetailRouteArgs {
  const ScalingStatDistributionDetailRouteArgs({
    this.key,
    this.scalingStatDistributionKey,
  });

  final _i125.Key? key;

  final int? scalingStatDistributionKey;

  @override
  String toString() {
    return 'ScalingStatDistributionDetailRouteArgs{key: $key, scalingStatDistributionKey: $scalingStatDistributionKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ScalingStatDistributionDetailRouteArgs) return false;
    return key == other.key &&
        scalingStatDistributionKey == other.scalingStatDistributionKey;
  }

  @override
  int get hashCode => key.hashCode ^ scalingStatDistributionKey.hashCode;
}

/// generated route for
/// [_i102.ScalingStatDistributionListPage]
class ScalingStatDistributionListRoute extends _i124.PageRouteInfo<void> {
  const ScalingStatDistributionListRoute({List<_i124.PageRouteInfo>? children})
    : super(ScalingStatDistributionListRoute.name, initialChildren: children);

  static const String name = 'ScalingStatDistributionListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i102.ScalingStatDistributionListPage();
    },
  );
}

/// generated route for
/// [_i103.ScalingStatValueDetailPage]
class ScalingStatValueDetailRoute
    extends _i124.PageRouteInfo<ScalingStatValueDetailRouteArgs> {
  ScalingStatValueDetailRoute({
    _i125.Key? key,
    int? scalingStatValueKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         ScalingStatValueDetailRoute.name,
         args: ScalingStatValueDetailRouteArgs(
           key: key,
           scalingStatValueKey: scalingStatValueKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ScalingStatValueDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScalingStatValueDetailRouteArgs>(
        orElse: () => const ScalingStatValueDetailRouteArgs(),
      );
      return _i103.ScalingStatValueDetailPage(
        key: args.key,
        scalingStatValueKey: args.scalingStatValueKey,
      );
    },
  );
}

class ScalingStatValueDetailRouteArgs {
  const ScalingStatValueDetailRouteArgs({this.key, this.scalingStatValueKey});

  final _i125.Key? key;

  final int? scalingStatValueKey;

  @override
  String toString() {
    return 'ScalingStatValueDetailRouteArgs{key: $key, scalingStatValueKey: $scalingStatValueKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ScalingStatValueDetailRouteArgs) return false;
    return key == other.key && scalingStatValueKey == other.scalingStatValueKey;
  }

  @override
  int get hashCode => key.hashCode ^ scalingStatValueKey.hashCode;
}

/// generated route for
/// [_i104.ScalingStatValueListPage]
class ScalingStatValueListRoute extends _i124.PageRouteInfo<void> {
  const ScalingStatValueListRoute({List<_i124.PageRouteInfo>? children})
    : super(ScalingStatValueListRoute.name, initialChildren: children);

  static const String name = 'ScalingStatValueListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i104.ScalingStatValueListPage();
    },
  );
}

/// generated route for
/// [_i105.SettingPage]
class SettingRoute extends _i124.PageRouteInfo<SettingRouteArgs> {
  SettingRoute({
    _i125.Key? key,
    _i142.SettingSection initialSection = _i142.SettingSection.appearance,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SettingRoute.name,
         args: SettingRouteArgs(key: key, initialSection: initialSection),
         initialChildren: children,
       );

  static const String name = 'SettingRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SettingRouteArgs>(
        orElse: () => const SettingRouteArgs(),
      );
      return _i105.SettingPage(
        key: args.key,
        initialSection: args.initialSection,
      );
    },
  );
}

class SettingRouteArgs {
  const SettingRouteArgs({
    this.key,
    this.initialSection = _i142.SettingSection.appearance,
  });

  final _i125.Key? key;

  final _i142.SettingSection initialSection;

  @override
  String toString() {
    return 'SettingRouteArgs{key: $key, initialSection: $initialSection}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SettingRouteArgs) return false;
    return key == other.key && initialSection == other.initialSection;
  }

  @override
  int get hashCode => key.hashCode ^ initialSection.hashCode;
}

/// generated route for
/// [_i106.SkillLineDetailPage]
class SkillLineDetailRoute
    extends _i124.PageRouteInfo<SkillLineDetailRouteArgs> {
  SkillLineDetailRoute({
    _i125.Key? key,
    int? skillLineKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SkillLineDetailRoute.name,
         args: SkillLineDetailRouteArgs(key: key, skillLineKey: skillLineKey),
         initialChildren: children,
       );

  static const String name = 'SkillLineDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SkillLineDetailRouteArgs>(
        orElse: () => const SkillLineDetailRouteArgs(),
      );
      return _i106.SkillLineDetailPage(
        key: args.key,
        skillLineKey: args.skillLineKey,
      );
    },
  );
}

class SkillLineDetailRouteArgs {
  const SkillLineDetailRouteArgs({this.key, this.skillLineKey});

  final _i125.Key? key;

  final int? skillLineKey;

  @override
  String toString() {
    return 'SkillLineDetailRouteArgs{key: $key, skillLineKey: $skillLineKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SkillLineDetailRouteArgs) return false;
    return key == other.key && skillLineKey == other.skillLineKey;
  }

  @override
  int get hashCode => key.hashCode ^ skillLineKey.hashCode;
}

/// generated route for
/// [_i107.SkillLineListPage]
class SkillLineListRoute extends _i124.PageRouteInfo<void> {
  const SkillLineListRoute({List<_i124.PageRouteInfo>? children})
    : super(SkillLineListRoute.name, initialChildren: children);

  static const String name = 'SkillLineListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i107.SkillLineListPage();
    },
  );
}

/// generated route for
/// [_i108.SkinningLootTemplateDetailPage]
class SkinningLootTemplateDetailRoute
    extends _i124.PageRouteInfo<SkinningLootTemplateDetailRouteArgs> {
  SkinningLootTemplateDetailRoute({
    _i125.Key? key,
    _i143.SkinningLootTemplateKey? skinningLootTemplateKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SkinningLootTemplateDetailRoute.name,
         args: SkinningLootTemplateDetailRouteArgs(
           key: key,
           skinningLootTemplateKey: skinningLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'SkinningLootTemplateDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SkinningLootTemplateDetailRouteArgs>(
        orElse: () => const SkinningLootTemplateDetailRouteArgs(),
      );
      return _i108.SkinningLootTemplateDetailPage(
        key: args.key,
        skinningLootTemplateKey: args.skinningLootTemplateKey,
      );
    },
  );
}

class SkinningLootTemplateDetailRouteArgs {
  const SkinningLootTemplateDetailRouteArgs({
    this.key,
    this.skinningLootTemplateKey,
  });

  final _i125.Key? key;

  final _i143.SkinningLootTemplateKey? skinningLootTemplateKey;

  @override
  String toString() {
    return 'SkinningLootTemplateDetailRouteArgs{key: $key, skinningLootTemplateKey: $skinningLootTemplateKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SkinningLootTemplateDetailRouteArgs) return false;
    return key == other.key &&
        skinningLootTemplateKey == other.skinningLootTemplateKey;
  }

  @override
  int get hashCode => key.hashCode ^ skinningLootTemplateKey.hashCode;
}

/// generated route for
/// [_i109.SkinningLootTemplateListPage]
class SkinningLootTemplateListRoute extends _i124.PageRouteInfo<void> {
  const SkinningLootTemplateListRoute({List<_i124.PageRouteInfo>? children})
    : super(SkinningLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'SkinningLootTemplateListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i109.SkinningLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i110.SmartScriptDetailPage]
class SmartScriptDetailRoute
    extends _i124.PageRouteInfo<SmartScriptDetailRouteArgs> {
  SmartScriptDetailRoute({
    _i125.Key? key,
    _i144.SmartScriptKey? scriptKey,
    int? initialEntryOrGuid,
    int? initialSourceType,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SmartScriptDetailRoute.name,
         args: SmartScriptDetailRouteArgs(
           key: key,
           scriptKey: scriptKey,
           initialEntryOrGuid: initialEntryOrGuid,
           initialSourceType: initialSourceType,
         ),
         initialChildren: children,
       );

  static const String name = 'SmartScriptDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SmartScriptDetailRouteArgs>(
        orElse: () => const SmartScriptDetailRouteArgs(),
      );
      return _i110.SmartScriptDetailPage(
        key: args.key,
        scriptKey: args.scriptKey,
        initialEntryOrGuid: args.initialEntryOrGuid,
        initialSourceType: args.initialSourceType,
      );
    },
  );
}

class SmartScriptDetailRouteArgs {
  const SmartScriptDetailRouteArgs({
    this.key,
    this.scriptKey,
    this.initialEntryOrGuid,
    this.initialSourceType,
  });

  final _i125.Key? key;

  final _i144.SmartScriptKey? scriptKey;

  final int? initialEntryOrGuid;

  final int? initialSourceType;

  @override
  String toString() {
    return 'SmartScriptDetailRouteArgs{key: $key, scriptKey: $scriptKey, initialEntryOrGuid: $initialEntryOrGuid, initialSourceType: $initialSourceType}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SmartScriptDetailRouteArgs) return false;
    return key == other.key &&
        scriptKey == other.scriptKey &&
        initialEntryOrGuid == other.initialEntryOrGuid &&
        initialSourceType == other.initialSourceType;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      scriptKey.hashCode ^
      initialEntryOrGuid.hashCode ^
      initialSourceType.hashCode;
}

/// generated route for
/// [_i111.SmartScriptListPage]
class SmartScriptListRoute extends _i124.PageRouteInfo<void> {
  const SmartScriptListRoute({List<_i124.PageRouteInfo>? children})
    : super(SmartScriptListRoute.name, initialChildren: children);

  static const String name = 'SmartScriptListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i111.SmartScriptListPage();
    },
  );
}

/// generated route for
/// [_i112.SpellDetailPage]
class SpellDetailRoute extends _i124.PageRouteInfo<SpellDetailRouteArgs> {
  SpellDetailRoute({
    _i125.Key? key,
    int? spellKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SpellDetailRoute.name,
         args: SpellDetailRouteArgs(key: key, spellKey: spellKey),
         initialChildren: children,
       );

  static const String name = 'SpellDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpellDetailRouteArgs>(
        orElse: () => const SpellDetailRouteArgs(),
      );
      return _i112.SpellDetailPage(key: args.key, spellKey: args.spellKey);
    },
  );
}

class SpellDetailRouteArgs {
  const SpellDetailRouteArgs({this.key, this.spellKey});

  final _i125.Key? key;

  final int? spellKey;

  @override
  String toString() {
    return 'SpellDetailRouteArgs{key: $key, spellKey: $spellKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SpellDetailRouteArgs) return false;
    return key == other.key && spellKey == other.spellKey;
  }

  @override
  int get hashCode => key.hashCode ^ spellKey.hashCode;
}

/// generated route for
/// [_i113.SpellGroupDetailPage]
class SpellGroupDetailRoute
    extends _i124.PageRouteInfo<SpellGroupDetailRouteArgs> {
  SpellGroupDetailRoute({
    _i125.Key? key,
    int? spellGroupKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SpellGroupDetailRoute.name,
         args: SpellGroupDetailRouteArgs(
           key: key,
           spellGroupKey: spellGroupKey,
         ),
         initialChildren: children,
       );

  static const String name = 'SpellGroupDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpellGroupDetailRouteArgs>(
        orElse: () => const SpellGroupDetailRouteArgs(),
      );
      return _i113.SpellGroupDetailPage(
        key: args.key,
        spellGroupKey: args.spellGroupKey,
      );
    },
  );
}

class SpellGroupDetailRouteArgs {
  const SpellGroupDetailRouteArgs({this.key, this.spellGroupKey});

  final _i125.Key? key;

  final int? spellGroupKey;

  @override
  String toString() {
    return 'SpellGroupDetailRouteArgs{key: $key, spellGroupKey: $spellGroupKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SpellGroupDetailRouteArgs) return false;
    return key == other.key && spellGroupKey == other.spellGroupKey;
  }

  @override
  int get hashCode => key.hashCode ^ spellGroupKey.hashCode;
}

/// generated route for
/// [_i114.SpellGroupListPage]
class SpellGroupListRoute extends _i124.PageRouteInfo<void> {
  const SpellGroupListRoute({List<_i124.PageRouteInfo>? children})
    : super(SpellGroupListRoute.name, initialChildren: children);

  static const String name = 'SpellGroupListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i114.SpellGroupListPage();
    },
  );
}

/// generated route for
/// [_i115.SpellItemEnchantmentDetailPage]
class SpellItemEnchantmentDetailRoute
    extends _i124.PageRouteInfo<SpellItemEnchantmentDetailRouteArgs> {
  SpellItemEnchantmentDetailRoute({
    _i125.Key? key,
    int? spellItemEnchantmentKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         SpellItemEnchantmentDetailRoute.name,
         args: SpellItemEnchantmentDetailRouteArgs(
           key: key,
           spellItemEnchantmentKey: spellItemEnchantmentKey,
         ),
         initialChildren: children,
       );

  static const String name = 'SpellItemEnchantmentDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpellItemEnchantmentDetailRouteArgs>(
        orElse: () => const SpellItemEnchantmentDetailRouteArgs(),
      );
      return _i115.SpellItemEnchantmentDetailPage(
        key: args.key,
        spellItemEnchantmentKey: args.spellItemEnchantmentKey,
      );
    },
  );
}

class SpellItemEnchantmentDetailRouteArgs {
  const SpellItemEnchantmentDetailRouteArgs({
    this.key,
    this.spellItemEnchantmentKey,
  });

  final _i125.Key? key;

  final int? spellItemEnchantmentKey;

  @override
  String toString() {
    return 'SpellItemEnchantmentDetailRouteArgs{key: $key, spellItemEnchantmentKey: $spellItemEnchantmentKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SpellItemEnchantmentDetailRouteArgs) return false;
    return key == other.key &&
        spellItemEnchantmentKey == other.spellItemEnchantmentKey;
  }

  @override
  int get hashCode => key.hashCode ^ spellItemEnchantmentKey.hashCode;
}

/// generated route for
/// [_i116.SpellItemEnchantmentListPage]
class SpellItemEnchantmentListRoute extends _i124.PageRouteInfo<void> {
  const SpellItemEnchantmentListRoute({List<_i124.PageRouteInfo>? children})
    : super(SpellItemEnchantmentListRoute.name, initialChildren: children);

  static const String name = 'SpellItemEnchantmentListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i116.SpellItemEnchantmentListPage();
    },
  );
}

/// generated route for
/// [_i117.SpellListPage]
class SpellListRoute extends _i124.PageRouteInfo<void> {
  const SpellListRoute({List<_i124.PageRouteInfo>? children})
    : super(SpellListRoute.name, initialChildren: children);

  static const String name = 'SpellListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i117.SpellListPage();
    },
  );
}

/// generated route for
/// [_i118.TalentDetailPage]
class TalentDetailRoute extends _i124.PageRouteInfo<TalentDetailRouteArgs> {
  TalentDetailRoute({
    _i125.Key? key,
    int? talentKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         TalentDetailRoute.name,
         args: TalentDetailRouteArgs(key: key, talentKey: talentKey),
         initialChildren: children,
       );

  static const String name = 'TalentDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TalentDetailRouteArgs>(
        orElse: () => const TalentDetailRouteArgs(),
      );
      return _i118.TalentDetailPage(key: args.key, talentKey: args.talentKey);
    },
  );
}

class TalentDetailRouteArgs {
  const TalentDetailRouteArgs({this.key, this.talentKey});

  final _i125.Key? key;

  final int? talentKey;

  @override
  String toString() {
    return 'TalentDetailRouteArgs{key: $key, talentKey: $talentKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TalentDetailRouteArgs) return false;
    return key == other.key && talentKey == other.talentKey;
  }

  @override
  int get hashCode => key.hashCode ^ talentKey.hashCode;
}

/// generated route for
/// [_i119.TalentListPage]
class TalentListRoute extends _i124.PageRouteInfo<void> {
  const TalentListRoute({List<_i124.PageRouteInfo>? children})
    : super(TalentListRoute.name, initialChildren: children);

  static const String name = 'TalentListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i119.TalentListPage();
    },
  );
}

/// generated route for
/// [_i120.TrainerDetailPage]
class TrainerDetailRoute extends _i124.PageRouteInfo<TrainerDetailRouteArgs> {
  TrainerDetailRoute({
    _i125.Key? key,
    int? trainerKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         TrainerDetailRoute.name,
         args: TrainerDetailRouteArgs(key: key, trainerKey: trainerKey),
         initialChildren: children,
       );

  static const String name = 'TrainerDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TrainerDetailRouteArgs>(
        orElse: () => const TrainerDetailRouteArgs(),
      );
      return _i120.TrainerDetailPage(
        key: args.key,
        trainerKey: args.trainerKey,
      );
    },
  );
}

class TrainerDetailRouteArgs {
  const TrainerDetailRouteArgs({this.key, this.trainerKey});

  final _i125.Key? key;

  final int? trainerKey;

  @override
  String toString() {
    return 'TrainerDetailRouteArgs{key: $key, trainerKey: $trainerKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TrainerDetailRouteArgs) return false;
    return key == other.key && trainerKey == other.trainerKey;
  }

  @override
  int get hashCode => key.hashCode ^ trainerKey.hashCode;
}

/// generated route for
/// [_i121.TrainerListPage]
class TrainerListRoute extends _i124.PageRouteInfo<void> {
  const TrainerListRoute({List<_i124.PageRouteInfo>? children})
    : super(TrainerListRoute.name, initialChildren: children);

  static const String name = 'TrainerListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i121.TrainerListPage();
    },
  );
}

/// generated route for
/// [_i122.WaypointDataDetailPage]
class WaypointDataDetailRoute
    extends _i124.PageRouteInfo<WaypointDataDetailRouteArgs> {
  WaypointDataDetailRoute({
    _i125.Key? key,
    _i145.WaypointDataPointKey? waypointDataPointKey,
    List<_i124.PageRouteInfo>? children,
  }) : super(
         WaypointDataDetailRoute.name,
         args: WaypointDataDetailRouteArgs(
           key: key,
           waypointDataPointKey: waypointDataPointKey,
         ),
         initialChildren: children,
       );

  static const String name = 'WaypointDataDetailRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WaypointDataDetailRouteArgs>(
        orElse: () => const WaypointDataDetailRouteArgs(),
      );
      return _i122.WaypointDataDetailPage(
        key: args.key,
        waypointDataPointKey: args.waypointDataPointKey,
      );
    },
  );
}

class WaypointDataDetailRouteArgs {
  const WaypointDataDetailRouteArgs({this.key, this.waypointDataPointKey});

  final _i125.Key? key;

  final _i145.WaypointDataPointKey? waypointDataPointKey;

  @override
  String toString() {
    return 'WaypointDataDetailRouteArgs{key: $key, waypointDataPointKey: $waypointDataPointKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WaypointDataDetailRouteArgs) return false;
    return key == other.key &&
        waypointDataPointKey == other.waypointDataPointKey;
  }

  @override
  int get hashCode => key.hashCode ^ waypointDataPointKey.hashCode;
}

/// generated route for
/// [_i123.WaypointDataListPage]
class WaypointDataListRoute extends _i124.PageRouteInfo<void> {
  const WaypointDataListRoute({List<_i124.PageRouteInfo>? children})
    : super(WaypointDataListRoute.name, initialChildren: children);

  static const String name = 'WaypointDataListRoute';

  static _i124.PageInfo page = _i124.PageInfo(
    name,
    builder: (data) {
      return const _i123.WaypointDataListPage();
    },
  );
}
