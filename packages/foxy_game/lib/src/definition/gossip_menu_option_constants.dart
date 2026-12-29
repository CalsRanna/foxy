import 'package:foxy_i18n/message.dart';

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
  static const npcTextLanguages = <int, FoxyMessage>{
    0: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
    1: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
    2: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
    3: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
    6: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
    7: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
    8: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
    9: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
    10: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
    11: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
    12: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
    13: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
    14: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
    33: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
    35: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
    36: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
    37: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
    38: FoxyMsg.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
  };

  /// GossipMenuOption type names (OptionType value → name)
  /// Source: AzerothCore Gossip_Option enum
  static const gossipOptionTypes = {
    0: FoxyMsg
        .gameGossipMenuOptionOptionsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameGossipMenuOptionOptionsNpcFlagOptionsValue1, // Gossip
    2: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionTypesValue2, // Questgiver
    3: FoxyMsg.gameGossipMenuOptionOptionsNpcFlagOptionsValue128, // Vendor
    4: FoxyMsg.gameGossipMenuOptionOptionsNpcFlagOptionsValue8192, // Taxivendor
    5: FoxyMsg.gameGossipMenuOptionOptionsNpcFlagOptionsValue16, // Trainer
    6: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue6, // Spirithealer
    7: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue7, // Spiritguide
    8: FoxyMsg.gameGossipMenuOptionOptionsNpcFlagOptionsValue65536, // Innkeeper
    9: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionTypesValue9, // Banker
    10: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue10, // Petitioner
    11: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue11, // Tabarddesigner
    12: FoxyMsg
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue1048576, // Battlefield
    13: FoxyMsg
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue2097152, // Auctioneer
    14: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue14, // Stablepet
    15: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionTypesValue15, // Armorer
    16: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue16, // Unlearntalents
    17: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionTypesValue17, // Unlearnpettalents
    18: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue18, // LearnDualspec
    19: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue19, // OutdoorPVP
    20: FoxyMsg
        .gameGossipMenuOptionOptionsGossipOptionTypesValue20, // DualspecInfo
  };

  /// GossipMenuOption icon names (OptionIcon value → name)
  /// Source: AzerothCore GossipOptionIcon enum
  static const gossipOptionIcons = {
    0: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    1: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue1, // Vendor
    2: FoxyMsg.gameGossipMenuOptionOptionsConditionTypeOptionsValue46, // Taxi
    3: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue3, // Trainer
    4: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue4, // Interact
    5: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue4, // Interact
    6: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue6, // Money Bag
    7: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue7, // Talk
    8: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue8, // Tabard
    9: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue9, // Battle
    10: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue10, // Dot
    11: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    12: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    13: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    16: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    17: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    18: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    19: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    20: FoxyMsg.gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
  };

  static const gossipBooleanOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGossipMenuOptionOptionsConditionBooleanOptionsValue0,
    1: FoxyMsg.gameGossipMenuOptionOptionsConditionBooleanOptionsValue1,
  };
}

// Source: AzerothCore GossipDef.h
