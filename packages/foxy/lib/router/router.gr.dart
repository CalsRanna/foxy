// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i77;
import 'package:flutter/material.dart' as _i78;
import 'package:foxy/entity/condition_entity.dart' as _i79;
import 'package:foxy/entity/creature_text_entity.dart' as _i80;
import 'package:foxy/entity/disenchant_loot_template_entity.dart' as _i81;
import 'package:foxy/entity/gossip_menu_entity.dart' as _i82;
import 'package:foxy/entity/item_enchantment_template_entity.dart' as _i83;
import 'package:foxy/entity/player_create_info_entity.dart' as _i84;
import 'package:foxy/entity/reference_loot_template_entity.dart' as _i85;
import 'package:foxy/entity/smart_script_entity.dart' as _i87;
import 'package:foxy/page/achievement/achievement_detail_page.dart' as _i1;
import 'package:foxy/page/achievement/achievement_list_page.dart' as _i2;
import 'package:foxy/page/agent/agent_page.dart' as _i3;
import 'package:foxy/page/area_table/area_table_detail_page.dart' as _i4;
import 'package:foxy/page/area_table/area_table_list_page.dart' as _i5;
import 'package:foxy/page/bootstrap/bootstrap_page.dart' as _i6;
import 'package:foxy/page/broadcast_text/broadcast_text_detail_page.dart'
    as _i7;
import 'package:foxy/page/broadcast_text/broadcast_text_list_page.dart' as _i8;
import 'package:foxy/page/condition/condition_detail_page.dart' as _i9;
import 'package:foxy/page/condition/condition_list_page.dart' as _i10;
import 'package:foxy/page/creature_template/creature_template_detail_page.dart'
    as _i11;
import 'package:foxy/page/creature_template/creature_template_list_page.dart'
    as _i12;
import 'package:foxy/page/creature_text/creature_text_detail_page.dart' as _i13;
import 'package:foxy/page/creature_text/creature_text_list_page.dart' as _i14;
import 'package:foxy/page/currency_type/currency_type_detail_page.dart' as _i15;
import 'package:foxy/page/currency_type/currency_type_list_page.dart' as _i16;
import 'package:foxy/page/dashboard/dashboard_page.dart' as _i17;
import 'package:foxy/page/disenchant_loot_template/disenchant_loot_template_detail_page.dart'
    as _i18;
import 'package:foxy/page/disenchant_loot_template/disenchant_loot_template_list_page.dart'
    as _i19;
import 'package:foxy/page/emote_text/emote_text_detail_page.dart' as _i22;
import 'package:foxy/page/emote_text/emote_text_list_page.dart' as _i23;
import 'package:foxy/page/emote_text_data/emote_text_data_detail_page.dart'
    as _i20;
import 'package:foxy/page/emote_text_data/emote_text_data_list_page.dart'
    as _i21;
import 'package:foxy/page/game_object/game_object_template_detail_page.dart'
    as _i24;
import 'package:foxy/page/game_object/game_object_template_list_page.dart'
    as _i25;
import 'package:foxy/page/gem_property/gem_property_detail_page.dart' as _i26;
import 'package:foxy/page/gem_property/gem_property_list_page.dart' as _i27;
import 'package:foxy/page/glyph_property/glyph_property_detail_page.dart'
    as _i28;
import 'package:foxy/page/glyph_property/glyph_property_list_page.dart' as _i29;
import 'package:foxy/page/gossip_menu/gossip_menu_detail_page.dart' as _i30;
import 'package:foxy/page/gossip_menu/gossip_menu_list_page.dart' as _i31;
import 'package:foxy/page/item/item_template_detail_page.dart' as _i38;
import 'package:foxy/page/item/item_template_list_page.dart' as _i39;
import 'package:foxy/page/item_enchantment_template/item_enchantment_template_detail_page.dart'
    as _i32;
import 'package:foxy/page/item_enchantment_template/item_enchantment_template_list_page.dart'
    as _i33;
import 'package:foxy/page/item_extended_cost/item_extended_cost_detail_page.dart'
    as _i34;
import 'package:foxy/page/item_extended_cost/item_extended_cost_list_page.dart'
    as _i35;
import 'package:foxy/page/item_set/item_set_detail_page.dart' as _i36;
import 'package:foxy/page/item_set/item_set_list_page.dart' as _i37;
import 'package:foxy/page/more/more_page.dart' as _i40;
import 'package:foxy/page/npc_text/npc_text_detail_page.dart' as _i41;
import 'package:foxy/page/npc_text/npc_text_list_page.dart' as _i42;
import 'package:foxy/page/page_text/page_text_detail_page.dart' as _i43;
import 'package:foxy/page/page_text/page_text_list_page.dart' as _i44;
import 'package:foxy/page/player_create_info/player_create_info_detail_page.dart'
    as _i45;
import 'package:foxy/page/player_create_info/player_create_info_list_page.dart'
    as _i46;
import 'package:foxy/page/quest/quest_template_detail_page.dart' as _i53;
import 'package:foxy/page/quest/quest_template_list_page.dart' as _i54;
import 'package:foxy/page/quest_faction_reward/quest_faction_reward_detail_page.dart'
    as _i47;
import 'package:foxy/page/quest_faction_reward/quest_faction_reward_list_page.dart'
    as _i48;
import 'package:foxy/page/quest_info/quest_info_detail_page.dart' as _i49;
import 'package:foxy/page/quest_info/quest_info_list_page.dart' as _i50;
import 'package:foxy/page/quest_sort/quest_sort_detail_page.dart' as _i51;
import 'package:foxy/page/quest_sort/quest_sort_list_page.dart' as _i52;
import 'package:foxy/page/reference_loot_template/reference_loot_template_detail_page.dart'
    as _i55;
import 'package:foxy/page/reference_loot_template/reference_loot_template_list_page.dart'
    as _i56;
import 'package:foxy/page/scaffold/scaffold_page.dart' as _i57;
import 'package:foxy/page/scaling_stat_distribution/scaling_stat_distribution_detail_page.dart'
    as _i58;
import 'package:foxy/page/scaling_stat_distribution/scaling_stat_distribution_list_page.dart'
    as _i59;
import 'package:foxy/page/scaling_stat_value/scaling_stat_value_detail_page.dart'
    as _i60;
import 'package:foxy/page/scaling_stat_value/scaling_stat_value_list_page.dart'
    as _i61;
import 'package:foxy/page/setting/setting_page.dart' as _i62;
import 'package:foxy/page/skill_line/skill_line_detail_page.dart' as _i63;
import 'package:foxy/page/skill_line/skill_line_list_page.dart' as _i64;
import 'package:foxy/page/smart_script/smart_script_detail_page.dart' as _i65;
import 'package:foxy/page/smart_script/smart_script_list_page.dart' as _i66;
import 'package:foxy/page/spell/spell_detail_page.dart' as _i67;
import 'package:foxy/page/spell/spell_list_page.dart' as _i72;
import 'package:foxy/page/spell_group/spell_group_detail_page.dart' as _i68;
import 'package:foxy/page/spell_group/spell_group_list_page.dart' as _i69;
import 'package:foxy/page/spell_item_enchantment/spell_item_enchantment_detail_page.dart'
    as _i70;
