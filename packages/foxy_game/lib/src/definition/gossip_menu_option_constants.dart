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
    0: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
    1: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
    2: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
    3: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
    6: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
    7: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
    8: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
    9: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
    10: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
    11: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
    12: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
    13: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
    14: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
    33: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
    35: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
    36: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
    37: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
    38: FoxyConstMessages.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
  };

  /// GossipMenuOption type names (OptionType value → name)
  /// Source: AzerothCore Gossip_Option enum
  static const gossipOptionTypes = {
    0: FoxyConstMessages
        .gameGossipMenuOptionOptionsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue1, // Gossip
    2: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue2, // Questgiver
    3: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue128, // Vendor
    4: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue8192, // Taxivendor
    5: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue16, // Trainer
    6: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue6, // Spirithealer
    7: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue7, // Spiritguide
    8: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue65536, // Innkeeper
    9: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue9, // Banker
    10: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue10, // Petitioner
    11: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue11, // Tabarddesigner
    12: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue1048576, // Battlefield
    13: FoxyConstMessages
        .gameGossipMenuOptionOptionsNpcFlagOptionsValue2097152, // Auctioneer
    14: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue14, // Stablepet
    15: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue15, // Armorer
    16: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue16, // Unlearntalents
    17: FoxyConstMessages.gameGossipMenuOptionOptionsGossipOptionTypesValue17, // Unlearnpettalents
    18: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue18, // LearnDualspec
    19: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue19, // OutdoorPVP
    20: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionTypesValue20, // DualspecInfo
  };

  /// GossipMenuOption icon names (OptionIcon value → name)
  /// Source: AzerothCore GossipOptionIcon enum
  static const gossipOptionIcons = {
    0: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    1: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue1, // Vendor
    2: FoxyConstMessages
        .gameGossipMenuOptionOptionsConditionTypeOptionsValue46, // Taxi
    3: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue3, // Trainer
    4: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue4, // Interact
    5: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue4, // Interact
    6: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue6, // Money Bag
    7: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue7, // Talk
    8: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue8, // Tabard
    9: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue9, // Battle
    10: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue10, // Dot
    11: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    12: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    13: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    16: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    17: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    18: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    19: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
    20: FoxyConstMessages
        .gameGossipMenuOptionOptionsGossipOptionIconsValue0, // Chat
  };

  static const gossipBooleanOptions = <int, FoxyMessage>{
    0: FoxyConstMessages
        .gameGossipMenuOptionOptionsConditionBooleanOptionsValue0,
    1: FoxyConstMessages
        .gameGossipMenuOptionOptionsConditionBooleanOptionsValue1,
  };
}

// Source: AzerothCore GossipDef.h
