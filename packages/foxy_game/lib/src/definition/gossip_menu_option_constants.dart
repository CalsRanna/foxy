import 'package:foxy_game/game_defaults.dart';

/// Interpretation of ActionMenuID in PlayerGossip.cpp::OnGossipSelect.
enum GossipActionTarget {
  menu,
  vendorList,
  parameter;

  static GossipActionTarget forOptionType(int type) => switch (type) {
    1 || 18 || 20 => menu,
    3 || 15 => vendorList,
    _ => parameter,
  };
}

abstract final class GossipMenuOptionConstants {
  /// Server languages storable in npc_text.lang0..lang7.
  /// Source: AzerothCore SharedDefines.h `Language`; LANG_ADDON exceeds the
  /// tinyint range.
  static const npcTextLanguages = <int, String>{
    0: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue0,
    1: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue1,
    2: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue2,
    3: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue3,
    6: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue6,
    7: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue7,
    8: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue8,
    9: GameDefaults.definitionsGossipMenuOptionConstantsNpcTextLanguagesValue9,
    10: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue10,
    11: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue11,
    12: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue12,
    13: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue13,
    14: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue14,
    33: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue33,
    35: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue35,
    36: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue36,
    37: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue37,
    38: GameDefaults
        .definitionsGossipMenuOptionConstantsNpcTextLanguagesValue38,
  };

  /// GossipMenuOption type names (OptionType value → name)
  /// Source: AzerothCore Gossip_Option enum
  static const gossipOptionTypes = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue1, // Gossip
    2: GameDefaults.definitionsGossipMenuOptionConstantsGossipOptionTypesValue2, // Questgiver
    3: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128, // Vendor
    4: GameDefaults
        .definitionsCreatureFlagsNpcFlagOptionsValue8192, // Taxivendor
    5: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16, // Trainer
    6: GameDefaults.definitionsGossipMenuOptionConstantsGossipOptionTypesValue6, // Spirithealer
    7: GameDefaults.definitionsGossipMenuOptionConstantsGossipOptionTypesValue7, // Spiritguide
    8: GameDefaults
        .definitionsCreatureFlagsNpcFlagOptionsValue65536, // Innkeeper
    9: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue9, // Banker
    10: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue10, // Petitioner
    11: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue11, // Tabarddesigner
    12: GameDefaults
        .definitionsCreatureFlagsNpcFlagOptionsValue1048576, // Battlefield
    13: GameDefaults
        .definitionsCreatureFlagsNpcFlagOptionsValue2097152, // Auctioneer
    14: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue14, // Stablepet
    15: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue15, // Armorer
    16: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue16, // Unlearntalents
    17: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue17, // Unlearnpettalents
    18: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue18, // LearnDualspec
    19: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue19, // OutdoorPVP
    20: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionTypesValue20, // DualspecInfo
  };

  /// GossipMenuOption icon names (OptionIcon value → name)
  /// Source: AzerothCore GossipOptionIcon enum
  static const gossipOptionIcons = {
    0: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    1: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue1, // Vendor
    2: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue46, // Taxi
    3: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue3, // Trainer
    4: GameDefaults.definitionsGossipMenuOptionConstantsGossipOptionIconsValue4, // Interact
    5: GameDefaults.definitionsGossipMenuOptionConstantsGossipOptionIconsValue4, // Interact
    6: GameDefaults.definitionsGossipMenuOptionConstantsGossipOptionIconsValue6, // Money Bag
    7: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue7, // Talk
    8: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue8, // Tabard
    9: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue9, // Battle
    10: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue10, // Dot
    11: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    12: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    13: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    16: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    17: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    18: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    19: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
    20: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue0, // Chat
  };

  static const gossipBooleanOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue1,
  };
}

// Source: AzerothCore GossipDef.h