import 'package:foxy/page/spell_item_enchantment/spell_item_enchantment_list_page.dart'
    as _i71;
import 'package:foxy/page/talent/talent_detail_page.dart' as _i73;
import 'package:foxy/page/talent/talent_list_page.dart' as _i74;
import 'package:foxy/page/trainer/trainer_detail_page.dart' as _i75;
import 'package:foxy/page/trainer/trainer_list_page.dart' as _i76;
import 'package:foxy/router/setting_section.dart' as _i86;

/// generated route for
/// [_i1.AchievementDetailPage]
class AchievementDetailRoute
    extends _i77.PageRouteInfo<AchievementDetailRouteArgs> {
  AchievementDetailRoute({
    _i78.Key? key,
    int? achievementKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         AchievementDetailRoute.name,
         args: AchievementDetailRouteArgs(
           key: key,
           achievementKey: achievementKey,
         ),
         initialChildren: children,
       );

  static const String name = 'AchievementDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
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

  final _i78.Key? key;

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
class AchievementListRoute extends _i77.PageRouteInfo<void> {
  const AchievementListRoute({List<_i77.PageRouteInfo>? children})
    : super(AchievementListRoute.name, initialChildren: children);

  static const String name = 'AchievementListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i2.AchievementListPage();
    },
  );
}

/// generated route for
/// [_i3.AgentPage]
class AgentRoute extends _i77.PageRouteInfo<void> {
  const AgentRoute({List<_i77.PageRouteInfo>? children})
    : super(AgentRoute.name, initialChildren: children);

  static const String name = 'AgentRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i3.AgentPage();
    },
  );
}

/// generated route for
/// [_i4.AreaTableDetailPage]
class AreaTableDetailRoute
    extends _i77.PageRouteInfo<AreaTableDetailRouteArgs> {
  AreaTableDetailRoute({
    _i78.Key? key,
    int? areaTableKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         AreaTableDetailRoute.name,
         args: AreaTableDetailRouteArgs(key: key, areaTableKey: areaTableKey),
         initialChildren: children,
       );

  static const String name = 'AreaTableDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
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

  final _i78.Key? key;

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
class AreaTableListRoute extends _i77.PageRouteInfo<void> {
  const AreaTableListRoute({List<_i77.PageRouteInfo>? children})
    : super(AreaTableListRoute.name, initialChildren: children);

  static const String name = 'AreaTableListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i5.AreaTableListPage();
    },
  );
}

/// generated route for
/// [_i6.BootstrapPage]
class BootstrapRoute extends _i77.PageRouteInfo<void> {
  const BootstrapRoute({List<_i77.PageRouteInfo>? children})
    : super(BootstrapRoute.name, initialChildren: children);

  static const String name = 'BootstrapRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i6.BootstrapPage();
    },
  );
}

/// generated route for
/// [_i7.BroadcastTextDetailPage]
class BroadcastTextDetailRoute
    extends _i77.PageRouteInfo<BroadcastTextDetailRouteArgs> {
  BroadcastTextDetailRoute({
    _i78.Key? key,
    int? broadcastTextKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         BroadcastTextDetailRoute.name,
         args: BroadcastTextDetailRouteArgs(
           key: key,
           broadcastTextKey: broadcastTextKey,
         ),
         initialChildren: children,
       );

  static const String name = 'BroadcastTextDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BroadcastTextDetailRouteArgs>(
        orElse: () => const BroadcastTextDetailRouteArgs(),
      );
      return _i7.BroadcastTextDetailPage(
        key: args.key,
        broadcastTextKey: args.broadcastTextKey,
      );
    },
  );
}

class BroadcastTextDetailRouteArgs {
  const BroadcastTextDetailRouteArgs({this.key, this.broadcastTextKey});

  final _i78.Key? key;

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
/// [_i8.BroadcastTextListPage]
class BroadcastTextListRoute extends _i77.PageRouteInfo<void> {
  const BroadcastTextListRoute({List<_i77.PageRouteInfo>? children})
    : super(BroadcastTextListRoute.name, initialChildren: children);

  static const String name = 'BroadcastTextListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i8.BroadcastTextListPage();
    },
  );
}

/// generated route for
/// [_i9.ConditionDetailPage]
class ConditionDetailRoute
    extends _i77.PageRouteInfo<ConditionDetailRouteArgs> {
  ConditionDetailRoute({
    _i78.Key? key,
    _i79.ConditionKey? conditionKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ConditionDetailRoute.name,
         args: ConditionDetailRouteArgs(key: key, conditionKey: conditionKey),
         initialChildren: children,
       );

  static const String name = 'ConditionDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConditionDetailRouteArgs>(
        orElse: () => const ConditionDetailRouteArgs(),
      );
      return _i9.ConditionDetailPage(
        key: args.key,
        conditionKey: args.conditionKey,
      );
    },
  );
}

class ConditionDetailRouteArgs {
  const ConditionDetailRouteArgs({this.key, this.conditionKey});

  final _i78.Key? key;

  final _i79.ConditionKey? conditionKey;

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
/// [_i10.ConditionListPage]
class ConditionListRoute extends _i77.PageRouteInfo<void> {
  const ConditionListRoute({List<_i77.PageRouteInfo>? children})
    : super(ConditionListRoute.name, initialChildren: children);

  static const String name = 'ConditionListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i10.ConditionListPage();
    },
  );
}

/// generated route for
/// [_i11.CreatureTemplateDetailPage]
class CreatureTemplateDetailRoute
    extends _i77.PageRouteInfo<CreatureTemplateDetailRouteArgs> {
  CreatureTemplateDetailRoute({
    _i78.Key? key,
    int? creatureTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         CreatureTemplateDetailRoute.name,
         args: CreatureTemplateDetailRouteArgs(
           key: key,
           creatureTemplateKey: creatureTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CreatureTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatureTemplateDetailRouteArgs>(
        orElse: () => const CreatureTemplateDetailRouteArgs(),
      );
      return _i11.CreatureTemplateDetailPage(
        key: args.key,
        creatureTemplateKey: args.creatureTemplateKey,
      );
    },
  );
}

class CreatureTemplateDetailRouteArgs {
  const CreatureTemplateDetailRouteArgs({this.key, this.creatureTemplateKey});

  final _i78.Key? key;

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
/// [_i12.CreatureTemplateListPage]
class CreatureTemplateListRoute extends _i77.PageRouteInfo<void> {
  const CreatureTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(CreatureTemplateListRoute.name, initialChildren: children);

  static const String name = 'CreatureTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i12.CreatureTemplateListPage();
    },
  );
}

