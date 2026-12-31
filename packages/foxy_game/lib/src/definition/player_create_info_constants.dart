import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class PlayerCreateInfoConstants {
  /// `playercreateinfo_item.race` options (0 expands to all playable races).
  static const playerCreateItemRaceOptions = {
    0: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerCreateItemRaceOptionsValue0,
    ...playerRaceOptions,
  };

  /// `playercreateinfo_item.class` options (0 expands to all playable classes).
  static const playerCreateItemClassOptions = {
    0: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerCreateItemClassOptionsValue0,
    ...playerClassOptions,
  };

  /// `playercreateinfo.race` uses ChrRaces.dbc IDs accepted by ObjectMgr.
  static const playerRaceOptions = {
    1: FoxyGameGlossaryMessages.racesHuman,
    2: FoxyGameGlossaryMessages.racesOrc,
    3: FoxyGameGlossaryMessages.racesDwarf,
    4: FoxyGameGlossaryMessages.racesNightElf,
    5: FoxyGameGlossaryMessages.racesUndead,
    6: FoxyGameGlossaryMessages.racesTauren,
    7: FoxyGameGlossaryMessages.racesGnome,
    8: FoxyGameGlossaryMessages.racesTroll,
    10: FoxyGameGlossaryMessages.racesBloodElf,
    11: FoxyGameGlossaryMessages.racesDraenei,
  };

  /// Race masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateRaceMaskFlags = [
    FlagItem(1, FoxyGameGlossaryMessages.racesHuman),
    FlagItem(2, FoxyGameGlossaryMessages.racesOrc),
    FlagItem(4, FoxyGameGlossaryMessages.racesDwarf),
    FlagItem(8, FoxyGameGlossaryMessages.racesNightElf),
    FlagItem(16, FoxyGameGlossaryMessages.racesUndead),
    FlagItem(32, FoxyGameGlossaryMessages.racesTauren),
    FlagItem(64, FoxyGameGlossaryMessages.racesGnome),
    FlagItem(128, FoxyGameGlossaryMessages.racesTroll),
    FlagItem(512, FoxyGameGlossaryMessages.racesBloodElf),
    FlagItem(1024, FoxyGameGlossaryMessages.racesDraenei),
  ];
  static const playerCreatePlayableRaceMask = 1791;
  static const playerCreatePlayableClassMask = 1535;

  /// Class masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateClassMaskFlags = [
    FlagItem(1, FoxyGameGlossaryMessages.classesWarrior),
    FlagItem(2, FoxyGameGlossaryMessages.classesPaladin),
    FlagItem(4, FoxyGameGlossaryMessages.classesHunter),
    FlagItem(8, FoxyGameGlossaryMessages.classesRogue),
    FlagItem(16, FoxyGameGlossaryMessages.classesPriest),
    FlagItem(32, FoxyGameGlossaryMessages.classesDeathKnight),
    FlagItem(64, FoxyGameGlossaryMessages.classesShaman),
    FlagItem(128, FoxyGameGlossaryMessages.classesMage),
    FlagItem(256, FoxyGameGlossaryMessages.classesWarlock),
    FlagItem(1024, FoxyGameGlossaryMessages.classesDruid),
  ];

  /// `playercreateinfo.class` uses ChrClasses.dbc IDs accepted by ObjectMgr.
  static const playerClassOptions = {
    1: FoxyGameGlossaryMessages.classesWarrior,
    2: FoxyGameGlossaryMessages.classesPaladin,
    3: FoxyGameGlossaryMessages.classesHunter,
    4: FoxyGameGlossaryMessages.classesRogue,
    5: FoxyGameGlossaryMessages.classesPriest,
    6: FoxyGameGlossaryMessages.classesDeathKnight,
    7: FoxyGameGlossaryMessages.classesShaman,
    8: FoxyGameGlossaryMessages.classesMage,
    9: FoxyGameGlossaryMessages.classesWarlock,
    11: FoxyGameGlossaryMessages.classesDruid,
  };

  /// Player.h::ActionButtonType. This is not the pet ActiveStates enum.
  static const playerActionButtonTypeOptions = {
    0x00: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue0,
    0x01: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue1,
    0x20: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue32,
    0x40: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue64,
    0x41: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue65,
    0x80: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue128,
  };

  static int classBit(int playerClass) => 1 << (playerClass - 1);

  static int raceBit(int race) => 1 << (race - 1);
}
