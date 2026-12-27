import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy/app/catalog/feature_domain.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_node.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Top-level menu enum
enum RouterMenu {
  dashboard.shell(title: '工作台', icon: HugeIcons.strokeRoundedLayoutDashboard),
  integrityCheck.shell(title: '数据体检', icon: HugeIcons.strokeRoundedPulse01),
  agent.shell(title: '博学者', icon: HugeIcons.strokeRoundedAiSparkles),
  creatureTemplate.module(
    title: '生物模板',
    description: 'NPC 与怪物的模板定义，控制生物的外观、属性、战斗数值和行为模式。',
    icon: HugeIcons.strokeRoundedPawPrint,
    domain: FeatureDomain.creature,
  ),
  creature.module(
    title: '生物实例',
    description: '按 GUID 或模板名称查找生物刷新点，编辑坐标、刷新间隔、路径点与编队。',
    icon: HugeIcons.strokeRoundedCrosshair,
    domain: FeatureDomain.creature,
  ),
  itemTemplate.module(
    title: '物品模板',
    legacyTitle: '物品',
    description: '装备与道具的数据定义，涵盖品质、属性加成、装备要求和使用效果。',
    icon: HugeIcons.strokeRoundedSwords,
    domain: FeatureDomain.item,
  ),
  questTemplate.module(
    title: '任务模板',
    legacyTitle: '任务',
    description: '任务链的完整配置，包括目标、奖励、前置条件和触发对话。',
    icon: HugeIcons.strokeRoundedBadgeQuestionMark,
    domain: FeatureDomain.quest,
  ),
  gameObjectTemplate.module(
    title: '游戏对象模板',
    description: '场景中可交互物体的配置，如宝箱、门、陷阱、采集物等。',
    icon: HugeIcons.strokeRoundedLocation01,
    domain: FeatureDomain.world,
  ),
  gameObject.module(
    title: '游戏对象实例',
    description: '按 GUID 或模板名称查找游戏对象刷新点，编辑位置、旋转、刷新间隔与附加属性。',
    icon: HugeIcons.strokeRoundedMapPinned,
    domain: FeatureDomain.world,
  ),
  gossipMenu.module(
    title: '对话菜单',
    description: '为对话菜单指定 NPC 文本并维护菜单选项。要改台词正文请到“NPC 文本”。',
    icon: HugeIcons.strokeRoundedMessageCircle,
    domain: FeatureDomain.dialogue,
  ),
  smartScript.module(
    title: 'SmartAI 脚本',
    description: '为生物、游戏对象、区域触发器和定时动作列表配置事件、动作与目标。',
    icon: HugeIcons.strokeRoundedCode,
    domain: FeatureDomain.rule,
  ),
  spell.module(
    title: '法术',
    description: '法术与技能的完整配置，定义施法效果、消耗、冷却和光环机制。',
    icon: HugeIcons.strokeRoundedShell,
    domain: FeatureDomain.spell,
  ),
  more.shell(title: '更多', icon: HugeIcons.strokeRoundedMoreHorizontal),
  setting.shell(title: '设置', icon: HugeIcons.strokeRoundedSettings02),
  referenceLootTemplate.module(
    title: '引用掉落模板',
    description: '维护可被其他掉落表通过 Reference 重复引用的物品组、数量和概率。',
    icon: HugeIcons.strokeRoundedList,
    domain: FeatureDomain.loot,
  ),
  pageText.module(
    title: '页面文本',
    description: '管理游戏内可配置的界面文本内容，如书籍、信件、告示板等页面文本，支持多语言本地化。',
    icon: HugeIcons.strokeRoundedBookOpen01,
    domain: FeatureDomain.dialogue,
  ),
  condition.module(
    title: '条件',
    description: '定义脚本、掉落、事件等游戏逻辑的条件检查规则，控制游戏行为的触发机制。',
    icon: HugeIcons.strokeRoundedListFilter,
    domain: FeatureDomain.rule,
  ),
  playerCreateInfo.module(
    title: '出生信息',
    description: '配置玩家新角色创建时的初始信息，按种族和职业区分出生装备、技能和动作按钮。',
    icon: HugeIcons.strokeRoundedUserPlus,
    domain: FeatureDomain.world,
  ),
  areaTable.module(
    title: '区域',
    description: '管理游戏世界中的区域定义，配置区域名称、父区域关系和探索标识等地理信息。',
    icon: HugeIcons.strokeRoundedMap,
    domain: FeatureDomain.world,
  ),
  emoteText.module(
    title: '表情文本',
    description: '定义游戏内各表情动作对应的文本消息输出，如/train、/dance等表情命令的文本内容。',
    icon: HugeIcons.strokeRoundedLaugh,
    domain: FeatureDomain.dialogue,
  ),
  questFactionReward.module(
    title: '任务声望',
    description: '配置完成任务后给予玩家各阵营的声望奖励数值。',
    icon: HugeIcons.strokeRoundedTrophy,
    domain: FeatureDomain.quest,
  ),
  questSort.module(
    title: '任务分类',
    description: '维护任务日志中职业、专业、节日等分类的多语言名称。',
    icon: HugeIcons.strokeRoundedArrowUpDown,
    domain: FeatureDomain.quest,
  ),
  questInfo.module(
    title: '任务类型',
    description: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务模板”里编辑。',
    legacyDescription: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
    icon: HugeIcons.strokeRoundedInformationCircle,
    domain: FeatureDomain.quest,
  ),
  itemExtendedCost.module(
    title: '扩展购买条件',
    description: '配置购买所需的荣誉点、竞技场点数、兑换物品和评级要求。',
    icon: HugeIcons.strokeRoundedCoins01,
    domain: FeatureDomain.item,
  ),
  scalingStatDistribution.module(
    title: '装备属性分配',
    description: '配置随等级成长的装备使用哪些属性、各属性的分配系数和等级上限。',
    icon: HugeIcons.strokeRoundedTrendingUp,
    domain: FeatureDomain.item,
  ),
  spellItemEnchantment.module(
    title: '物品附魔',
    description: '配置施加到物品上的属性、抗性、法术效果和触发规则。',
    icon: HugeIcons.strokeRoundedWand,
    domain: FeatureDomain.spell,
  ),
  gemProperty.module(
    title: '宝石属性',
    description: '定义宝石的镶嵌属性效果，配置不同颜色宝石对应镶嵌后提供的属性加成。',
    icon: HugeIcons.strokeRoundedGem,
    domain: FeatureDomain.item,
  ),
  glyphProperty.module(
    title: '雕文属性',
    description: '管理雕文的属性配置，定义各职业雕文对特定技能的修改效果和增强能力。',
    icon: HugeIcons.strokeRoundedTriangle,
    domain: FeatureDomain.item,
  ),
  talent.module(
    title: '天赋',
    description: '管理职业天赋树的配置，定义各天赋的法术等级、前置条件和分类掩码等信息。',
    icon: HugeIcons.strokeRoundedSparkles,
    domain: FeatureDomain.spell,
  ),
  skillLine.module(
    title: '技能线',
    description: '维护技能线的名称、描述、图标、关联法术及种族和职业限制。',
    icon: HugeIcons.strokeRoundedHammer,
    domain: FeatureDomain.spell,
  ),
  currencyType.module(
    title: '货币',
    description: '配置游戏内各类货币代币的定义，关联物品ID、货币分类和位索引等属性。',
    icon: HugeIcons.strokeRoundedBanknote,
    domain: FeatureDomain.item,
  ),
  scalingStatValue.module(
    title: '装备成长数值',
    description: '维护各等级的装备属性预算、护甲和武器 DPS。',
    icon: HugeIcons.strokeRoundedRuler,
    domain: FeatureDomain.item,
  ),
  itemSet.module(
    title: '套装',
    description: '管理装备套装的完整定义，配置套装包含的物品、套装法术效果和各件触发阈值。',
    icon: HugeIcons.strokeRoundedLayers01,
    domain: FeatureDomain.item,
  ),
  achievement.module(
    title: '成就',
    description: '管理成就系统的完整定义，包括成就标题、描述、奖励文本、分类和图标等配置信息。',
    icon: HugeIcons.strokeRoundedMedal01,
    domain: FeatureDomain.world,
  ),
  trainer.module(
    title: '训练师',
    description: '管理独立的训练师模板与本地化问候语，维护训练师教授的技能列表，供生物通过默认训练师关联复用。',
    icon: HugeIcons.strokeRoundedGraduationCap,
    domain: FeatureDomain.creature,
  ),
  spellGroup.module(
    title: '法术组叠加规则',
    legacyTitle: '法术组',
    description: '管理法术分组叠加规则与法术组成员（支持嵌套子分组），用于配置光环互斥与叠加策略。',
    icon: HugeIcons.strokeRoundedBoxes,
    domain: FeatureDomain.spell,
  ),
  disenchantLootTemplate.module(
    title: '分解掉落',
    description:
        '管理共享的装备分解掉落模板（disenchant_loot_template），供多件物品通过 DisenchantID 复用。',
    icon: HugeIcons.strokeRoundedFlame,
    domain: FeatureDomain.loot,
  ),
  itemEnchantmentTemplate.module(
    title: '物品随机附魔',
    legacyTitle: '随机附魔',
    description: '管理共享的物品随机附魔权重池（item_enchantment_template），供物品通过 RandomProperty 或 RandomSuffix 复用。',
    icon: HugeIcons.strokeRoundedWandSparkles,
    domain: FeatureDomain.item,
  ),
  npcText.module(
    title: 'NPC 文本',
    description: '管理可被多个对话菜单共享复用的 NPC 文本（npc_text）及其多语言本地化内容与表情配置。',
    icon: HugeIcons.strokeRoundedMessageSquareText,
    domain: FeatureDomain.dialogue,
  ),
  broadcastText.module(
    title: '广播文本',
    description: '管理共享的广播文本（broadcast_text）及其多语言男女文本与表情动作，供对话、NPC 文本与生物台词引用。',
    icon: HugeIcons.strokeRoundedMegaphone01,
    domain: FeatureDomain.dialogue,
  ),
  creatureText.module(
    title: '生物台词',
    description: '管理生物说话、喊叫与首领表情台词（creature_text）及其本地化内容，与 SmartAI 和生物详情页联动。',
    icon: HugeIcons.strokeRoundedMessagesSquare,
    domain: FeatureDomain.creature,
  ),
  itemRandomProperties.module(
    title: '随机属性',
    description: '管理 ItemRandomProperties.dbc 随机属性名称（16 语种）与附魔槽位，供随机附魔池引用。',
    icon: HugeIcons.strokeRoundedShuffle,
    domain: FeatureDomain.item,
  ),
  itemRandomSuffix.module(
    title: '随机后缀',
    description: '管理 ItemRandomSuffix.dbc 随机后缀名称（16 语种）、附魔与权重比例，供随机附魔池引用。',
    icon: HugeIcons.strokeRoundedTag01,
    domain: FeatureDomain.item,
  ),
  itemDisplayInfo.module(
    title: '物品外观',
    description: '管理 ItemDisplayInfo.dbc 物品图标、模型、几何组、特效与护甲贴图，支持实时图标预览。',
    icon: HugeIcons.strokeRoundedShirt01,
    domain: FeatureDomain.item,
  ),
  disable.module(
    title: '全局禁用',
    description: '管理 disables 全局禁用配置，按类型屏蔽特定法术、任务、地图、战场、成就条件、VMAP 或 MMAP。',
    icon: HugeIcons.strokeRoundedBan,
    domain: FeatureDomain.rule,
  ),
  instanceTemplate.module(
    title: '副本模板',
    description: '管理副本模板（instance_template）的地图、父地图、脚本和骑乘设置。',
    icon: HugeIcons.strokeRoundedCastle,
    domain: FeatureDomain.world,
  ),
  dungeonAccessTemplate.module(
    title: '副本准入',
    description: '按副本地图和难度管理准入模板（dungeon_access_template），配置等级、装等和准入条件。',
    icon: HugeIcons.strokeRoundedKeyRound,
    domain: FeatureDomain.world,
  ),
  areaTrigger.module(
    title: '区域触发器',
    description: '管理区域触发器（areatrigger）的位置、范围、传送目标、关联任务和旅店阵营。',
    icon: HugeIcons.strokeRoundedScan,
    domain: FeatureDomain.world,
  ),
  gameTele.module(
    title: '传送点',
    description: '管理 game_tele 传送点坐标与朝向，供 GM .tele 指令快速传送。',
    icon: HugeIcons.strokeRoundedCompass,
    domain: FeatureDomain.world,
  ),
  fishingLootTemplate.module(
    title: '钓鱼掉落',
    description: '管理按区域配置的钓鱼掉落模板（fishing_loot_template），关联区域与物品掉落概率。',
    icon: HugeIcons.strokeRoundedFish,
    domain: FeatureDomain.loot,
  ),
  mailLootTemplate.module(
    title: '邮件掉落',
    description: '管理任务与成就奖励邮件的附件掉落模板（mail_loot_template），关联邮件模板与掉落物品。',
    icon: HugeIcons.strokeRoundedMail01,
    domain: FeatureDomain.loot,
  ),
  dbcFaction.module(
    title: '阵营',
    description: '管理 Faction.dbc 阵营声望体系，配置种族/职业初始声望、声望标志与父阵营联动。',
    icon: HugeIcons.strokeRoundedFlag01,
    domain: FeatureDomain.world,
  ),
  dbcFactionTemplate.module(
    title: '阵营模板',
    description: '管理 FactionTemplate.dbc 阵营敌友关系，配置阵营分组掩码、PvP 标志与显式友好/敌对阵营。',
    icon: HugeIcons.strokeRoundedShield01,
    domain: FeatureDomain.world,
  ),
  waypointData.module(
    title: '路径点',
    description: '管理 waypoint_data 生物巡逻路线节点，配置三维坐标、朝向、移动方式、停留时间与触发动作。',
    icon: HugeIcons.strokeRoundedRoute01,
    domain: FeatureDomain.creature,
  ),
  poolTemplate.module(
    title: '刷新池',
    description: '管理 pool_template 及其生物、物体、子池与任务成员，控制稀有怪、矿草与日常任务轮换上限。',
    icon: HugeIcons.strokeRoundedNetwork,
    domain: FeatureDomain.world,
  ),
  holiday.module(
    title: '节日',
    description: '管理 Holidays.dbc 客户端日历节日配置，维护阶段时长、触发日期编码与日历纹理。',
    icon: HugeIcons.strokeRoundedCalendar01,
    domain: FeatureDomain.world,
  ),
  gameEvent.module(
    title: '世界事件',
    description: '管理世界事件及其生物、物体、任务、事件商品、刷新池、季节任务与前置事件。',
    icon: HugeIcons.strokeRoundedCalendarClock,
    domain: FeatureDomain.world,
  ),
  npcVendor.module(
    title: 'NPC 商人',
    description: '按生物、物品或购买条件 ID 检索并维护 NPC 商人的商品列表，可直达所属生物。',
    icon: HugeIcons.strokeRoundedStore01,
    domain: FeatureDomain.creature,
  ),
  gossipMenuOption.module(
    title: '对话选项',
    description: '全局检索与编辑 gossip_menu_option 菜单选项，同时覆盖无主行的孤立菜单。',
    icon: HugeIcons.strokeRoundedMessageSquarePlus,
    domain: FeatureDomain.dialogue,
  ),
  creatureLootTemplate.module(
    title: '生物击杀掉落',
    legacyTitle: '击杀掉落',
    description: '按模板 ID 或物品反查并维护 creature_loot_template，便于管理多生物共享掉落模板。',
    icon: HugeIcons.strokeRoundedSkull,
    domain: FeatureDomain.loot,
  ),
  pickpocketingLootTemplate.module(
    title: '偷窃掉落',
    description: '按模板 ID 或物品反查并维护 pickpocketing_loot_template，便于管理多生物共享偷窃模板。',
    icon: HugeIcons.strokeRoundedHandCoins,
    domain: FeatureDomain.loot,
  ),
  skinningLootTemplate.module(
    title: '剥皮掉落',
    description: '按模板 ID 或物品反查并维护 skinning_loot_template，便于管理多生物共享剥皮模板。',
    icon: HugeIcons.strokeRoundedScissors,
    domain: FeatureDomain.loot,
  ),
  gameObjectLootTemplate.module(
    title: '游戏对象掉落',
    legacyTitle: '物体掉落',
    description: '按模板 ID 或物品反查并维护 gameobject_loot_template，便于管理多游戏对象共享掉落模板。',
    icon: HugeIcons.strokeRoundedPackageOpen,
    domain: FeatureDomain.loot,
  );