/// generated route for
/// [_i13.CreatureTextDetailPage]
class CreatureTextDetailRoute
    extends _i77.PageRouteInfo<CreatureTextDetailRouteArgs> {
  CreatureTextDetailRoute({
    _i78.Key? key,
    _i80.CreatureTextKey? creatureTextKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         CreatureTextDetailRoute.name,
         args: CreatureTextDetailRouteArgs(
           key: key,
           creatureTextKey: creatureTextKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CreatureTextDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatureTextDetailRouteArgs>(
        orElse: () => const CreatureTextDetailRouteArgs(),
      );
      return _i13.CreatureTextDetailPage(
        key: args.key,
        creatureTextKey: args.creatureTextKey,
      );
    },
  );
}

class CreatureTextDetailRouteArgs {
  const CreatureTextDetailRouteArgs({this.key, this.creatureTextKey});

  final _i78.Key? key;

  final _i80.CreatureTextKey? creatureTextKey;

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
/// [_i14.CreatureTextListPage]
class CreatureTextListRoute extends _i77.PageRouteInfo<void> {
  const CreatureTextListRoute({List<_i77.PageRouteInfo>? children})
    : super(CreatureTextListRoute.name, initialChildren: children);

  static const String name = 'CreatureTextListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i14.CreatureTextListPage();
    },
  );
}

/// generated route for
/// [_i15.CurrencyTypeDetailPage]
class CurrencyTypeDetailRoute
    extends _i77.PageRouteInfo<CurrencyTypeDetailRouteArgs> {
  CurrencyTypeDetailRoute({
    _i78.Key? key,
    int? currencyTypeKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         CurrencyTypeDetailRoute.name,
         args: CurrencyTypeDetailRouteArgs(
           key: key,
           currencyTypeKey: currencyTypeKey,
         ),
         initialChildren: children,
       );

  static const String name = 'CurrencyTypeDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CurrencyTypeDetailRouteArgs>(
        orElse: () => const CurrencyTypeDetailRouteArgs(),
      );
      return _i15.CurrencyTypeDetailPage(
        key: args.key,
        currencyTypeKey: args.currencyTypeKey,
      );
    },
  );
}

class CurrencyTypeDetailRouteArgs {
  const CurrencyTypeDetailRouteArgs({this.key, this.currencyTypeKey});

  final _i78.Key? key;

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
/// [_i16.CurrencyTypeListPage]
class CurrencyTypeListRoute extends _i77.PageRouteInfo<void> {
  const CurrencyTypeListRoute({List<_i77.PageRouteInfo>? children})
    : super(CurrencyTypeListRoute.name, initialChildren: children);

  static const String name = 'CurrencyTypeListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i16.CurrencyTypeListPage();
    },
  );
}

/// generated route for
/// [_i17.DashboardPage]
class DashboardRoute extends _i77.PageRouteInfo<void> {
  const DashboardRoute({List<_i77.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i17.DashboardPage();
    },
  );
}

/// generated route for
/// [_i18.DisenchantLootTemplateDetailPage]
class DisenchantLootTemplateDetailRoute
    extends _i77.PageRouteInfo<DisenchantLootTemplateDetailRouteArgs> {
  DisenchantLootTemplateDetailRoute({
    _i78.Key? key,
    _i81.DisenchantLootTemplateKey? disenchantLootTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         DisenchantLootTemplateDetailRoute.name,
         args: DisenchantLootTemplateDetailRouteArgs(
           key: key,
           disenchantLootTemplateKey: disenchantLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'DisenchantLootTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DisenchantLootTemplateDetailRouteArgs>(
        orElse: () => const DisenchantLootTemplateDetailRouteArgs(),
      );
      return _i18.DisenchantLootTemplateDetailPage(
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

  final _i78.Key? key;

  final _i81.DisenchantLootTemplateKey? disenchantLootTemplateKey;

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
/// [_i19.DisenchantLootTemplateListPage]
class DisenchantLootTemplateListRoute extends _i77.PageRouteInfo<void> {
  const DisenchantLootTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(DisenchantLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'DisenchantLootTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i19.DisenchantLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i20.EmoteTextDataDetailPage]
class EmoteTextDataDetailRoute
    extends _i77.PageRouteInfo<EmoteTextDataDetailRouteArgs> {
  EmoteTextDataDetailRoute({
    _i78.Key? key,
    int? emoteTextDataKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         EmoteTextDataDetailRoute.name,
         args: EmoteTextDataDetailRouteArgs(
           key: key,
           emoteTextDataKey: emoteTextDataKey,
         ),
         initialChildren: children,
       );

  static const String name = 'EmoteTextDataDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EmoteTextDataDetailRouteArgs>(
        orElse: () => const EmoteTextDataDetailRouteArgs(),
      );
      return _i20.EmoteTextDataDetailPage(
        key: args.key,
        emoteTextDataKey: args.emoteTextDataKey,
      );
    },
  );
}

class EmoteTextDataDetailRouteArgs {
  const EmoteTextDataDetailRouteArgs({this.key, this.emoteTextDataKey});

  final _i78.Key? key;

  final int? emoteTextDataKey;

  @override
  String toString() {
    return 'EmoteTextDataDetailRouteArgs{key: $key, emoteTextDataKey: $emoteTextDataKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EmoteTextDataDetailRouteArgs) return false;
    return key == other.key && emoteTextDataKey == other.emoteTextDataKey;
  }

  @override
  int get hashCode => key.hashCode ^ emoteTextDataKey.hashCode;
}

/// generated route for
/// [_i21.EmoteTextDataListPage]
class EmoteTextDataListRoute extends _i77.PageRouteInfo<void> {
  const EmoteTextDataListRoute({List<_i77.PageRouteInfo>? children})
    : super(EmoteTextDataListRoute.name, initialChildren: children);

  static const String name = 'EmoteTextDataListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i21.EmoteTextDataListPage();
    },
  );
}

/// generated route for
/// [_i22.EmoteTextDetailPage]
class EmoteTextDetailRoute
    extends _i77.PageRouteInfo<EmoteTextDetailRouteArgs> {
  EmoteTextDetailRoute({
    _i78.Key? key,
    int? emoteTextKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         EmoteTextDetailRoute.name,
         args: EmoteTextDetailRouteArgs(key: key, emoteTextKey: emoteTextKey),
         initialChildren: children,
       );

  static const String name = 'EmoteTextDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EmoteTextDetailRouteArgs>(
        orElse: () => const EmoteTextDetailRouteArgs(),
      );
      return _i22.EmoteTextDetailPage(
        key: args.key,
        emoteTextKey: args.emoteTextKey,
      );
    },
  );
}

class EmoteTextDetailRouteArgs {
  const EmoteTextDetailRouteArgs({this.key, this.emoteTextKey});

