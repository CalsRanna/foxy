// Creature Template enum constant definitions

abstract final class CreatureEnums {
  /// creature_template_addon.visibilityDistanceType
  static const visibilityDistanceTypeOptions = {
    0: '正常',
    1: '极小',
    2: '较小',
    3: '较大',
    4: '巨大',
    5: '无限',
  };

  /// unit_class options (AzerothCore CLASSMASK_ALL_CREATURES)
  static const unitClassOptions = {
    1: '战士', // Warrior
    2: '圣骑士', // Paladin
    4: '潜行者', // Rogue
    8: '法师', // Mage
  };

  /// trainer_type options
  static const trainerTypeOptions = {
    0: '职业训练师', // Class Trainer
    1: '坐骑训练师', // Mount Trainer
    2: '商业技能训练师', // Tradeskill Trainer
    3: '宠物训练师', // Pet Trainer
  };

  /// trainer_race options
  static const trainerRaceOptions = {
    0: '无', // None
    1: '人类', // Human
    2: '兽人', // Orc
    3: '矮人', // Dwarf
    4: '暗夜精灵', // Night Elf
    5: '亡灵', // Undead
    6: '牛头人', // Tauren
    7: '侏儒', // Gnome
    8: '巨魔', // Troll
    10: '血精灵', // Blood Elf
    11: '德莱尼', // Draenei
  };

  /// trainer_class options
  static const trainerClassOptions = {
    0: '无', // None
    1: '战士', // Warrior
    2: '圣骑士', // Paladin
    3: '猎人', // Hunter
    4: '潜行者', // Rogue
    5: '牧师', // Priest
    6: '死亡骑士', // Death Knight
    7: '萨满祭司', // Shaman
    8: '法师', // Mage
    9: '术士', // Warlock
    11: '德鲁伊', // Druid
  };

  /// Resistance school options for `creature_template_resistance.School`
  /// (ObjectMgr.cpp rejects `SPELL_SCHOOL_NORMAL = 0`; valid range is 1..6).
  static const resistanceSchoolOptions = {
    1: '神圣', // Holy
    2: '火焰', // Fire
    3: '自然', // Nature
    4: '冰霜', // Frost
    5: '暗影', // Shadow
    6: '奥术', // Arcane
  };

  /// rank options
  static const rankOptions = {
    0: '普通', // Normal
    1: '精英', // Elite
    2: '稀有精英', // Rare Elite
    3: '世界BOSS', // World Boss
    4: '稀有', // Rare
    5: '未知', // Unknown (present on two historical creatures)
  };

  /// movementType options
  static const movementTypeOptions = {
    0: '静止', // Idle
    1: '随机', // Random
    2: '路径点', // Waypoint
  };

  /// MaxStanding options
  static const maxStandingOptions = {
    0: '仇恨', // Hated
    1: '敌对', // Hostile
    2: '冷淡', // Unfriendly
    3: '中立', // Neutral
    4: '友善', // Friendly
    5: '尊敬', // Honored
    6: '崇敬', // Revered
    7: '崇拜', // Exalted
  };

  /// exp attribute-expansion options (expansions)
  static const expansionOptions = {
    0: '经典旧世', // Classic
    1: '燃烧的远征', // TBC
    2: '巫妖王之怒', // WotLK
  };

  /// dmgschool options
  static const damageSchoolOptions = {
    0: '物理', // Physical
    1: '神圣', // Holy
    2: '火焰', // Fire
    3: '自然', // Nature
    4: '冰霜', // Frost
    5: '暗影', // Shadow
    6: '奥术', // Arcane
  };

  /// type options
  static const creatureTypeOptions = {
    0: '无', // None
    1: '野兽', // Beast
    2: '龙类', // Dragonkin
    3: '恶魔', // Demon
    4: '元素', // Elemental
    5: '巨人', // Giant
    6: '亡灵', // Undead
    7: '人型生物', // Humanoid
    8: '小动物', // Critter
    9: '机械', // Mechanical
    10: '未指定', // Not Specified
    11: '图腾', // Totem
    12: '非战斗宠物', // Non-combat Pet
    13: '气体云', // Gas Cloud
  };

  /// family options (e.g. for hunter pets)
  static const creatureFamilyOptions = {
    0: '无', // None
    1: '狼', // Wolf
    2: '猫', // Cat
    3: '蜘蛛', // Spider
    4: '熊', // Bear
    5: '野猪', // Boar
    6: '鳄鱼', // Crocolisk
    7: '食腐鸟', // Carrion Bird
    8: '螃蟹', // Crab
    9: '猩猩', // Gorilla
    10: '未指定', // Hidden miscellaneous family; not present in DBC
    11: '迅猛龙', // Raptor
    12: '陆行鸟', // Tallstrider
    15: '地狱猎犬', // Felhunter
    16: '虚空行者', // Voidwalker
    17: '魅魔', // Succubus
    19: '末日守卫', // Doomguard
    20: '蝎子', // Scorpid
    21: '乌龟', // Turtle
    23: '小鬼', // Imp
    24: '蝙蝠', // Bat
    25: '鬣狗', // Hyena
    26: '猛禽', // Bird of Prey
    27: '风蛇', // Wind Serpent
    28: '遥控', // Remote Control
    29: '恶魔卫士', // Felguard
    30: '龙鹰', // Dragonhawk
    31: '劫掠者', // Ravager
    32: '曲光掠夺者', // Warp Stalker
    33: '孢子蝠', // Sporebat
    34: '虚空鳐', // Nether Ray
    35: '蛇', // Serpent
    37: '蛾', // Moth
    38: '奇美拉', // Chimaera
    39: '魔暴龙', // Devilsaur
    40: '食尸鬼', // Ghoul
    41: '异种蝎', // Silithid
    42: '蠕虫', // Worm
    43: '犀牛', // Rhino
    44: '黄蜂', // Wasp
    45: '熔火犬', // Core Hound
    46: '灵魂兽', // Spirit Beast
  };

  /// RacialLeader / RegenHealth boolean options
  static const booleanOptions = {0: '否', 1: '是'};

  /// creature_template_movement.Ground options (CreatureGroundMovementType)
  static const creatureGroundMovementOptions = {0: '无', 1: '奔跑', 2: '悬停'};

  /// creature_template_movement.Flight options (CreatureFlightMovementType)
  static const creatureFlightMovementOptions = {0: '无', 1: '禁用重力', 2: '可飞行'};

  /// creature_template_movement.Chase options (CreatureChaseMovementType)
  static const creatureChaseMovementOptions = {0: '奔跑', 1: '可步行', 2: '始终步行'};

  /// creature_template_movement.Random options (CreatureRandomMovementType)
  static const creatureRandomMovementOptions = {0: '步行', 1: '可奔跑', 2: '始终奔跑'};
}

// Source: AzerothCore SharedDefines.h, UnitDefines.h

// No, Yes