  static final modules = List<RouterMenu>.unmodifiable(
    values.where((menu) => menu.domain != null),
  );

  final String title;
  final String description;
  final IconData icon;
  final FeatureDomain? domain;

  /// Original seed text when it differs from the current default. Other
  /// nonempty database values are user overrides.
  final String? legacyTitle;
  final String? legacyDescription;

  const RouterMenu.module({
    required this.title,
    required this.description,
    required this.icon,
    required FeatureDomain this.domain,
    this.legacyTitle,
    this.legacyDescription,
  });

  const RouterMenu.shell({required this.title, required this.icon})
    : description = '',
      domain = null,
      legacyTitle = null,
      legacyDescription = null;

  FoxyFeatureModule get catalog => FoxyFeatureCatalog.modules[name]!;

  String get category =>
      primaryTable.startsWith('foxy.dbc_') ? 'dbc' : 'database';

  String get detailLabel => '$title详情';

  String get label => domain == null ? title : '$title列表';

  String get primaryTable => catalog.primaryTable;

  /// Returns the route for this menu
  PageRouteInfo get route {
    return switch (this) {
      RouterMenu.dashboard => const DashboardRoute(),
      RouterMenu.integrityCheck => const IntegrityCheckRoute(),
      RouterMenu.agent => AgentRoute(),
      RouterMenu.creatureTemplate => const CreatureTemplateListRoute(),
      RouterMenu.creature => const CreatureListRoute(),
      RouterMenu.itemTemplate => const ItemTemplateListRoute(),
      RouterMenu.questTemplate => const QuestTemplateListRoute(),
      RouterMenu.gameObjectTemplate => const GameObjectTemplateListRoute(),
      RouterMenu.gameObject => const GameObjectListRoute(),
      RouterMenu.gossipMenu => const GossipMenuListRoute(),
      RouterMenu.smartScript => const SmartScriptListRoute(),
      RouterMenu.setting => SettingRoute(),
      RouterMenu.spell => const SpellListRoute(),
      RouterMenu.more => const MoreRoute(),
      RouterMenu.referenceLootTemplate =>
        const ReferenceLootTemplateListRoute(),
      RouterMenu.pageText => const PageTextListRoute(),
      RouterMenu.condition => const ConditionListRoute(),
      RouterMenu.playerCreateInfo => const PlayerCreateInfoListRoute(),
      RouterMenu.areaTable => const AreaTableListRoute(),
      RouterMenu.emoteText => const EmoteTextListRoute(),
      RouterMenu.questFactionReward => const QuestFactionRewardListRoute(),
      RouterMenu.questSort => const QuestSortListRoute(),
      RouterMenu.questInfo => const QuestInfoListRoute(),
      RouterMenu.itemExtendedCost => const ItemExtendedCostListRoute(),
      RouterMenu.scalingStatDistribution =>
        const ScalingStatDistributionListRoute(),
      RouterMenu.spellItemEnchantment => const SpellItemEnchantmentListRoute(),
      RouterMenu.gemProperty => const GemPropertyListRoute(),
      RouterMenu.glyphProperty => const GlyphPropertyListRoute(),
      RouterMenu.talent => const TalentListRoute(),
      RouterMenu.skillLine => const SkillLineListRoute(),
      RouterMenu.currencyType => const CurrencyTypeListRoute(),
      RouterMenu.scalingStatValue => const ScalingStatValueListRoute(),
      RouterMenu.itemSet => const ItemSetListRoute(),
      RouterMenu.achievement => const AchievementListRoute(),
      RouterMenu.trainer => const TrainerListRoute(),
      RouterMenu.spellGroup => const SpellGroupListRoute(),
      RouterMenu.disenchantLootTemplate =>
        const DisenchantLootTemplateListRoute(),
      RouterMenu.itemEnchantmentTemplate =>
        const ItemEnchantmentTemplateListRoute(),
      RouterMenu.npcText => const NpcTextListRoute(),
      RouterMenu.broadcastText => const BroadcastTextListRoute(),
      RouterMenu.creatureText => const CreatureTextListRoute(),
      RouterMenu.itemRandomProperties => const ItemRandomPropertiesListRoute(),
      RouterMenu.itemRandomSuffix => const ItemRandomSuffixListRoute(),
      RouterMenu.itemDisplayInfo => const ItemDisplayInfoListRoute(),
      RouterMenu.disable => const DisableListRoute(),
      RouterMenu.instanceTemplate => const InstanceTemplateListRoute(),
      RouterMenu.dungeonAccessTemplate =>
        const DungeonAccessTemplateListRoute(),
      RouterMenu.areaTrigger => const AreaTriggerListRoute(),
      RouterMenu.gameTele => const GameTeleListRoute(),
      RouterMenu.fishingLootTemplate => const FishingLootTemplateListRoute(),
      RouterMenu.mailLootTemplate => const MailLootTemplateListRoute(),
      RouterMenu.dbcFaction => const DbcFactionListRoute(),
      RouterMenu.dbcFactionTemplate => const DbcFactionTemplateListRoute(),
      RouterMenu.waypointData => const WaypointDataListRoute(),
      RouterMenu.poolTemplate => const PoolTemplateListRoute(),
      RouterMenu.holiday => const HolidayListRoute(),
      RouterMenu.gameEvent => const GameEventListRoute(),
      RouterMenu.npcVendor => const NpcVendorListRoute(),
      RouterMenu.gossipMenuOption => const GossipMenuOptionListRoute(),
      RouterMenu.creatureLootTemplate => const CreatureLootTemplateListRoute(),
      RouterMenu.pickpocketingLootTemplate =>
        const PickpocketingLootTemplateListRoute(),
      RouterMenu.skinningLootTemplate => const SkinningLootTemplateListRoute(),
      RouterMenu.gameObjectLootTemplate =>
        const GameObjectLootTemplateListRoute(),
    };
  }

  /// Creates a navigation node
  RouterNode toNode() {
    return RouterNode(menu: this, label: label, route: route);
  }

  static List<RouterMenu> sidebarMenus(Iterable<RouterMenu> pinned) => [
    dashboard,
    ...pinned,
    more,
    integrityCheck,
    agent,
    setting,
  ];
}