  final _i78.Key? key;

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
/// [_i23.EmoteTextListPage]
class EmoteTextListRoute extends _i77.PageRouteInfo<void> {
  const EmoteTextListRoute({List<_i77.PageRouteInfo>? children})
    : super(EmoteTextListRoute.name, initialChildren: children);

  static const String name = 'EmoteTextListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i23.EmoteTextListPage();
    },
  );
}

/// generated route for
/// [_i24.GameObjectTemplateDetailPage]
class GameObjectTemplateDetailRoute
    extends _i77.PageRouteInfo<GameObjectTemplateDetailRouteArgs> {
  GameObjectTemplateDetailRoute({
    _i78.Key? key,
    int? gameObjectTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         GameObjectTemplateDetailRoute.name,
         args: GameObjectTemplateDetailRouteArgs(
           key: key,
           gameObjectTemplateKey: gameObjectTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GameObjectTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GameObjectTemplateDetailRouteArgs>(
        orElse: () => const GameObjectTemplateDetailRouteArgs(),
      );
      return _i24.GameObjectTemplateDetailPage(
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

  final _i78.Key? key;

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
/// [_i25.GameObjectTemplateListPage]
class GameObjectTemplateListRoute extends _i77.PageRouteInfo<void> {
  const GameObjectTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(GameObjectTemplateListRoute.name, initialChildren: children);

  static const String name = 'GameObjectTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i25.GameObjectTemplateListPage();
    },
  );
}

/// generated route for
/// [_i26.GemPropertyDetailPage]
class GemPropertyDetailRoute
    extends _i77.PageRouteInfo<GemPropertyDetailRouteArgs> {
  GemPropertyDetailRoute({
    _i78.Key? key,
    int? gemPropertyKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         GemPropertyDetailRoute.name,
         args: GemPropertyDetailRouteArgs(
           key: key,
           gemPropertyKey: gemPropertyKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GemPropertyDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GemPropertyDetailRouteArgs>(
        orElse: () => const GemPropertyDetailRouteArgs(),
      );
      return _i26.GemPropertyDetailPage(
        key: args.key,
        gemPropertyKey: args.gemPropertyKey,
      );
    },
  );
}

class GemPropertyDetailRouteArgs {
  const GemPropertyDetailRouteArgs({this.key, this.gemPropertyKey});

  final _i78.Key? key;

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
/// [_i27.GemPropertyListPage]
class GemPropertyListRoute extends _i77.PageRouteInfo<void> {
  const GemPropertyListRoute({List<_i77.PageRouteInfo>? children})
    : super(GemPropertyListRoute.name, initialChildren: children);

  static const String name = 'GemPropertyListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i27.GemPropertyListPage();
    },
  );
}

/// generated route for
/// [_i28.GlyphPropertyDetailPage]
class GlyphPropertyDetailRoute
    extends _i77.PageRouteInfo<GlyphPropertyDetailRouteArgs> {
  GlyphPropertyDetailRoute({
    _i78.Key? key,
    int? glyphPropertyKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         GlyphPropertyDetailRoute.name,
         args: GlyphPropertyDetailRouteArgs(
           key: key,
           glyphPropertyKey: glyphPropertyKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GlyphPropertyDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GlyphPropertyDetailRouteArgs>(
        orElse: () => const GlyphPropertyDetailRouteArgs(),
      );
      return _i28.GlyphPropertyDetailPage(
        key: args.key,
        glyphPropertyKey: args.glyphPropertyKey,
      );
    },
  );
}

class GlyphPropertyDetailRouteArgs {
  const GlyphPropertyDetailRouteArgs({this.key, this.glyphPropertyKey});

  final _i78.Key? key;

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
/// [_i29.GlyphPropertyListPage]
class GlyphPropertyListRoute extends _i77.PageRouteInfo<void> {
  const GlyphPropertyListRoute({List<_i77.PageRouteInfo>? children})
    : super(GlyphPropertyListRoute.name, initialChildren: children);

  static const String name = 'GlyphPropertyListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i29.GlyphPropertyListPage();
    },
  );
}

/// generated route for
/// [_i30.GossipMenuDetailPage]
class GossipMenuDetailRoute
    extends _i77.PageRouteInfo<GossipMenuDetailRouteArgs> {
  GossipMenuDetailRoute({
    _i78.Key? key,
    _i82.GossipMenuKey? gossipMenuKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         GossipMenuDetailRoute.name,
         args: GossipMenuDetailRouteArgs(
           key: key,
           gossipMenuKey: gossipMenuKey,
         ),
         initialChildren: children,
       );

  static const String name = 'GossipMenuDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GossipMenuDetailRouteArgs>(
        orElse: () => const GossipMenuDetailRouteArgs(),
      );
      return _i30.GossipMenuDetailPage(
        key: args.key,
        gossipMenuKey: args.gossipMenuKey,
      );
    },
  );
}

class GossipMenuDetailRouteArgs {
  const GossipMenuDetailRouteArgs({this.key, this.gossipMenuKey});

  final _i78.Key? key;

  final _i82.GossipMenuKey? gossipMenuKey;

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
/// [_i31.GossipMenuListPage]
class GossipMenuListRoute extends _i77.PageRouteInfo<void> {
  const GossipMenuListRoute({List<_i77.PageRouteInfo>? children})
    : super(GossipMenuListRoute.name, initialChildren: children);

  static const String name = 'GossipMenuListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i31.GossipMenuListPage();
    },
  );
}

