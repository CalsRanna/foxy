import 'package:foxy/feature/game_data/item/semantics/item_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'item_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeName')
@FoxyBriefField.integer('classId')
@FoxyBriefField.text('inventoryIcon')
@FoxyFullEntity()
class ItemTemplateEntity with _ItemTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFullField('description')
  final String description;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('品质', values: ItemEnums.itemQualityOptions)
  @FoxyFullField('Quality')
  final int quality;

  @FoxyFieldMeaning.enumValues('物品类别', values: ItemEnums.itemClassOptions)
  @FoxyFullField('class')
  final int className;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '物品子类别',
    dependsOn: ['className'],
    branches: ItemFieldSemantics.subclass,
  )
  @FoxyFullField('subclass')
  final int subclass;

  @FoxyFieldMeaning.number(
    '声音覆盖',
    specialValues: {-1: '沿用子类默认音效'},
    description: '覆盖该物品交互时的默认音效子类；-1 表示沿用物品子类默认音效。',
  )
  @FoxyFullField('SoundOverrideSubclass')
  final int soundOverrideSubclass;

  @FoxyFieldMeaning.enumValues('材质', values: ItemEnums.itemMaterialOptions)
  @FoxyFullField('Material')
  final int material;

  @FoxyFieldMeaning.reference(
    '物品外观',
    table: 'foxy.dbc_item_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayid')
  final int displayId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '装备部位',
    values: ItemEnums.itemInventoryTypeOptions,
  )
  @FoxyFullField('InventoryType')
  final int inventoryType;

  @FoxyFieldMeaning.enumValues('武器收纳方式', values: ItemEnums.itemSheathOptions)
  @FoxyFullField('sheath')
  final int sheath;

  @FoxyFieldMeaning.enumValues('绑定类型', values: ItemEnums.itemBondingOptions)
  @FoxyFullField('bonding')
  final int bonding;

  @FoxyFieldMeaning.reference('套装', table: 'foxy.dbc_item_set', column: 'ID')
  @FoxyFullField('itemset')
  final int itemset;

  @FoxyFieldMeaning.reference(
    '随机属性',
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomProperty')
  final int randomProperty;

  @FoxyFieldMeaning.reference(
    '随机后缀',
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomSuffix')
  final int randomSuffix;

  @FoxyFullField('MaxDurability')
  final int maxDurability;

  @FoxyFieldMeaning.number(
    '购买价格',
    description: '从商人购买的单件价格，单位为铜币（1 金 = 10000 铜）。',
  )
  @FoxyFullField('BuyPrice')
  final int buyPrice;

  @FoxyFieldMeaning.number(
    '出售价格',
    specialValues: {0: '不可出售给商人'},
    description: '出售给商人的回收价格，单位为铜币；填 0 表示无法出售。',
  )
  @FoxyFullField('SellPrice')
  final int sellPrice;

  @FoxyFieldMeaning.number(
    '每次购买数量',
    description: '从商人处每次购买获得的堆叠数量，不是背包最大堆叠上限（堆叠上限看 stackable）。',
  )
  @FoxyFullField('BuyCount')
  final int buyCount;

  @FoxyFieldMeaning.number(
    '持有上限',
    specialValues: {0: '不限持有数量'},
    description: '角色身上和银行合计最多可持有的数量；填 0 表示不限制，填 1 即唯一物品。',
  )
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyFieldMeaning.number('每格堆叠上限', description: '背包中单个格子最多可堆叠的数量；装备类物品通常为 1。')
  @FoxyFullField('stackable')
  final int stackable;

  @FoxyFieldMeaning.reference(
    '图腾类别',
    table: 'foxy.dbc_totem_category',
    column: 'ID',
  )
  @FoxyFullField('TotemCategory')
  final int totemCategory;

  @FoxyFieldMeaning.enumValues('食物类型', values: ItemEnums.itemFoodTypeOptions)
  @FoxyFullField('FoodType')
  final int foodType;

  @FoxyFieldMeaning.flags('背包类别', flags: ItemFlags.itemBagFamilyOptions)
  @FoxyFullField('BagFamily')
  final int bagFamily;

  @FoxyFullField('ContainerSlots')
  final int containerSlots;

  @FoxyFieldMeaning.reference(
    '物品限制类别',
    table: 'foxy.dbc_item_limit_category',
    column: 'ID',
  )
  @FoxyFullField('ItemLimitCategory')
  final int itemLimitCategory;

  @FoxyFieldMeaning.reference('触发任务', table: 'quest_template', column: 'ID')
  @FoxyFullField('startquest')
  final int startquest;

  @FoxyFieldMeaning.number(
    '存在时长',
    specialValues: {0: '永久存在'},
    description: '物品存在时长，单位为秒；填 0 表示永久存在。默认仅在线计时，在自定义标志中启用实时计时才会离线倒计时。',
  )
  @FoxyFullField('duration')
  final int duration;

  @FoxyFieldMeaning.reference(
    '分解掉落模板',
    table: 'disenchant_loot_template',
    column: 'Entry',
    description:
        '分解掉落模板编号；必须同时设置有效的分解所需附魔技能（RequiredDisenchantSkill ≥ 0）才能在游戏内分解。',
  )
  @FoxyFullField('DisenchantID')
  final int disenchantId;

  @FoxyFullField('minMoneyLoot')
  final int minMoneyLoot;

  @FoxyFullField('maxMoneyLoot')
  final int maxMoneyLoot;

  @FoxyFieldMeaning.flags('物品标志', flags: ItemFlags.itemFlagOptions)
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFieldMeaning.flags('额外标志', flags: ItemFlags.itemFlagsExtraOptions)
  @FoxyFullField('FlagsExtra')
  final int flagsExtra;

  @FoxyFieldMeaning.flags('自定义标志', flags: ItemFlags.itemFlagsCustomOptions)
  @FoxyFullField('flagsCustom')
  final int flagsCustom;

  @FoxyFieldMeaning.number(
    '攻击间隔',
    description: '武器两次普通攻击的间隔，单位为毫秒（例如 2000 表示 2.0 秒）。',
  )
  @FoxyFullField('delay')
  final int delay;

  @FoxyFieldMeaning.number(
    '远程射程修正',
    description: '远程武器额外射程修正值（单位码）；多数弓、枪、弩填 100，投掷武器填 0。',
  )
  @FoxyFullField('RangedModRange')
  final double rangedModRange;

  @FoxyFieldMeaning.number(
    '额外护甲',
    description: '装备提供的额外护甲值（绿字护甲），不参与基础护甲倍率计算；普通装备填 0。',
  )
  @FoxyFullField('ArmorDamageModifier')
  final double armorDamageModifier;

  @FoxyFieldMeaning.enumValues(
    '伤害类型1',
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type1')
  final int dmgType1;

  @FoxyFullField('dmg_min1')
  final double dmgMin1;

  @FoxyFullField('dmg_max1')
  final double dmgMax1;

  @FoxyFieldMeaning.enumValues(
    '伤害类型2',
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type2')
  final int dmgType2;

  @FoxyFullField('dmg_min2')
  final double dmgMin2;

  @FoxyFullField('dmg_max2')
  final double dmgMax2;

  @FoxyFieldMeaning.enumValues('弹药类型', values: ItemEnums.itemAmmoTypeOptions)
  @FoxyFullField('ammo_type')
  final int ammoType;

  @FoxyFullField('armor')
  final int armor;

  @FoxyFullField('block')
  final int block;

  @FoxyFieldMeaning.reference(
    '装备属性分配',
    table: 'foxy.dbc_scaling_stat_distribution',
    column: 'ID',
  )
  @FoxyFullField('ScalingStatDistribution')
  final int scalingStatDistribution;

  @FoxyFieldMeaning.flags('缩放标志', flags: ItemFlags.itemScalingStatValueOptions)
  @FoxyFullField('ScalingStatValue')
  final int scalingStatValue;

  @FoxyFieldMeaning.enumValues('属性类型', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type1')
  final int statType1;

  @FoxyFullField('stat_value1')
  final int statValue1;

  @FoxyFieldMeaning.enumValues('属性类型 2', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type2')
  final int statType2;

  @FoxyFullField('stat_value2')
  final int statValue2;

  @FoxyFieldMeaning.enumValues('属性类型 3', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type3')
  final int statType3;

  @FoxyFullField('stat_value3')
  final int statValue3;

  @FoxyFieldMeaning.enumValues('属性类型 4', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type4')
  final int statType4;

  @FoxyFullField('stat_value4')
  final int statValue4;

  @FoxyFieldMeaning.enumValues('属性类型 5', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type5')
  final int statType5;

  @FoxyFullField('stat_value5')
  final int statValue5;

  @FoxyFieldMeaning.enumValues('属性类型 6', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type6')
  final int statType6;

  @FoxyFullField('stat_value6')
  final int statValue6;

  @FoxyFieldMeaning.enumValues('属性类型 7', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type7')
  final int statType7;

  @FoxyFullField('stat_value7')
  final int statValue7;

  @FoxyFieldMeaning.enumValues('属性类型 8', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type8')
  final int statType8;

  @FoxyFullField('stat_value8')
  final int statValue8;

  @FoxyFieldMeaning.enumValues('属性类型 9', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type9')
  final int statType9;

  @FoxyFullField('stat_value9')
  final int statValue9;

  @FoxyFieldMeaning.enumValues('属性类型 10', values: ItemEnums.itemStatTypeOptions)
  @FoxyFullField('stat_type10')
  final int statType10;

  @FoxyFullField('stat_value10')
  final int statValue10;

  @FoxyFullField('holy_res')
  final int holyRes;

  @FoxyFullField('fire_res')
  final int fireRes;

  @FoxyFullField('nature_res')
  final int natureRes;

  @FoxyFullField('shadow_res')
  final int shadowRes;

  @FoxyFullField('frost_res')
  final int frostRes;

  @FoxyFullField('arcane_res')
  final int arcaneRes;

  @FoxyFieldMeaning.conditional(
    '附带法术 1',
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_1')
  final int spellId1;

  @FoxyFieldMeaning.conditional(
    '触发类型 1',
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_1')
  final int spellTrigger1;

  @FoxyFieldMeaning.number(
    '法术充能 1',
    specialValues: {0: '无限次使用'},
    description: '法术可用次数；填 0 表示无限次，正数用完后保留物品，负数用完后自动销毁物品（如 -1 表示消耗品）。',
  )
  @FoxyFullField('spellcharges_1')
  final int spellCharges1;

  @FoxyFieldMeaning.number(
    '每分钟触发率 1',
    description: '每分钟期望触发次数（PPM），仅用于击中触发类法术；按武器攻速换算单次触发率，填 0 表示不使用 PPM。',
  )
  @FoxyFullField('spellppmRate_1')
  final double spellPpmRate1;

  @FoxyFieldMeaning.number(
    '法术冷却 1',
    specialValues: {-1: '沿用法术默认冷却'},
    description: '单个法术冷却时间，单位为毫秒；填 -1 表示沿用法术 DBC 中的默认冷却。',
  )
  @FoxyFullField('spellcooldown_1')
  final int spellCooldown1;

  @FoxyFullField('spellcategory_1')
  final int spellCategory1;

  @FoxyFieldMeaning.number(
    '分类冷却 1',
    specialValues: {-1: '沿用分类默认冷却'},
    description: '共享冷却分类的冷却时间，单位为毫秒；需配合法术分类（spellcategory）生效，-1 表示沿用法术默认设置。',
  )
  @FoxyFullField('spellcategorycooldown_1')
  final int spellCategoryCooldown1;

  @FoxyFieldMeaning.conditional(
    '附带法术 2',
    dependsOn: ['spellId2'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_2')
  final int spellId2;

  @FoxyFieldMeaning.conditional(
    '触发类型 2',
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.secondTrigger,
  )
  @FoxyFullField('spelltrigger_2')
  final int spellTrigger2;

  @FoxyFieldMeaning.number(
    '法术充能 2',
    specialValues: {0: '无限次使用'},
    description: '法术可用次数；填 0 表示无限次，正数用完后保留物品，负数用完后自动销毁物品（如 -1 表示消耗品）。',
  )
  @FoxyFullField('spellcharges_2')
  final int spellCharges2;

  @FoxyFieldMeaning.number(
    '每分钟触发率 2',
    description: '每分钟期望触发次数（PPM），仅用于击中触发类法术；按武器攻速换算单次触发率，填 0 表示不使用 PPM。',
  )
  @FoxyFullField('spellppmRate_2')
  final double spellPpmRate2;

  @FoxyFieldMeaning.number(
    '法术冷却 2',
    specialValues: {-1: '沿用法术默认冷却'},
    description: '单个法术冷却时间，单位为毫秒；填 -1 表示沿用法术 DBC 中的默认冷却。',
  )
  @FoxyFullField('spellcooldown_2')
  final int spellCooldown2;

  @FoxyFullField('spellcategory_2')
  final int spellCategory2;

  @FoxyFieldMeaning.number(
    '分类冷却 2',
    specialValues: {-1: '沿用分类默认冷却'},
    description: '共享冷却分类的冷却时间，单位为毫秒；需配合法术分类（spellcategory）生效，-1 表示沿用法术默认设置。',
  )
  @FoxyFullField('spellcategorycooldown_2')
  final int spellCategoryCooldown2;

  @FoxyFieldMeaning.conditional(
    '附带法术 3',
    dependsOn: ['spellId1', 'spellId3'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_3')
  final int spellId3;

  @FoxyFieldMeaning.conditional(
    '触发类型 3',
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_3')
  final int spellTrigger3;

  @FoxyFieldMeaning.number(
    '法术充能 3',
    specialValues: {0: '无限次使用'},
    description: '法术可用次数；填 0 表示无限次，正数用完后保留物品，负数用完后自动销毁物品（如 -1 表示消耗品）。',
  )
  @FoxyFullField('spellcharges_3')
  final int spellCharges3;

  @FoxyFieldMeaning.number(
    '每分钟触发率 3',
    description: '每分钟期望触发次数（PPM），仅用于击中触发类法术；按武器攻速换算单次触发率，填 0 表示不使用 PPM。',
  )
  @FoxyFullField('spellppmRate_3')
  final double spellPpmRate3;

  @FoxyFieldMeaning.number(
    '法术冷却 3',
    specialValues: {-1: '沿用法术默认冷却'},
    description: '单个法术冷却时间，单位为毫秒；填 -1 表示沿用法术 DBC 中的默认冷却。',
  )
  @FoxyFullField('spellcooldown_3')
  final int spellCooldown3;

  @FoxyFullField('spellcategory_3')
  final int spellCategory3;

  @FoxyFieldMeaning.number(
    '分类冷却 3',
    specialValues: {-1: '沿用分类默认冷却'},
    description: '共享冷却分类的冷却时间，单位为毫秒；需配合法术分类（spellcategory）生效，-1 表示沿用法术默认设置。',
  )
  @FoxyFullField('spellcategorycooldown_3')
  final int spellCategoryCooldown3;

  @FoxyFieldMeaning.conditional(
    '附带法术 4',
    dependsOn: ['spellId1', 'spellId4'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_4')
  final int spellId4;

  @FoxyFieldMeaning.conditional(
    '触发类型 4',
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_4')
  final int spellTrigger4;

  @FoxyFieldMeaning.number(
    '法术充能 4',
    specialValues: {0: '无限次使用'},
    description: '法术可用次数；填 0 表示无限次，正数用完后保留物品，负数用完后自动销毁物品（如 -1 表示消耗品）。',
  )
  @FoxyFullField('spellcharges_4')
  final int spellCharges4;

  @FoxyFieldMeaning.number(
    '每分钟触发率 4',
    description: '每分钟期望触发次数（PPM），仅用于击中触发类法术；按武器攻速换算单次触发率，填 0 表示不使用 PPM。',
  )
  @FoxyFullField('spellppmRate_4')
  final double spellPpmRate4;

  @FoxyFieldMeaning.number(
    '法术冷却 4',
    specialValues: {-1: '沿用法术默认冷却'},
    description: '单个法术冷却时间，单位为毫秒；填 -1 表示沿用法术 DBC 中的默认冷却。',
  )
  @FoxyFullField('spellcooldown_4')
  final int spellCooldown4;

  @FoxyFullField('spellcategory_4')
  final int spellCategory4;

  @FoxyFieldMeaning.number(
    '分类冷却 4',
    specialValues: {-1: '沿用分类默认冷却'},
    description: '共享冷却分类的冷却时间，单位为毫秒；需配合法术分类（spellcategory）生效，-1 表示沿用法术默认设置。',
  )
  @FoxyFullField('spellcategorycooldown_4')
  final int spellCategoryCooldown4;

  @FoxyFieldMeaning.conditional(
    '附带法术 5',
    dependsOn: ['spellId1', 'spellId5'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_5')
  final int spellId5;

  @FoxyFieldMeaning.conditional(
    '触发类型 5',
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_5')
  final int spellTrigger5;

  @FoxyFieldMeaning.number(
    '法术充能 5',
    specialValues: {0: '无限次使用'},
    description: '法术可用次数；填 0 表示无限次，正数用完后保留物品，负数用完后自动销毁物品（如 -1 表示消耗品）。',
  )
  @FoxyFullField('spellcharges_5')
  final int spellCharges5;

  @FoxyFieldMeaning.number(
    '每分钟触发率 5',
    description: '每分钟期望触发次数（PPM），仅用于击中触发类法术；按武器攻速换算单次触发率，填 0 表示不使用 PPM。',
  )
  @FoxyFullField('spellppmRate_5')
  final double spellPpmRate5;

  @FoxyFieldMeaning.number(
    '法术冷却 5',
    specialValues: {-1: '沿用法术默认冷却'},
    description: '单个法术冷却时间，单位为毫秒；填 -1 表示沿用法术 DBC 中的默认冷却。',
  )
  @FoxyFullField('spellcooldown_5')
  final int spellCooldown5;

  @FoxyFullField('spellcategory_5')
  final int spellCategory5;

  @FoxyFieldMeaning.number(
    '分类冷却 5',
    specialValues: {-1: '沿用分类默认冷却'},
    description: '共享冷却分类的冷却时间，单位为毫秒；需配合法术分类（spellcategory）生效，-1 表示沿用法术默认设置。',
  )
  @FoxyFullField('spellcategorycooldown_5')
  final int spellCategoryCooldown5;

  @FoxyFieldMeaning.flags('允许职业', flags: ItemFlags.allowableClassOptions)
  @FoxyFullField('AllowableClass')
  final int allowableClass;

  @FoxyFieldMeaning.flags('允许种族', flags: ItemFlags.allowableRaceOptions)
  @FoxyFullField('AllowableRace')
  final int allowableRace;

  @FoxyBriefField()
  @FoxyFullField('ItemLevel')
  final int itemLevel;

  @FoxyBriefField()
  @FoxyFullField('RequiredLevel')
  final int requiredLevel;

  @FoxyFieldMeaning.reference(
    '需求技能',
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkill')
  final int requiredSkill;

  @FoxyFullField('RequiredSkillRank')
  final int requiredSkillRank;

  @FoxyFieldMeaning.reference('需求法术', table: 'foxy.dbc_spell', column: 'ID')
  @FoxyFullField('requiredspell')
  final int requiredSpell;

  @FoxyFullField('requiredhonorrank')
  final int requiredHonorRank;

  @FoxyFullField('RequiredCityRank')
  final int requiredCityRank;

  @FoxyFieldMeaning.reference('需求声望阵营', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RequiredReputationFaction')
  final int requiredReputationFaction;

  @FoxyFieldMeaning.enumValues(
    '声望等级',
    values: ItemEnums.itemReputationRankOptions,
  )
  @FoxyFullField('RequiredReputationRank')
  final int requiredReputationRank;

  @FoxyFieldMeaning.number(
    '分解所需附魔技能',
    specialValues: {-1: '不可分解'},
    description: '分解该物品所需的最低附魔技能点数；填 -1 表示不可分解，且必须同时配置分解掉落模板（DisenchantID）。',
  )
  @FoxyFullField('RequiredDisenchantSkill')
  final int requiredDisenchantSkill;

  @FoxyFieldMeaning.conditional(
    '限定地图',
    dependsOn: ['mapId'],
    branches: ItemFieldSemantics.mapId,
  )
  @FoxyFullField('Map')
  final int mapId;

  @FoxyFieldMeaning.reference(
    '限定区域',
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area')
  final int area;

  @FoxyFieldMeaning.reference('限定节日', table: 'foxy.dbc_holidays', column: 'ID')
  @FoxyFullField('HolidayId')
  final int holidayId;

  @FoxyFieldMeaning.reference('锁类型', table: 'foxy.dbc_lock', column: 'ID')
  @FoxyFullField('lockid')
  final int lockid;

  @FoxyFieldMeaning.reference(
    '宝石属性',
    table: 'foxy.dbc_gem_properties',
    column: 'ID',
  )
  @FoxyFullField('GemProperties')
  final int gemProperties;

  @FoxyFieldMeaning.reference(
    '插槽奖励附魔',
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('socketBonus')
  final int socketBonus;

  @FoxyFieldMeaning.flags('插槽颜色1', flags: ItemFlags.itemSocketColorFlagOptions)
  @FoxyFullField('socketColor_1')
  final int socketColor1;

  @FoxyFullField('socketContent_1')
  final int socketContent1;

  @FoxyFieldMeaning.flags('插槽颜色2', flags: ItemFlags.itemSocketColorFlagOptions)
  @FoxyFullField('socketColor_2')
  final int socketColor2;

  @FoxyFullField('socketContent_2')
  final int socketContent2;

  @FoxyFieldMeaning.flags('插槽颜色3', flags: ItemFlags.itemSocketColorFlagOptions)
  @FoxyFullField('socketColor_3')
  final int socketColor3;

  @FoxyFullField('socketContent_3')
  final int socketContent3;

  @FoxyFieldMeaning.reference('页面文本', table: 'page_text', column: 'ID')
  @FoxyFullField('PageText')
  final int pageText;

  @FoxyFieldMeaning.enumValues(
    '页面材质',
    values: ItemEnums.itemPageMaterialOptions,
  )
  @FoxyFullField('PageMaterial')
  final int pageMaterial;

  @FoxyFieldMeaning.enumValues(
    '语言',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyFieldMeaning.text('脚本名称', description: '绑定服务端 C++ 自定义物品脚本名称；无自定义脚本时留空。')
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    '校验版本号',
    description: '数据来源的客户端版本号，仅用于数据溯源标记，不影响游戏内行为。',
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const ItemTemplateEntity({
    this.entry = 0,
    this.name = '',
    this.description = '',
    this.quality = 0,
    this.className = 0,
    this.subclass = 0,
    this.soundOverrideSubclass = -1,
    this.material = 0,
    this.displayId = 0,
    this.inventoryType = 0,
    this.sheath = 0,
    this.bonding = 0,
    this.itemset = 0,
    this.randomProperty = 0,
    this.randomSuffix = 0,
    this.maxDurability = 0,
    this.buyPrice = 0,
    this.sellPrice = 0,
    this.buyCount = 1,
    this.maxcount = 0,
    this.stackable = 1,
    this.totemCategory = 0,
    this.foodType = 0,
    this.bagFamily = 0,
    this.containerSlots = 0,
    this.itemLimitCategory = 0,
    this.startquest = 0,
    this.duration = 0,
    this.disenchantId = 0,
    this.minMoneyLoot = 0,
    this.maxMoneyLoot = 0,
    this.flags = 0,
    this.flagsExtra = 0,
    this.flagsCustom = 0,
    this.delay = 1000,
    this.rangedModRange = 0.0,
    this.armorDamageModifier = 0.0,
    this.dmgType1 = 0,
    this.dmgMin1 = 0,
    this.dmgMax1 = 0,
    this.dmgType2 = 0,
    this.dmgMin2 = 0,
    this.dmgMax2 = 0,
    this.ammoType = 0,
    this.armor = 0,
    this.block = 0,
    this.scalingStatDistribution = 0,
    this.scalingStatValue = 0,
    this.statType1 = 0,
    this.statValue1 = 0,
    this.statType2 = 0,
    this.statValue2 = 0,
    this.statType3 = 0,
    this.statValue3 = 0,
    this.statType4 = 0,
    this.statValue4 = 0,
    this.statType5 = 0,
    this.statValue5 = 0,
    this.statType6 = 0,
    this.statValue6 = 0,
    this.statType7 = 0,
    this.statValue7 = 0,
    this.statType8 = 0,
    this.statValue8 = 0,
    this.statType9 = 0,
    this.statValue9 = 0,
    this.statType10 = 0,
    this.statValue10 = 0,
    this.holyRes = 0,
    this.fireRes = 0,
    this.natureRes = 0,
    this.shadowRes = 0,
    this.frostRes = 0,
    this.arcaneRes = 0,
    this.spellId1 = 0,
    this.spellTrigger1 = 0,
    this.spellCharges1 = 0,
    this.spellPpmRate1 = 0,
    this.spellCooldown1 = -1,
    this.spellCategory1 = 0,
    this.spellCategoryCooldown1 = -1,
    this.spellId2 = 0,
    this.spellTrigger2 = 0,
    this.spellCharges2 = 0,
    this.spellPpmRate2 = 0,
    this.spellCooldown2 = -1,
    this.spellCategory2 = 0,
    this.spellCategoryCooldown2 = -1,
    this.spellId3 = 0,
    this.spellTrigger3 = 0,
    this.spellCharges3 = 0,
    this.spellPpmRate3 = 0,
    this.spellCooldown3 = -1,
    this.spellCategory3 = 0,
    this.spellCategoryCooldown3 = -1,
    this.spellId4 = 0,
    this.spellTrigger4 = 0,
    this.spellCharges4 = 0,
    this.spellPpmRate4 = 0,
    this.spellCooldown4 = -1,
    this.spellCategory4 = 0,
    this.spellCategoryCooldown4 = -1,
    this.spellId5 = 0,
    this.spellTrigger5 = 0,
    this.spellCharges5 = 0,
    this.spellPpmRate5 = 0,
    this.spellCooldown5 = -1,
    this.spellCategory5 = 0,
    this.spellCategoryCooldown5 = -1,
    this.allowableClass = -1,
    this.allowableRace = -1,
    this.itemLevel = 0,
    this.requiredLevel = 0,
    this.requiredSkill = 0,
    this.requiredSkillRank = 0,
    this.requiredSpell = 0,
    this.requiredHonorRank = 0,
    this.requiredCityRank = 0,
    this.requiredReputationFaction = 0,
    this.requiredReputationRank = 0,
    this.requiredDisenchantSkill = -1,
    this.mapId = 0,
    this.area = 0,
    this.holidayId = 0,
    this.lockid = 0,
    this.gemProperties = 0,
    this.socketBonus = 0,
    this.socketColor1 = 0,
    this.socketContent1 = 0,
    this.socketColor2 = 0,
    this.socketContent2 = 0,
    this.socketColor3 = 0,
    this.socketContent3 = 0,
    this.pageText = 0,
    this.pageMaterial = 0,
    this.languageId = 0,
    this.scriptName = '',
    this.verifiedBuild = 0,
  });

  factory ItemTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _ItemTemplateEntityMixin.fromJson(json);

  /// AzerothCore derives StatsCount from non-zero stat values at load time.
  int get statsCount =>
      (statValue1 != 0 ? 1 : 0) +
      (statValue2 != 0 ? 1 : 0) +
      (statValue3 != 0 ? 1 : 0) +
      (statValue4 != 0 ? 1 : 0) +
      (statValue5 != 0 ? 1 : 0) +
      (statValue6 != 0 ? 1 : 0) +
      (statValue7 != 0 ? 1 : 0) +
      (statValue8 != 0 ? 1 : 0) +
      (statValue9 != 0 ? 1 : 0) +
      (statValue10 != 0 ? 1 : 0);
}

extension BriefItemTemplateEntityDisplay on BriefItemTemplateEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;
}
