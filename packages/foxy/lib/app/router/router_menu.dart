import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_node.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Top-level menu enum
enum RouterMenu {
  dashboard(label: '工作台', icon: LucideIcons.layoutDashboard),
  integrityCheck(label: '数据体检', icon: LucideIcons.activity),
  agent(label: '博学者', icon: LucideIcons.astroid),
  creatureTemplate(label: '生物模板列表', icon: LucideIcons.pawPrint),
  creature(label: '生物实例列表', icon: LucideIcons.crosshair),
  itemTemplate(label: '物品列表', icon: LucideIcons.swords),
  questTemplate(label: '任务列表', icon: LucideIcons.badgeQuestionMark),
  gameObjectTemplate(label: '游戏对象模板列表', icon: LucideIcons.mapPin),
  gameObject(label: '游戏对象实例列表', icon: LucideIcons.mapPinned),
  gossipMenu(label: '对话菜单列表', icon: LucideIcons.messageCircle),
  smartScript(label: 'SmartAI 脚本列表', icon: LucideIcons.code),
  spell(label: '法术列表', icon: LucideIcons.shell),
  more(label: '更多', icon: LucideIcons.ellipsis),
  setting(label: '设置', icon: LucideIcons.settings),
  referenceLootTemplate(label: '引用掉落模板列表', icon: LucideIcons.list),
  pageText(label: '页面文本列表', icon: LucideIcons.bookOpen),
  condition(label: '条件列表', icon: LucideIcons.listFilter),
  playerCreateInfo(label: '出生信息列表', icon: LucideIcons.userPlus),
  areaTable(label: '区域列表', icon: LucideIcons.map),
  emoteText(label: '表情文本列表', icon: LucideIcons.laugh),
  questFactionReward(label: '任务声望列表', icon: LucideIcons.trophy),
  questSort(label: '任务分类列表', icon: LucideIcons.arrowUpDown),
  questInfo(label: '任务类型列表', icon: LucideIcons.info),
  itemExtendedCost(label: '扩展购买条件列表', icon: LucideIcons.coins),
  scalingStatDistribution(label: '装备属性分配列表', icon: LucideIcons.trendingUp),
  spellItemEnchantment(label: '物品附魔列表', icon: LucideIcons.wand),
  gemProperty(label: '宝石属性列表', icon: LucideIcons.gem),
  glyphProperty(label: '雕文属性列表', icon: LucideIcons.triangle),
  talent(label: '天赋列表', icon: LucideIcons.sparkles),
  skillLine(label: '技能线列表', icon: LucideIcons.hammer),
  currencyType(label: '货币列表', icon: LucideIcons.banknote),
  scalingStatValue(label: '装备成长数值列表', icon: LucideIcons.ruler),
  itemSet(label: '套装列表', icon: LucideIcons.layers),
  achievement(label: '成就列表', icon: LucideIcons.award),
  trainer(label: '训练师列表', icon: LucideIcons.graduationCap),
  spellGroup(label: '法术组列表', icon: LucideIcons.boxes),
  disenchantLootTemplate(label: '分解掉落列表', icon: LucideIcons.flame),
  itemEnchantmentTemplate(label: '随机附魔列表', icon: LucideIcons.wandSparkles),
  npcText(label: 'NPC 文本列表', icon: LucideIcons.messageSquareText),
  broadcastText(label: '广播文本列表', icon: LucideIcons.megaphone),
  creatureText(label: '生物台词列表', icon: LucideIcons.messagesSquare),
  itemRandomProperties(label: '随机属性列表', icon: LucideIcons.shuffle),
  itemRandomSuffix(label: '随机后缀列表', icon: LucideIcons.tag),
  itemDisplayInfo(label: '物品外观列表', icon: LucideIcons.shirt),
  disable(label: '全局禁用列表', icon: LucideIcons.ban),
  gameTele(label: '传送点列表', icon: LucideIcons.compass),
  fishingLootTemplate(label: '钓鱼掉落列表', icon: LucideIcons.fish),
  mailLootTemplate(label: '邮件掉落列表', icon: LucideIcons.mail),
  dbcFaction(label: '阵营列表', icon: LucideIcons.flag),
  dbcFactionTemplate(label: '阵营模板列表', icon: LucideIcons.shield),
  waypointData(label: '路径点列表', icon: LucideIcons.route),
  poolTemplate(label: '刷新池列表', icon: LucideIcons.network),
  holiday(label: '节日列表', icon: LucideIcons.calendar),
  gameEvent(label: '世界事件列表', icon: LucideIcons.calendarClock),
  npcVendor(label: 'NPC 商人列表', icon: LucideIcons.store),
  gossipMenuOption(label: '对话选项列表', icon: LucideIcons.messageSquarePlus),
  creatureLootTemplate(label: '击杀掉落列表', icon: LucideIcons.skull),
  pickpocketingLootTemplate(label: '偷窃掉落列表', icon: LucideIcons.handCoins),
  skinningLootTemplate(label: '剥皮掉落列表', icon: LucideIcons.scissors),
  gameObjectLootTemplate(label: '物体掉落列表', icon: LucideIcons.packageOpen);

  final String label;
  final IconData icon;

  const RouterMenu({required this.label, required this.icon});

  String get detailLabel => '$title详情';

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

  /// Short menu title without the trailing list suffix, matching More cards.
  String get title =>
      label.endsWith('列表') ? label.substring(0, label.length - 2) : label;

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