/// generated route for
/// [_i32.ItemEnchantmentTemplateDetailPage]
class ItemEnchantmentTemplateDetailRoute
    extends _i77.PageRouteInfo<ItemEnchantmentTemplateDetailRouteArgs> {
  ItemEnchantmentTemplateDetailRoute({
    _i78.Key? key,
    _i83.ItemEnchantmentTemplateKey? itemEnchantmentTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ItemEnchantmentTemplateDetailRoute.name,
         args: ItemEnchantmentTemplateDetailRouteArgs(
           key: key,
           itemEnchantmentTemplateKey: itemEnchantmentTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemEnchantmentTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemEnchantmentTemplateDetailRouteArgs>(
        orElse: () => const ItemEnchantmentTemplateDetailRouteArgs(),
      );
      return _i32.ItemEnchantmentTemplateDetailPage(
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

  final _i78.Key? key;

  final _i83.ItemEnchantmentTemplateKey? itemEnchantmentTemplateKey;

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
/// [_i33.ItemEnchantmentTemplateListPage]
class ItemEnchantmentTemplateListRoute extends _i77.PageRouteInfo<void> {
  const ItemEnchantmentTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(ItemEnchantmentTemplateListRoute.name, initialChildren: children);

  static const String name = 'ItemEnchantmentTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i33.ItemEnchantmentTemplateListPage();
    },
  );
}

/// generated route for
/// [_i34.ItemExtendedCostDetailPage]
class ItemExtendedCostDetailRoute
    extends _i77.PageRouteInfo<ItemExtendedCostDetailRouteArgs> {
  ItemExtendedCostDetailRoute({
    _i78.Key? key,
    int? itemExtendedCostKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ItemExtendedCostDetailRoute.name,
         args: ItemExtendedCostDetailRouteArgs(
           key: key,
           itemExtendedCostKey: itemExtendedCostKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemExtendedCostDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemExtendedCostDetailRouteArgs>(
        orElse: () => const ItemExtendedCostDetailRouteArgs(),
      );
      return _i34.ItemExtendedCostDetailPage(
        key: args.key,
        itemExtendedCostKey: args.itemExtendedCostKey,
      );
    },
  );
}

class ItemExtendedCostDetailRouteArgs {
  const ItemExtendedCostDetailRouteArgs({this.key, this.itemExtendedCostKey});

  final _i78.Key? key;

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
/// [_i35.ItemExtendedCostListPage]
class ItemExtendedCostListRoute extends _i77.PageRouteInfo<void> {
  const ItemExtendedCostListRoute({List<_i77.PageRouteInfo>? children})
    : super(ItemExtendedCostListRoute.name, initialChildren: children);

  static const String name = 'ItemExtendedCostListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i35.ItemExtendedCostListPage();
    },
  );
}

/// generated route for
/// [_i36.ItemSetDetailPage]
class ItemSetDetailRoute extends _i77.PageRouteInfo<ItemSetDetailRouteArgs> {
  ItemSetDetailRoute({
    _i78.Key? key,
    int? itemSetKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ItemSetDetailRoute.name,
         args: ItemSetDetailRouteArgs(key: key, itemSetKey: itemSetKey),
         initialChildren: children,
       );

  static const String name = 'ItemSetDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemSetDetailRouteArgs>(
        orElse: () => const ItemSetDetailRouteArgs(),
      );
      return _i36.ItemSetDetailPage(key: args.key, itemSetKey: args.itemSetKey);
    },
  );
}

class ItemSetDetailRouteArgs {
  const ItemSetDetailRouteArgs({this.key, this.itemSetKey});

  final _i78.Key? key;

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
/// [_i37.ItemSetListPage]
class ItemSetListRoute extends _i77.PageRouteInfo<void> {
  const ItemSetListRoute({List<_i77.PageRouteInfo>? children})
    : super(ItemSetListRoute.name, initialChildren: children);

  static const String name = 'ItemSetListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i37.ItemSetListPage();
    },
  );
}

/// generated route for
/// [_i38.ItemTemplateDetailPage]
class ItemTemplateDetailRoute
    extends _i77.PageRouteInfo<ItemTemplateDetailRouteArgs> {
  ItemTemplateDetailRoute({
    _i78.Key? key,
    int? itemTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ItemTemplateDetailRoute.name,
         args: ItemTemplateDetailRouteArgs(
           key: key,
           itemTemplateKey: itemTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ItemTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemTemplateDetailRouteArgs>(
        orElse: () => const ItemTemplateDetailRouteArgs(),
      );
      return _i38.ItemTemplateDetailPage(
        key: args.key,
        itemTemplateKey: args.itemTemplateKey,
      );
    },
  );
}

class ItemTemplateDetailRouteArgs {
  const ItemTemplateDetailRouteArgs({this.key, this.itemTemplateKey});

  final _i78.Key? key;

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
/// [_i39.ItemTemplateListPage]
class ItemTemplateListRoute extends _i77.PageRouteInfo<void> {
  const ItemTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(ItemTemplateListRoute.name, initialChildren: children);

  static const String name = 'ItemTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i39.ItemTemplateListPage();
    },
  );
}

/// generated route for
/// [_i40.MorePage]
class MoreRoute extends _i77.PageRouteInfo<void> {
  const MoreRoute({List<_i77.PageRouteInfo>? children})
    : super(MoreRoute.name, initialChildren: children);

  static const String name = 'MoreRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i40.MorePage();
    },
  );
}

/// generated route for
/// [_i41.NpcTextDetailPage]
class NpcTextDetailRoute extends _i77.PageRouteInfo<NpcTextDetailRouteArgs> {
  NpcTextDetailRoute({
    _i78.Key? key,
    int? npcTextKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         NpcTextDetailRoute.name,
         args: NpcTextDetailRouteArgs(key: key, npcTextKey: npcTextKey),
         initialChildren: children,
       );

  static const String name = 'NpcTextDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NpcTextDetailRouteArgs>(
        orElse: () => const NpcTextDetailRouteArgs(),
      );
      return _i41.NpcTextDetailPage(key: args.key, npcTextKey: args.npcTextKey);
    },
  );
}

class NpcTextDetailRouteArgs {
  const NpcTextDetailRouteArgs({this.key, this.npcTextKey});

  final _i78.Key? key;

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
/// [_i42.NpcTextListPage]
class NpcTextListRoute extends _i77.PageRouteInfo<void> {
  const NpcTextListRoute({List<_i77.PageRouteInfo>? children})
    : super(NpcTextListRoute.name, initialChildren: children);

  static const String name = 'NpcTextListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i42.NpcTextListPage();
    },
  );
}

/// generated route for
/// [_i43.PageTextDetailPage]
class RouteTextDetailRoute
    extends _i77.PageRouteInfo<RouteTextDetailRouteArgs> {
  RouteTextDetailRoute({
    _i78.Key? key,
    int? pageTextKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         RouteTextDetailRoute.name,
         args: RouteTextDetailRouteArgs(key: key, pageTextKey: pageTextKey),
         initialChildren: children,
       );

  static const String name = 'RouteTextDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<RouteTextDetailRouteArgs>(
        orElse: () => const RouteTextDetailRouteArgs(),
      );
      return _i43.PageTextDetailPage(
        key: args.key,
        pageTextKey: args.pageTextKey,
      );
    },
  );
}

class RouteTextDetailRouteArgs {
  const RouteTextDetailRouteArgs({this.key, this.pageTextKey});

  final _i78.Key? key;

  final int? pageTextKey;

  @override
  String toString() {
    return 'RouteTextDetailRouteArgs{key: $key, pageTextKey: $pageTextKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RouteTextDetailRouteArgs) return false;
    return key == other.key && pageTextKey == other.pageTextKey;
  }

  @override
  int get hashCode => key.hashCode ^ pageTextKey.hashCode;
}

/// generated route for
/// [_i44.PageTextListPage]
class RouteTextListRoute extends _i77.PageRouteInfo<void> {
  const RouteTextListRoute({List<_i77.PageRouteInfo>? children})
    : super(RouteTextListRoute.name, initialChildren: children);

  static const String name = 'RouteTextListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i44.PageTextListPage();
    },
  );
}

