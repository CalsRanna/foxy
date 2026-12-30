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
    0: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue0,
    1: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue1,
    2: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue2,
    3: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue3,
    6: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue6,
    7: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue7,
    8: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue8,
    9: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue9,
    10: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue10,
    11: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue11,
    12: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue12,
    13: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue13,
    14: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue14,
    33: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue33,
    35: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue35,
    36: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue36,
    37: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue37,
    38: FoxyGameGossipMenuOptionMessages.optionsNpcTextLanguagesValue38,
  };

  /// GossipMenuOption type names (OptionType value → name)
  /// Source: AzerothCore Gossip_Option enum
  static const gossipOptionTypes = {
    0: FoxyGameGossipMenuOptionMessages
        .optionsConditionErrorTypeOptionsValue0, // None
    1: FoxyGameGossipMenuOptionMessages.optionsNpcFlagOptionsValue1, // Gossip
    2: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue2, // Questgiver
    3: FoxyGameGossipMenuOptionMessages.optionsNpcFlagOptionsValue128, // Vendor
    4: FoxyGameGossipMenuOptionMessages
        .optionsNpcFlagOptionsValue8192, // Taxivendor
    5: FoxyGameGossipMenuOptionMessages.optionsNpcFlagOptionsValue16, // Trainer
    6: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue6, // Spirithealer
    7: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue7, // Spiritguide
    8: FoxyGameGossipMenuOptionMessages
        .optionsNpcFlagOptionsValue65536, // Innkeeper
    9: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue9, // Banker
    10: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue10, // Petitioner
    11: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue11, // Tabarddesigner
    12: FoxyGameGossipMenuOptionMessages
        .optionsNpcFlagOptionsValue1048576, // Battlefield
    13: FoxyGameGossipMenuOptionMessages
        .optionsNpcFlagOptionsValue2097152, // Auctioneer
    14: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue14, // Stablepet
    15: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue15, // Armorer
    16: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue16, // Unlearntalents
    17: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue17, // Unlearnpettalents
    18: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue18, // LearnDualspec
    19: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue19, // OutdoorPVP
    20: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionTypesValue20, // DualspecInfo
  };

  /// GossipMenuOption icon names (OptionIcon value → name)
  /// Source: AzerothCore GossipOptionIcon enum
  static const gossipOptionIcons = {
    0: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    1: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue1, // Vendor
    2: FoxyGameGossipMenuOptionMessages
        .optionsConditionTypeOptionsValue46, // Taxi
    3: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue3, // Trainer
    4: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue4, // Interact
    5: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue4, // Interact
    6: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue6, // Money Bag
    7: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue7, // Talk
    8: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue8, // Tabard
    9: FoxyGameGossipMenuOptionMessages
        .optionsGossipOptionIconsValue9, // Battle
    10: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue10, // Dot
    11: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    12: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    13: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    16: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    17: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    18: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    19: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
    20: FoxyGameGossipMenuOptionMessages.optionsGossipOptionIconsValue0, // Chat
  };

  static const gossipBooleanOptions = <int, FoxyMessage>{
    0: FoxyGameGossipMenuOptionMessages.optionsConditionBooleanOptionsValue0,
    1: FoxyGameGossipMenuOptionMessages.optionsConditionBooleanOptionsValue1,
  };
}

// Source: AzerothCore GossipDef.h
