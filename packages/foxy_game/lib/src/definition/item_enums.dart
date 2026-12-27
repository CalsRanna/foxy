// Item Template enum constant definitions

abstract final class ItemEnums {
  /// StatType options
  static const itemStatTypeOptions = {
    0: '法力值', // Mana
    1: '生命值', // Health
    2: '保留（未定义）',
    3: '敏捷', // Agility
    4: '力量', // Strength
    5: '智力', // Intellect
    6: '精神', // Spirit
    7: '耐力', // Stamina
    8: '保留（未定义）',
    9: '保留（未定义）',
    10: '保留（未定义）',
    11: '保留（未定义）',
    12: '防御技能等级', // Defense Skill Rating
    13: '躲闪等级', // Dodge Rating
    14: '招架等级', // Parry Rating
    15: '格挡等级', // Block Rating
    16: '近战命中等级', // Melee Hit Rating
    17: '远程命中等级', // Ranged Hit Rating
    18: '法术命中等级', // Spell Hit Rating
    19: '近战暴击等级', // Melee Crit Rating
    20: '远程暴击等级', // Ranged Crit Rating
    21: '法术暴击等级', // Spell Crit Rating
    22: '近战被命中等级', // Melee Hit Taken Rating
    23: '远程被命中等级', // Ranged Hit Taken Rating
    24: '法术被命中等级', // Spell Hit Taken Rating
    25: '近战被暴击等级', // Melee Crit Taken Rating
    26: '远程被暴击等级', // Ranged Crit Taken Rating
    27: '法术被暴击等级', // Spell Crit Taken Rating
    28: '近战急速等级', // Melee Haste Rating
    29: '远程急速等级', // Ranged Haste Rating
    30: '法术急速等级', // Spell Haste Rating
    31: '命中等级', // Hit Rating
    32: '暴击等级', // Crit Rating
    33: '被命中等级', // Hit Taken Rating
    34: '被暴击等级', // Crit Taken Rating
    35: '韧性等级', // Resilience Rating
    36: '急速等级', // Haste Rating
    37: '精准等级', // Expertise
    38: '攻击强度', // Attack Power
    39: '远程攻击强度', // Ranged Attack Power
    40: '野性攻击强度（3.3.5a 未使用）', // Feral Attack Power, not in 3.3.5a
    41: '法术治疗加成（已弃用）', // Spell Healing Done, deprecated
    42: '法术伤害加成（已弃用）', // Spell Damage Done, deprecated
    43: '法力回复', // Mana Regeneration
    44: '护甲穿透等级', // Armor Penetration
    45: '法术强度', // Spell Power
    46: '生命回复', // Health Regeneration
    47: '法术穿透', // Spell Penetration
    48: '格挡值', // Block Value
  };

  /// ObjectMgr::LoadItemTemplates selects the special learning format by slot one.
  static const learningSpellIds = {483, 55884};

  static const _ordinarySpellTriggers = {
    0: '使用', // Use
    1: '装备', // Equip
    2: '命中时有几率触发', // Chance on Hit
    4: '灵魂石', // Soul Stone
    5: '使用无延迟', // Use No Delay
  };

  static const _learnSpellTrigger = {6: '学习法术'};
  static const itemSpellTriggerOptions = {
    ..._ordinarySpellTriggers,
    ..._learnSpellTrigger,
  };

  /// Sheath options (SharedDefines.h `MAX_SHEATHETYPE = 8`, 0..7)
  static const itemSheathOptions = {
    0: '无', // None
    1: '双手武器，背在后面尖向下', // Two-Hand
    2: '法杖，背在后面尖向上', // Staff
    3: '单手武器', // One-Hand
    4: '盾牌', // Shield
    5: '附魔棒', // Enchanting Rod
    6: '单手武器（保留）', // Deprecated one-hand sheath
    7: '拳套/火把/副手物品', // Fist weapon / held in off-hand / tools
  };

  /// AzerothCore reputation rank, where `MAX_REPUTATION_RANK` is 8.
  static const itemReputationRankOptions = {
    0: '仇恨',
    1: '敌对',
    2: '冷淡',
    3: '中立',
    4: '友善',
    5: '尊敬',
    6: '崇敬',
    7: '崇拜',
  };

  /// Quality options
  static const itemQualityOptions = {
    0: '粗糙', // Poor
    1: '普通', // Common
    2: '优秀', // Uncommon
    3: '精良', // Rare
    4: '史诗', // Epic
    5: '传说', // Legendary
    6: '神器', // Artifact
    7: '传家宝', // Heirloom
  };

  /// Item class options (`item_template.class`)
  static const itemClassOptions = <int, String>{
    0: '消耗品',
    1: '容器',
    2: '武器',
    3: '宝石',
    4: '护甲',
    5: '施法材料',
    6: '弹药',
    7: '贸易品',
    8: '通用-弃用',
    9: '配方',
    10: '货币',
    11: '箭袋',
    12: '任务',
    13: '钥匙',
    14: '永久的-弃用',
    15: '杂项',
    16: '雕文',
  };

  /// Inventory-slot options (`item_template.InventoryType`)
  static const itemInventoryTypeOptions = <int, String>{
    0: '其他',
    1: '头部',
    2: '颈部',
    3: '肩部',
    4: '衬衣',
    5: '胸部',
    6: '腰部',
    7: '腿部',
    8: '脚',
    9: '手腕',
    10: '手',
    11: '手指',
    12: '饰品',
    13: '单手',
    14: '副手-盾',
    15: '远程',
    16: '背部',
    17: '双手',
    18: '背包',
    19: '战袍',
    20: '长袍',
    21: '主手',
    22: '副手',
    23: '副手物品',
    24: '弹药',
    25: '投掷',
    26: '远程-右手',
    27: '箭袋',
    28: '圣物',
  };

  /// Material options
  static const itemMaterialOptions = {
    -1: '消耗品', // Consumable
    0: '未定义', // None
    1: '金属', // Metal
    2: '木制品', // Wood
    3: '液体', // Liquid
    4: '珠宝', // Jewelry
    5: '锁甲', // Mail
    6: '板甲', // Plate
    7: '布甲', // Cloth
    8: '皮甲', // Leather
  };

  static const itemAmmoTypeOptions = {0: '无', 2: '箭', 3: '子弹'};

  /// PageTextMaterial.dbc IDs (`0` = none).
  static const itemPageMaterialOptions = {
    0: '无',
    1: '羊皮纸',
    2: '石板',
    3: '大理石',
    4: '银质',
    5: '青铜',
    6: '情人节',
    7: '伊利丹',
  };

  /// FoodType options
  static const itemFoodTypeOptions = {
    0: '无', // None
    1: '肉', // Meat
    2: '鱼', // Fish
    3: '芝士', // Cheese
    4: '面包', // Bread
    5: '菌类', // Fungus
    6: '水果', // Fruit
    7: '生肉', // Raw Meat
    8: '生鱼', // Raw Fish
  };

  /// Bonding type options
  static const itemBondingOptions = {
    0: '不绑定', // No Bind
    1: '拾取时绑定', // Bind on Pickup
    2: '装备后绑定', // Bind on Equip
    3: '使用后绑定', // Bind on Use
    4: '任务物品', // Quest Item
    5: '任务物品1', // Quest Item 1
  };

  static Map<int, String> spellTriggers({
    required bool learning,
    required bool secondSlot,
  }) {
    if (!learning) return _ordinarySpellTriggers;
    return secondSlot ? _learnSpellTrigger : {0: _ordinarySpellTriggers[0]!};
  }
}

// Source: AzerothCore SharedDefines.h, ItemDefines.h