/// generated route for
/// [_i45.PlayerCreateInfoDetailPage]
class PlayerCreateInfoDetailRoute
    extends _i77.PageRouteInfo<PlayerCreateInfoDetailRouteArgs> {
  PlayerCreateInfoDetailRoute({
    _i78.Key? key,
    _i84.PlayerCreateInfoKey? playerCreateInfoKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         PlayerCreateInfoDetailRoute.name,
         args: PlayerCreateInfoDetailRouteArgs(
           key: key,
           playerCreateInfoKey: playerCreateInfoKey,
         ),
         initialChildren: children,
       );

  static const String name = 'PlayerCreateInfoDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlayerCreateInfoDetailRouteArgs>(
        orElse: () => const PlayerCreateInfoDetailRouteArgs(),
      );
      return _i45.PlayerCreateInfoDetailPage(
        key: args.key,
        playerCreateInfoKey: args.playerCreateInfoKey,
      );
    },
  );
}

class PlayerCreateInfoDetailRouteArgs {
  const PlayerCreateInfoDetailRouteArgs({this.key, this.playerCreateInfoKey});

  final _i78.Key? key;

  final _i84.PlayerCreateInfoKey? playerCreateInfoKey;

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
/// [_i46.PlayerCreateInfoListPage]
class PlayerCreateInfoListRoute extends _i77.PageRouteInfo<void> {
  const PlayerCreateInfoListRoute({List<_i77.PageRouteInfo>? children})
    : super(PlayerCreateInfoListRoute.name, initialChildren: children);

  static const String name = 'PlayerCreateInfoListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i46.PlayerCreateInfoListPage();
    },
  );
}

/// generated route for
/// [_i47.QuestFactionRewardDetailPage]
class QuestFactionRewardDetailRoute
    extends _i77.PageRouteInfo<QuestFactionRewardDetailRouteArgs> {
  QuestFactionRewardDetailRoute({
    _i78.Key? key,
    int? questFactionRewardKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         QuestFactionRewardDetailRoute.name,
         args: QuestFactionRewardDetailRouteArgs(
           key: key,
           questFactionRewardKey: questFactionRewardKey,
         ),
         initialChildren: children,
       );

  static const String name = 'QuestFactionRewardDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestFactionRewardDetailRouteArgs>(
        orElse: () => const QuestFactionRewardDetailRouteArgs(),
      );
      return _i47.QuestFactionRewardDetailPage(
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

  final _i78.Key? key;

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
/// [_i48.QuestFactionRewardListPage]
class QuestFactionRewardListRoute extends _i77.PageRouteInfo<void> {
  const QuestFactionRewardListRoute({List<_i77.PageRouteInfo>? children})
    : super(QuestFactionRewardListRoute.name, initialChildren: children);

  static const String name = 'QuestFactionRewardListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i48.QuestFactionRewardListPage();
    },
  );
}

/// generated route for
/// [_i49.QuestInfoDetailPage]
class QuestInfoDetailRoute
    extends _i77.PageRouteInfo<QuestInfoDetailRouteArgs> {
  QuestInfoDetailRoute({
    _i78.Key? key,
    int? questInfoKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         QuestInfoDetailRoute.name,
         args: QuestInfoDetailRouteArgs(key: key, questInfoKey: questInfoKey),
         initialChildren: children,
       );

  static const String name = 'QuestInfoDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestInfoDetailRouteArgs>(
        orElse: () => const QuestInfoDetailRouteArgs(),
      );
      return _i49.QuestInfoDetailPage(
        key: args.key,
        questInfoKey: args.questInfoKey,
      );
    },
  );
}

class QuestInfoDetailRouteArgs {
  const QuestInfoDetailRouteArgs({this.key, this.questInfoKey});

  final _i78.Key? key;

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
/// [_i50.QuestInfoListPage]
class QuestInfoListRoute extends _i77.PageRouteInfo<void> {
  const QuestInfoListRoute({List<_i77.PageRouteInfo>? children})
    : super(QuestInfoListRoute.name, initialChildren: children);

  static const String name = 'QuestInfoListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i50.QuestInfoListPage();
    },
  );
}

/// generated route for
/// [_i51.QuestSortDetailPage]
class QuestSortDetailRoute
    extends _i77.PageRouteInfo<QuestSortDetailRouteArgs> {
  QuestSortDetailRoute({
    _i78.Key? key,
    int? questSortKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         QuestSortDetailRoute.name,
         args: QuestSortDetailRouteArgs(key: key, questSortKey: questSortKey),
         initialChildren: children,
       );

  static const String name = 'QuestSortDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestSortDetailRouteArgs>(
        orElse: () => const QuestSortDetailRouteArgs(),
      );
      return _i51.QuestSortDetailPage(
        key: args.key,
        questSortKey: args.questSortKey,
      );
    },
  );
}

class QuestSortDetailRouteArgs {
  const QuestSortDetailRouteArgs({this.key, this.questSortKey});

  final _i78.Key? key;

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
/// [_i52.QuestSortListPage]
class QuestSortListRoute extends _i77.PageRouteInfo<void> {
  const QuestSortListRoute({List<_i77.PageRouteInfo>? children})
    : super(QuestSortListRoute.name, initialChildren: children);

  static const String name = 'QuestSortListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i52.QuestSortListPage();
    },
  );
}

/// generated route for
/// [_i53.QuestTemplateDetailPage]
class QuestTemplateDetailRoute
    extends _i77.PageRouteInfo<QuestTemplateDetailRouteArgs> {
  QuestTemplateDetailRoute({
    _i78.Key? key,
    int? questTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         QuestTemplateDetailRoute.name,
         args: QuestTemplateDetailRouteArgs(
           key: key,
           questTemplateKey: questTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'QuestTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestTemplateDetailRouteArgs>(
        orElse: () => const QuestTemplateDetailRouteArgs(),
      );
      return _i53.QuestTemplateDetailPage(
        key: args.key,
        questTemplateKey: args.questTemplateKey,
      );
    },
  );
}

class QuestTemplateDetailRouteArgs {
  const QuestTemplateDetailRouteArgs({this.key, this.questTemplateKey});

  final _i78.Key? key;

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
/// [_i54.QuestTemplateListPage]
class QuestTemplateListRoute extends _i77.PageRouteInfo<void> {
  const QuestTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(QuestTemplateListRoute.name, initialChildren: children);

  static const String name = 'QuestTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i54.QuestTemplateListPage();
    },
  );
}

