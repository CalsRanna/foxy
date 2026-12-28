import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'creature_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeName')
@FoxyBriefField.text('localeSubName')
@FoxyFullEntity()
class CreatureTemplateEntity with _CreatureTemplateEntityMixin {
  @FoxyFieldMeaning.text(
    'AI 名称',
    description: '服务端 AI 控制器名；常用 SmartAI（由 smart_scripts 驱动）、NullAI 或留空使用默认 AI。若填写了 ScriptName 则以 C++ 脚本为准。',
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.number(
    '护甲倍率',
    description: '按生物等级与资料片基准护甲乘算的倍率（1.0 为标准护甲）。',
  )
  @FoxyFullField('ArmorModifier')
  final double armorModifier;

  @FoxyFieldMeaning.number(
    '近战攻击间隔',
    description: '生物近战普通攻击间隔，单位为毫秒（例如 2000 表示 2.0 秒）。',
  )
  @FoxyFullField('BaseAttackTime')
  final int baseAttackTime;

  @FoxyFieldMeaning.number(
    '近战伤害浮动',
    description: '近战伤害随机浮动系数；1.0 为默认浮动幅度，数值越大伤害上下限差距越宽。',
  )
  @FoxyFullField('BaseVariance')
  final double baseVariance;

  @FoxyFieldMeaning.number(
    '伤害倍率',
    description: '按生物等级与资料片基准伤害乘算的倍率（1.0 为标准伤害；精英和首领通常高于 1）。',
  )
  @FoxyFullField('DamageModifier')
  final double damageModifier;

  @FoxyFieldMeaning.reference(
    '难度生物1',
    table: 'creature_template',
    column: 'entry',
    description: '5 人英雄或 25 人普通难度下替换使用的生物模板编号；填 0 表示沿用当前模板。',
  )
  @FoxyFullField('difficulty_entry_1')
  final int difficultyEntry1;

  @FoxyFieldMeaning.reference(
    '难度生物2',
    table: 'creature_template',
    column: 'entry',
    description: '10 人英雄难度下替换使用的生物模板编号；填 0 表示沿用当前模板。',
  )
  @FoxyFullField('difficulty_entry_2')
  final int difficultyEntry2;

  @FoxyFieldMeaning.reference(
    '难度生物3',
    table: 'creature_template',
    column: 'entry',
    description: '25 人英雄难度下替换使用的生物模板编号；填 0 表示沿用当前模板。',
  )
  @FoxyFullField('difficulty_entry_3')
  final int difficultyEntry3;

  @FoxyFieldMeaning.enumValues(
    '伤害学派',
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmgschool')
  final int damageSchool;

  @FoxyFieldMeaning.number(
    '仇恨探测范围',
    description: '主动敌对生物的仇恨警戒半径，单位为码（默认 20 码，实际还会随双方等级差增减）。',
  )
  @FoxyFullField('detection_range')
  final double detectionRange;

  @FoxyFieldMeaning.flags('动态标志', flags: CreatureFlags.dynamicFlagOptions)
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyFieldMeaning.enumValues('属性资料片', values: CreatureEnums.expansionOptions)
  @FoxyFullField('exp')
  final int exp;

  @FoxyFieldMeaning.number(
    '经验值倍率',
    description: '击杀经验倍率（1.0 为标准经验，0 表示击杀不提供经验）。',
  )
  @FoxyFullField('ExperienceModifier')
  final double experienceModifier;

  @FoxyFieldMeaning.reference(
    '阵营模板',
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyFieldMeaning.enumValues(
    '生物科',
    values: CreatureEnums.creatureFamilyOptions,
  )
  @FoxyFullField('family')
  final int family;

  @FoxyFieldMeaning.flags('额外标志', flags: CreatureFlags.flagsExtraOptions)
  @FoxyFullField('flags_extra')
  final int flagsExtra;

  @FoxyFieldMeaning.reference('对话菜单', table: 'gossip_menu', column: 'MenuID')
  @FoxyFullField('gossip_menu_id')
  final int gossipMenuId;

  @FoxyFieldMeaning.number(
    '生命值倍率',
    description: '按生物等级、职业与资料片基准生命值乘算的倍率（1.0 为标准普通怪血量）。',
  )
  @FoxyFullField('HealthModifier')
  final double healthModifier;

  @FoxyFieldMeaning.number('悬浮高度', description: '悬浮单位距离地面的高度，单位为码；仅在开启悬浮状态时生效。')
  @FoxyFullField('HoverHeight')
  final double hoverHeight;

  @FoxyFieldMeaning.text(
    '鼠标悬停图标',
    description: '鼠标悬停在 NPC 上时覆盖默认光标（如 Speak、Buy、Repair、Taxi、Trainer、Interact）；留空则由 NPC 功能标志自动决定。',
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.reference(
    '击杀计数生物',
    table: 'creature_template',
    column: 'entry',
    description: '击杀该生物时同步计入任务击杀目标的代理生物模板编号，常用于多种怪共享同一任务目标。',
  )
  @FoxyFullField('KillCredit1')
  final int killCredit1;

  @FoxyFieldMeaning.reference(
    '击杀计数生物',
    table: 'creature_template',
    column: 'entry',
    description: '击杀该生物时同步计入任务击杀目标的代理生物模板编号，常用于多种怪共享同一任务目标。',
  )
  @FoxyFullField('KillCredit2')
  final int killCredit2;

  @FoxyFieldMeaning.reference(
    '生物掉落模板',
    table: 'creature_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.number(
    '最大金钱掉落',
    description: '击杀后掉落金钱的上限，单位为铜币（1 金 = 10000 铜）；填 0 时不掉落金钱。',
  )
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyBriefField()
  @FoxyFullField('maxlevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    '法力值倍率',
    description: '按生物等级、职业与资料片基准法力值乘算的倍率（1.0 为标准蓝量，0 表示无法力值）。',
  )
  @FoxyFullField('ManaModifier')
  final double manaModifier;

  @FoxyBriefField()
  @FoxyFullField('minlevel')
  final int minLevel;

  @FoxyFieldMeaning.number(
    '最小金钱掉落',
    description: '击杀后掉落金钱的下限，单位为铜币（1 金 = 10000 铜）。',
  )
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyFieldMeaning.reference(
    '生物移动信息',
    table: 'foxy.dbc_creature_movement_info',
    column: 'ID',
  )
  @FoxyFullField('movementId')
  final int movementId;

  @FoxyFieldMeaning.enumValues(
    '默认移动方式',
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.flags('NPC 标志', flags: CreatureFlags.npcFlagOptions)
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.reference(
    '宠物法术数据',
    table: 'foxy.dbc_creature_spell_data',
    column: 'ID',
  )
  @FoxyFullField('PetSpellDataId')
  final int petSpellDataId;

  @FoxyFieldMeaning.reference(
    '偷窃掉落模板',
    table: 'pickpocketing_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('pickpocketloot')
  final int pickpocketLoot;

  @FoxyFieldMeaning.enumValues('种族领袖', values: CreatureEnums.booleanOptions)
  @FoxyFullField('RacialLeader')
  final int racialLeader;

  @FoxyFieldMeaning.number(
    '远程攻击间隔',
    description: '生物远程普通攻击间隔，单位为毫秒（例如 2000 表示 2.0 秒）。',
  )
  @FoxyFullField('RangeAttackTime')
  final int rangeAttackTime;

  @FoxyFieldMeaning.number('远程伤害浮动', description: '远程伤害随机浮动系数；1.0 为默认浮动幅度。')
  @FoxyFullField('RangeVariance')
  final double rangeVariance;

  @FoxyFieldMeaning.enumValues('稀有等级', values: CreatureEnums.rankOptions)
  @FoxyFullField('rank')
  final int rank;

  @FoxyFieldMeaning.enumValues('自动回复生命', values: CreatureEnums.booleanOptions)
  @FoxyFullField('RegenHealth')
  final int regenHealth;

  @FoxyFieldMeaning.text(
    '脚本名称',
    description: '绑定服务端 C++ 生物脚本名称，优先级高于 AIName（如 SmartAI）；无 C++ 脚本时留空。',
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.reference(
    '剥皮掉落模板',
    table: 'skinning_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('skinloot')
  final int skinLoot;

  @FoxyFieldMeaning.number(
    '飞行速度倍率',
    description: '飞行速度倍率，基准值为 7.0 码/秒（1.0 为标准飞速）。',
  )
  @FoxyFullField('speed_flight')
  final double speedFlight;

  @FoxyFieldMeaning.number(
    '奔跑速度倍率',
    description: '奔跑速度倍率，基准值为 7.0 码/秒（标准 NPC 默认约 1.14286，即 8.0 码/秒）。',
  )
  @FoxyFullField('speed_run')
  final double speedRun;

  @FoxyFieldMeaning.number(
    '游泳速度倍率',
    description: '游泳速度倍率，基准值为 4.72 码/秒（1.0 为标准游速）。',
  )
  @FoxyFullField('speed_swim')
  final double speedSwim;

  @FoxyFieldMeaning.number(
    '行走速度倍率',
    description: '行走速度倍率，基准值为 2.5 码/秒（1.0 = 2.5 码/秒）。',
  )
  @FoxyFullField('speed_walk')
  final double speedWalk;

  @FoxyBriefField()
  @FoxyFullField('subname')
  final String subName;

  @FoxyFieldMeaning.enumValues(
    '生物类型',
    values: CreatureEnums.creatureTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags('类型标志', flags: CreatureFlags.creatureTypeFlagOptions)
  @FoxyFullField('type_flags')
  final int typeFlags;

  @FoxyFieldMeaning.enumValues('单位职业', values: CreatureEnums.unitClassOptions)
  @FoxyFullField('unit_class')
  final int unitClass;

  @FoxyFieldMeaning.flags('单位标志', flags: CreatureFlags.unitFlagOptions)
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags('单位标志 2', flags: CreatureFlags.unitFlag2Options)
  @FoxyFullField('unit_flags2')
  final int unitFlags2;

  @FoxyFieldMeaning.reference('载具数据', table: 'foxy.dbc_vehicle', column: 'ID')
  @FoxyFullField('VehicleId')
  final int vehicleId;

  @FoxyFieldMeaning.number(
    '校验版本号',
    description: '数据来源的客户端版本号，仅用于数据溯源标记，不影响游戏内行为。',
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  @FoxyFieldMeaning.reference(
    '生物免疫配置',
    table: 'creature_immunities',
    column: 'ID',
  )
  @FoxyFullField('CreatureImmunitiesId')
  final int creatureImmunitiesId;

  const CreatureTemplateEntity({
    this.aiName = '',
    this.armorModifier = 1,
    this.baseAttackTime = 0,
    this.baseVariance = 1,
    this.damageModifier = 1,
    this.difficultyEntry1 = 0,
    this.difficultyEntry2 = 0,
    this.difficultyEntry3 = 0,
    this.damageSchool = 0,
    this.detectionRange = 20,
    this.dynamicFlags = 0,
    this.entry = 0,
    this.exp = 0,
    this.experienceModifier = 1,
    this.faction = 0,
    this.family = 0,
    this.flagsExtra = 0,
    this.gossipMenuId = 0,
    this.healthModifier = 1,
    this.hoverHeight = 1,
    this.iconName = '',
    this.killCredit1 = 0,
    this.killCredit2 = 0,
    this.lootId = 0,
    this.maxGold = 0,
    this.maxLevel = 1,
    this.manaModifier = 1,
    this.minLevel = 1,
    this.minGold = 0,
    this.movementId = 0,
    this.movementType = 0,
    this.name = '',
    this.npcFlag = 0,
    this.petSpellDataId = 0,
    this.pickpocketLoot = 0,
    this.racialLeader = 0,
    this.rangeAttackTime = 0,
    this.rangeVariance = 1,
    this.rank = 0,
    this.regenHealth = 1,
    this.scriptName = '',
    this.skinLoot = 0,
    this.speedFlight = 1,
    this.speedRun = 1.14286,
    this.speedSwim = 1,
    this.speedWalk = 1,
    this.subName = '',
    this.type = 0,
    this.typeFlags = 0,
    this.unitClass = 1,
    this.unitFlags = 0,
    this.unitFlags2 = 0,
    this.vehicleId = 0,
    this.verifiedBuild = 0,
    this.creatureImmunitiesId = 0,
  });

  factory CreatureTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateEntityMixin.fromJson(json);
}

extension BriefCreatureTemplateEntityDisplay on BriefCreatureTemplateEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;

  String get displaySubName =>
      localeSubName.isNotEmpty ? localeSubName : subName;
}