/// generated route for
/// [_i55.ReferenceLootTemplateDetailPage]
class ReferenceLootTemplateDetailRoute
    extends _i77.PageRouteInfo<ReferenceLootTemplateDetailRouteArgs> {
  ReferenceLootTemplateDetailRoute({
    _i78.Key? key,
    _i85.ReferenceLootTemplateKey? referenceLootTemplateKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ReferenceLootTemplateDetailRoute.name,
         args: ReferenceLootTemplateDetailRouteArgs(
           key: key,
           referenceLootTemplateKey: referenceLootTemplateKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ReferenceLootTemplateDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReferenceLootTemplateDetailRouteArgs>(
        orElse: () => const ReferenceLootTemplateDetailRouteArgs(),
      );
      return _i55.ReferenceLootTemplateDetailPage(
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

  final _i78.Key? key;

  final _i85.ReferenceLootTemplateKey? referenceLootTemplateKey;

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
/// [_i56.ReferenceLootTemplateListPage]
class ReferenceLootTemplateListRoute extends _i77.PageRouteInfo<void> {
  const ReferenceLootTemplateListRoute({List<_i77.PageRouteInfo>? children})
    : super(ReferenceLootTemplateListRoute.name, initialChildren: children);

  static const String name = 'ReferenceLootTemplateListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i56.ReferenceLootTemplateListPage();
    },
  );
}

/// generated route for
/// [_i57.ScaffoldPage]
class ScaffoldRoute extends _i77.PageRouteInfo<void> {
  const ScaffoldRoute({List<_i77.PageRouteInfo>? children})
    : super(ScaffoldRoute.name, initialChildren: children);

  static const String name = 'ScaffoldRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i57.ScaffoldPage();
    },
  );
}

/// generated route for
/// [_i58.ScalingStatDistributionDetailPage]
class ScalingStatDistributionDetailRoute
    extends _i77.PageRouteInfo<ScalingStatDistributionDetailRouteArgs> {
  ScalingStatDistributionDetailRoute({
    _i78.Key? key,
    int? scalingStatDistributionKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ScalingStatDistributionDetailRoute.name,
         args: ScalingStatDistributionDetailRouteArgs(
           key: key,
           scalingStatDistributionKey: scalingStatDistributionKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ScalingStatDistributionDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScalingStatDistributionDetailRouteArgs>(
        orElse: () => const ScalingStatDistributionDetailRouteArgs(),
      );
      return _i58.ScalingStatDistributionDetailPage(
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

  final _i78.Key? key;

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
/// [_i59.ScalingStatDistributionListPage]
class ScalingStatDistributionListRoute extends _i77.PageRouteInfo<void> {
  const ScalingStatDistributionListRoute({List<_i77.PageRouteInfo>? children})
    : super(ScalingStatDistributionListRoute.name, initialChildren: children);

  static const String name = 'ScalingStatDistributionListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i59.ScalingStatDistributionListPage();
    },
  );
}

/// generated route for
/// [_i60.ScalingStatValueDetailPage]
class ScalingStatValueDetailRoute
    extends _i77.PageRouteInfo<ScalingStatValueDetailRouteArgs> {
  ScalingStatValueDetailRoute({
    _i78.Key? key,
    int? scalingStatValueKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         ScalingStatValueDetailRoute.name,
         args: ScalingStatValueDetailRouteArgs(
           key: key,
           scalingStatValueKey: scalingStatValueKey,
         ),
         initialChildren: children,
       );

  static const String name = 'ScalingStatValueDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScalingStatValueDetailRouteArgs>(
        orElse: () => const ScalingStatValueDetailRouteArgs(),
      );
      return _i60.ScalingStatValueDetailPage(
        key: args.key,
        scalingStatValueKey: args.scalingStatValueKey,
      );
    },
  );
}

class ScalingStatValueDetailRouteArgs {
  const ScalingStatValueDetailRouteArgs({this.key, this.scalingStatValueKey});

  final _i78.Key? key;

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
/// [_i61.ScalingStatValueListPage]
class ScalingStatValueListRoute extends _i77.PageRouteInfo<void> {
  const ScalingStatValueListRoute({List<_i77.PageRouteInfo>? children})
    : super(ScalingStatValueListRoute.name, initialChildren: children);

  static const String name = 'ScalingStatValueListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i61.ScalingStatValueListPage();
    },
  );
}

/// generated route for
/// [_i62.SettingPage]
class SettingRoute extends _i77.PageRouteInfo<SettingRouteArgs> {
  SettingRoute({
    _i78.Key? key,
    _i86.SettingSection initialSection = _i86.SettingSection.environment,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         SettingRoute.name,
         args: SettingRouteArgs(key: key, initialSection: initialSection),
         initialChildren: children,
       );

  static const String name = 'SettingRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SettingRouteArgs>(
        orElse: () => const SettingRouteArgs(),
      );
      return _i62.SettingPage(
        key: args.key,
        initialSection: args.initialSection,
      );
    },
  );
}

class SettingRouteArgs {
  const SettingRouteArgs({
    this.key,
    this.initialSection = _i86.SettingSection.environment,
  });

  final _i78.Key? key;

  final _i86.SettingSection initialSection;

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
/// [_i63.SkillLineDetailPage]
class SkillLineDetailRoute
    extends _i77.PageRouteInfo<SkillLineDetailRouteArgs> {
  SkillLineDetailRoute({
    _i78.Key? key,
    int? skillLineKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         SkillLineDetailRoute.name,
         args: SkillLineDetailRouteArgs(key: key, skillLineKey: skillLineKey),
         initialChildren: children,
       );

  static const String name = 'SkillLineDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SkillLineDetailRouteArgs>(
        orElse: () => const SkillLineDetailRouteArgs(),
      );
      return _i63.SkillLineDetailPage(
        key: args.key,
        skillLineKey: args.skillLineKey,
      );
    },
  );
}

class SkillLineDetailRouteArgs {
  const SkillLineDetailRouteArgs({this.key, this.skillLineKey});

  final _i78.Key? key;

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
/// [_i64.SkillLineListPage]
class SkillLineListRoute extends _i77.PageRouteInfo<void> {
  const SkillLineListRoute({List<_i77.PageRouteInfo>? children})
    : super(SkillLineListRoute.name, initialChildren: children);

  static const String name = 'SkillLineListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i64.SkillLineListPage();
    },
  );
}

/// generated route for
/// [_i65.SmartScriptDetailPage]
class SmartScriptDetailRoute
    extends _i77.PageRouteInfo<SmartScriptDetailRouteArgs> {
  SmartScriptDetailRoute({
    _i78.Key? key,
    _i87.SmartScriptKey? scriptKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         SmartScriptDetailRoute.name,
         args: SmartScriptDetailRouteArgs(key: key, scriptKey: scriptKey),
         initialChildren: children,
       );

  static const String name = 'SmartScriptDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SmartScriptDetailRouteArgs>(
        orElse: () => const SmartScriptDetailRouteArgs(),
      );
      return _i65.SmartScriptDetailPage(
        key: args.key,
        scriptKey: args.scriptKey,
      );
    },
  );
}

class SmartScriptDetailRouteArgs {
  const SmartScriptDetailRouteArgs({this.key, this.scriptKey});

  final _i78.Key? key;

  final _i87.SmartScriptKey? scriptKey;

  @override
  String toString() {
    return 'SmartScriptDetailRouteArgs{key: $key, scriptKey: $scriptKey}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SmartScriptDetailRouteArgs) return false;
    return key == other.key && scriptKey == other.scriptKey;
  }

  @override
  int get hashCode => key.hashCode ^ scriptKey.hashCode;
}

/// generated route for
/// [_i66.SmartScriptListPage]
class SmartScriptListRoute extends _i77.PageRouteInfo<void> {
  const SmartScriptListRoute({List<_i77.PageRouteInfo>? children})
    : super(SmartScriptListRoute.name, initialChildren: children);

  static const String name = 'SmartScriptListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i66.SmartScriptListPage();
    },
  );
}

/// generated route for
/// [_i67.SpellDetailPage]
class SpellDetailRoute extends _i77.PageRouteInfo<SpellDetailRouteArgs> {
  SpellDetailRoute({
    _i78.Key? key,
    int? spellKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         SpellDetailRoute.name,
         args: SpellDetailRouteArgs(key: key, spellKey: spellKey),
         initialChildren: children,
       );

  static const String name = 'SpellDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpellDetailRouteArgs>(
        orElse: () => const SpellDetailRouteArgs(),
      );
      return _i67.SpellDetailPage(key: args.key, spellKey: args.spellKey);
    },
  );
}

class SpellDetailRouteArgs {
  const SpellDetailRouteArgs({this.key, this.spellKey});

  final _i78.Key? key;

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
/// [_i68.SpellGroupDetailPage]
class SpellGroupDetailRoute
    extends _i77.PageRouteInfo<SpellGroupDetailRouteArgs> {
  SpellGroupDetailRoute({
    _i78.Key? key,
    int? spellGroupKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         SpellGroupDetailRoute.name,
         args: SpellGroupDetailRouteArgs(
           key: key,
           spellGroupKey: spellGroupKey,
         ),
         initialChildren: children,
       );

  static const String name = 'SpellGroupDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpellGroupDetailRouteArgs>(
        orElse: () => const SpellGroupDetailRouteArgs(),
      );
      return _i68.SpellGroupDetailPage(
        key: args.key,
        spellGroupKey: args.spellGroupKey,
      );
    },
  );
}

class SpellGroupDetailRouteArgs {
  const SpellGroupDetailRouteArgs({this.key, this.spellGroupKey});

  final _i78.Key? key;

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
/// [_i69.SpellGroupListPage]
class SpellGroupListRoute extends _i77.PageRouteInfo<void> {
  const SpellGroupListRoute({List<_i77.PageRouteInfo>? children})
    : super(SpellGroupListRoute.name, initialChildren: children);

  static const String name = 'SpellGroupListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i69.SpellGroupListPage();
    },
  );
}

/// generated route for
/// [_i70.SpellItemEnchantmentDetailPage]
class SpellItemEnchantmentDetailRoute
    extends _i77.PageRouteInfo<SpellItemEnchantmentDetailRouteArgs> {
  SpellItemEnchantmentDetailRoute({
    _i78.Key? key,
    int? spellItemEnchantmentKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         SpellItemEnchantmentDetailRoute.name,
         args: SpellItemEnchantmentDetailRouteArgs(
           key: key,
           spellItemEnchantmentKey: spellItemEnchantmentKey,
         ),
         initialChildren: children,
       );

  static const String name = 'SpellItemEnchantmentDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpellItemEnchantmentDetailRouteArgs>(
        orElse: () => const SpellItemEnchantmentDetailRouteArgs(),
      );
      return _i70.SpellItemEnchantmentDetailPage(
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

  final _i78.Key? key;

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
/// [_i71.SpellItemEnchantmentListPage]
class SpellItemEnchantmentListRoute extends _i77.PageRouteInfo<void> {
  const SpellItemEnchantmentListRoute({List<_i77.PageRouteInfo>? children})
    : super(SpellItemEnchantmentListRoute.name, initialChildren: children);

  static const String name = 'SpellItemEnchantmentListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i71.SpellItemEnchantmentListPage();
    },
  );
}

/// generated route for
/// [_i72.SpellListPage]
class SpellListRoute extends _i77.PageRouteInfo<void> {
  const SpellListRoute({List<_i77.PageRouteInfo>? children})
    : super(SpellListRoute.name, initialChildren: children);

  static const String name = 'SpellListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i72.SpellListPage();
    },
  );
}

/// generated route for
/// [_i73.TalentDetailPage]
class TalentDetailRoute extends _i77.PageRouteInfo<TalentDetailRouteArgs> {
  TalentDetailRoute({
    _i78.Key? key,
    int? talentKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         TalentDetailRoute.name,
         args: TalentDetailRouteArgs(key: key, talentKey: talentKey),
         initialChildren: children,
       );

  static const String name = 'TalentDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TalentDetailRouteArgs>(
        orElse: () => const TalentDetailRouteArgs(),
      );
      return _i73.TalentDetailPage(key: args.key, talentKey: args.talentKey);
    },
  );
}

class TalentDetailRouteArgs {
  const TalentDetailRouteArgs({this.key, this.talentKey});

  final _i78.Key? key;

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
/// [_i74.TalentListPage]
class TalentListRoute extends _i77.PageRouteInfo<void> {
  const TalentListRoute({List<_i77.PageRouteInfo>? children})
    : super(TalentListRoute.name, initialChildren: children);

  static const String name = 'TalentListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i74.TalentListPage();
    },
  );
}

/// generated route for
/// [_i75.TrainerDetailPage]
class TrainerDetailRoute extends _i77.PageRouteInfo<TrainerDetailRouteArgs> {
  TrainerDetailRoute({
    _i78.Key? key,
    int? trainerKey,
    List<_i77.PageRouteInfo>? children,
  }) : super(
         TrainerDetailRoute.name,
         args: TrainerDetailRouteArgs(key: key, trainerKey: trainerKey),
         initialChildren: children,
       );

  static const String name = 'TrainerDetailRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TrainerDetailRouteArgs>(
        orElse: () => const TrainerDetailRouteArgs(),
      );
      return _i75.TrainerDetailPage(key: args.key, trainerKey: args.trainerKey);
    },
  );
}

class TrainerDetailRouteArgs {
  const TrainerDetailRouteArgs({this.key, this.trainerKey});

  final _i78.Key? key;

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
/// [_i76.TrainerListPage]
class TrainerListRoute extends _i77.PageRouteInfo<void> {
  const TrainerListRoute({List<_i77.PageRouteInfo>? children})
    : super(TrainerListRoute.name, initialChildren: children);

  static const String name = 'TrainerListRoute';

  static _i77.PageInfo page = _i77.PageInfo(
    name,
    builder: (data) {
      return const _i76.TrainerListPage();
    },
  );
}
