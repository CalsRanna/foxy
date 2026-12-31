import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy/app/catalog/feature_domain.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_node.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Top-level menu enum
enum RouterMenu {
  dashboard.shell(
    title: FoxyMetadataMenuMessages.dashboardTitle,
    icon: HugeIcons.strokeRoundedLayoutDashboard,
  ),
  integrityCheck.shell(
    title: FoxyMetadataMenuMessages.integrityCheckTitle,
    icon: HugeIcons.strokeRoundedPulse01,
  ),
  agent.shell(
    title: FoxyMetadataMenuMessages.agentTitle,
    icon: HugeIcons.strokeRoundedAiSparkles,
  ),
  creatureTemplate.module(
    title: FoxyMetadataMenuMessages.creatureTemplateTitle,
    description: FoxyMetadataMenuMessages.creatureTemplateDescription,
    icon: HugeIcons.strokeRoundedPawPrint,
    domain: FeatureDomain.creature,
  ),
  creature.module(
    title: FoxyMetadataMenuMessages.creatureTitle,
    description: FoxyMetadataMenuMessages.creatureDescription,
    icon: HugeIcons.strokeRoundedCrosshair,
    domain: FeatureDomain.creature,
  ),
  itemTemplate.module(
    title: FoxyMetadataMenuMessages.itemTemplateTitle,
    legacyTitle: '物品',
    description: FoxyMetadataMenuMessages.itemTemplateDescription,
    icon: HugeIcons.strokeRoundedSwords,
    domain: FeatureDomain.item,
  ),
  questTemplate.module(
    title: FoxyMetadataMenuMessages.questTemplateTitle,
    legacyTitle: '任务',
    description: FoxyMetadataMenuMessages.questTemplateDescription,
    icon: HugeIcons.strokeRoundedBadgeQuestionMark,
    domain: FeatureDomain.quest,
  ),
  gameObjectTemplate.module(
    title: FoxyMetadataMenuMessages.gameObjectTemplateTitle,
    description: FoxyMetadataMenuMessages.gameObjectTemplateDescription,
    icon: HugeIcons.strokeRoundedLocation01,
    domain: FeatureDomain.world,
  ),
  gameObject.module(
    title: FoxyMetadataMenuMessages.gameObjectTitle,
    description: FoxyMetadataMenuMessages.gameObjectDescription,
    icon: HugeIcons.strokeRoundedMapPinned,
    domain: FeatureDomain.world,
  ),
  gossipMenu.module(
    title: FoxyMetadataMenuMessages.gossipMenuTitle,
    description: FoxyMetadataMenuMessages.gossipMenuDescription,
    icon: HugeIcons.strokeRoundedMessageCircle,
    domain: FeatureDomain.dialogue,
  ),
  smartScript.module(
    title: FoxyMetadataMenuMessages.smartScriptTitle,
    description: FoxyMetadataMenuMessages.smartScriptDescription,
    icon: HugeIcons.strokeRoundedCode,
    domain: FeatureDomain.rule,
  ),
  spell.module(
    title: FoxyMetadataMenuMessages.spellTitle,
    description: FoxyMetadataMenuMessages.spellDescription,
    icon: HugeIcons.strokeRoundedShell,
    domain: FeatureDomain.spell,
  ),
  more.shell(
    title: FoxyMetadataMenuMessages.moreTitle,
    icon: HugeIcons.strokeRoundedMoreHorizontal,
  ),
  setting.shell(
    title: FoxyMetadataMenuMessages.settingTitle,
    icon: HugeIcons.strokeRoundedSettings02,
  ),
  referenceLootTemplate.module(
    title: FoxyMetadataMenuMessages.referenceLootTemplateTitle,
    description: FoxyMetadataMenuMessages.referenceLootTemplateDescription,
    icon: HugeIcons.strokeRoundedList,
    domain: FeatureDomain.loot,
  ),
  pageText.module(
    title: FoxyMetadataMenuMessages.pageTextTitle,
    description: FoxyMetadataMenuMessages.pageTextDescription,
    icon: HugeIcons.strokeRoundedBookOpen01,
    domain: FeatureDomain.dialogue,
  ),
  condition.module(
    title: FoxyMetadataMenuMessages.conditionTitle,
    description: FoxyMetadataMenuMessages.conditionDescription,
    icon: HugeIcons.strokeRoundedListFilter,
    domain: FeatureDomain.rule,
  ),
  playerCreateInfo.module(
    title: FoxyMetadataMenuMessages.playerCreateInfoTitle,
    description: FoxyMetadataMenuMessages.playerCreateInfoDescription,
    icon: HugeIcons.strokeRoundedUserPlus,
    domain: FeatureDomain.world,
  ),
  areaTable.module(
    title: FoxyMetadataMenuMessages.areaTableTitle,
    description: FoxyMetadataMenuMessages.areaTableDescription,
    icon: HugeIcons.strokeRoundedMap,
    domain: FeatureDomain.world,
  ),
  emoteText.module(
    title: FoxyMetadataMenuMessages.emoteTextTitle,
    description: FoxyMetadataMenuMessages.emoteTextDescription,
    icon: HugeIcons.strokeRoundedLaugh,
    domain: FeatureDomain.dialogue,
  ),
  questFactionReward.module(
    title: FoxyMetadataMenuMessages.questFactionRewardTitle,
    description: FoxyMetadataMenuMessages.questFactionRewardDescription,
    icon: HugeIcons.strokeRoundedTrophy,
    domain: FeatureDomain.quest,
  ),
  questSort.module(
    title: FoxyMetadataMenuMessages.questSortTitle,
    description: FoxyMetadataMenuMessages.questSortDescription,
    icon: HugeIcons.strokeRoundedArrowUpDown,
    domain: FeatureDomain.quest,
  ),
  questInfo.module(
    title: FoxyMetadataMenuMessages.questInfoTitle,
    description: FoxyMetadataMenuMessages.questInfoDescription,
    legacyDescription: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
    icon: HugeIcons.strokeRoundedInformationCircle,
    domain: FeatureDomain.quest,
  ),
  itemExtendedCost.module(
    title: FoxyMetadataMenuMessages.itemExtendedCostTitle,
    description: FoxyMetadataMenuMessages.itemExtendedCostDescription,
    icon: HugeIcons.strokeRoundedCoins01,
    domain: FeatureDomain.item,
  ),
  scalingStatDistribution.module(
    title: FoxyMetadataMenuMessages.scalingStatDistributionTitle,
    description: FoxyMetadataMenuMessages.scalingStatDistributionDescription,
    icon: HugeIcons.strokeRoundedTrendingUp,
    domain: FeatureDomain.item,
  ),
  spellItemEnchantment.module(
    title: FoxyMetadataMenuMessages.spellItemEnchantmentTitle,
    description: FoxyMetadataMenuMessages.spellItemEnchantmentDescription,
    icon: HugeIcons.strokeRoundedWand,
    domain: FeatureDomain.spell,
  ),
  gemProperty.module(
    title: FoxyMetadataMenuMessages.gemPropertyTitle,
    description: FoxyMetadataMenuMessages.gemPropertyDescription,
    icon: HugeIcons.strokeRoundedGem,
    domain: FeatureDomain.item,
  ),
  glyphProperty.module(
    title: FoxyMetadataMenuMessages.glyphPropertyTitle,
    description: FoxyMetadataMenuMessages.glyphPropertyDescription,
    icon: HugeIcons.strokeRoundedTriangle,
    domain: FeatureDomain.item,
  ),
  talent.module(
    title: FoxyMetadataMenuMessages.talentTitle,
    description: FoxyMetadataMenuMessages.talentDescription,
    icon: HugeIcons.strokeRoundedSparkles,
    domain: FeatureDomain.spell,
  ),
  skillLine.module(
    title: FoxyMetadataMenuMessages.skillLineTitle,
    description: FoxyMetadataMenuMessages.skillLineDescription,
    icon: HugeIcons.strokeRoundedHammer,
    domain: FeatureDomain.spell,
  ),
  currencyType.module(
    title: FoxyMetadataMenuMessages.currencyTypeTitle,
    description: FoxyMetadataMenuMessages.currencyTypeDescription,
    icon: HugeIcons.strokeRoundedBanknote,
    domain: FeatureDomain.item,
  ),
  scalingStatValue.module(
    title: FoxyMetadataMenuMessages.scalingStatValueTitle,
    description: FoxyMetadataMenuMessages.scalingStatValueDescription,
    icon: HugeIcons.strokeRoundedRuler,
    domain: FeatureDomain.item,
  ),
  itemSet.module(
    title: FoxyMetadataMenuMessages.itemSetTitle,
    description: FoxyMetadataMenuMessages.itemSetDescription,
    icon: HugeIcons.strokeRoundedLayers01,
    domain: FeatureDomain.item,
  ),
  achievement.module(
    title: FoxyMetadataMenuMessages.achievementTitle,
    description: FoxyMetadataMenuMessages.achievementDescription,
    icon: HugeIcons.strokeRoundedMedal01,
    domain: FeatureDomain.world,
  ),
  trainer.module(
    title: FoxyMetadataMenuMessages.trainerTitle,
    description: FoxyMetadataMenuMessages.trainerDescription,
    icon: HugeIcons.strokeRoundedGraduationCap,
    domain: FeatureDomain.creature,
  ),
  spellGroup.module(
    title: FoxyMetadataMenuMessages.spellGroupTitle,
    legacyTitle: '法术组',
    description: FoxyMetadataMenuMessages.spellGroupDescription,
    icon: HugeIcons.strokeRoundedBoxes,
    domain: FeatureDomain.spell,
  ),
  disenchantLootTemplate.module(
    title: FoxyMetadataMenuMessages.disenchantLootTemplateTitle,
    description: FoxyMetadataMenuMessages.disenchantLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFlame,
    domain: FeatureDomain.loot,
  ),
  itemEnchantmentTemplate.module(
    title: FoxyMetadataMenuMessages.itemEnchantmentTemplateTitle,
    legacyTitle: '随机附魔',
    description: FoxyMetadataMenuMessages.itemEnchantmentTemplateDescription,
    icon: HugeIcons.strokeRoundedWandSparkles,
    domain: FeatureDomain.item,
  ),
  npcText.module(
    title: FoxyMetadataMenuMessages.npcTextTitle,
    description: FoxyMetadataMenuMessages.npcTextDescription,
    icon: HugeIcons.strokeRoundedMessageSquareText,
    domain: FeatureDomain.dialogue,
  ),
  broadcastText.module(
    title: FoxyMetadataMenuMessages.broadcastTextTitle,
    description: FoxyMetadataMenuMessages.broadcastTextDescription,
    icon: HugeIcons.strokeRoundedMegaphone01,
    domain: FeatureDomain.dialogue,
  ),
  creatureText.module(
    title: FoxyMetadataMenuMessages.creatureTextTitle,
    description: FoxyMetadataMenuMessages.creatureTextDescription,
    icon: HugeIcons.strokeRoundedMessagesSquare,
    domain: FeatureDomain.creature,
  ),
  itemRandomProperties.module(
    title: FoxyMetadataMenuMessages.itemRandomPropertiesTitle,
    description: FoxyMetadataMenuMessages.itemRandomPropertiesDescription,
    icon: HugeIcons.strokeRoundedShuffle,
    domain: FeatureDomain.item,
  ),
  itemRandomSuffix.module(
    title: FoxyMetadataMenuMessages.itemRandomSuffixTitle,
    description: FoxyMetadataMenuMessages.itemRandomSuffixDescription,
    icon: HugeIcons.strokeRoundedTag01,
    domain: FeatureDomain.item,
  ),
  itemDisplayInfo.module(
    title: FoxyMetadataMenuMessages.itemDisplayInfoTitle,
    description: FoxyMetadataMenuMessages.itemDisplayInfoDescription,
    icon: HugeIcons.strokeRoundedShirt01,
    domain: FeatureDomain.item,
  ),
  disable.module(
    title: FoxyMetadataMenuMessages.disableTitle,
    description: FoxyMetadataMenuMessages.disableDescription,
    icon: HugeIcons.strokeRoundedBan,
    domain: FeatureDomain.rule,
  ),
  instanceTemplate.module(
    title: FoxyMetadataMenuMessages.instanceTemplateTitle,
    description: FoxyMetadataMenuMessages.instanceTemplateDescription,
    icon: HugeIcons.strokeRoundedCastle,
    domain: FeatureDomain.world,
  ),
  dungeonAccessTemplate.module(
    title: FoxyMetadataMenuMessages.dungeonAccessTemplateTitle,
    description: FoxyMetadataMenuMessages.dungeonAccessTemplateDescription,
    icon: HugeIcons.strokeRoundedKeyRound,
    domain: FeatureDomain.world,
  ),
  areaTrigger.module(
    title: FoxyMetadataMenuMessages.areaTriggerTitle,
    description: FoxyMetadataMenuMessages.areaTriggerDescription,
    icon: HugeIcons.strokeRoundedScan,
    domain: FeatureDomain.world,
  ),
  gameTele.module(
    title: FoxyMetadataMenuMessages.gameTeleTitle,
    description: FoxyMetadataMenuMessages.gameTeleDescription,
    icon: HugeIcons.strokeRoundedCompass,
    domain: FeatureDomain.world,
  ),
  fishingLootTemplate.module(
    title: FoxyMetadataMenuMessages.fishingLootTemplateTitle,
    description: FoxyMetadataMenuMessages.fishingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFish,
    domain: FeatureDomain.loot,
  ),
  mailLootTemplate.module(
    title: FoxyMetadataMenuMessages.mailLootTemplateTitle,
    description: FoxyMetadataMenuMessages.mailLootTemplateDescription,
    icon: HugeIcons.strokeRoundedMail01,
    domain: FeatureDomain.loot,
  ),
  dbcFaction.module(
    title: FoxyMetadataMenuMessages.dbcFactionTitle,
    description: FoxyMetadataMenuMessages.dbcFactionDescription,
    icon: HugeIcons.strokeRoundedFlag01,
    domain: FeatureDomain.world,
  ),
  dbcFactionTemplate.module(
    title: FoxyMetadataMenuMessages.dbcFactionTemplateTitle,
    description: FoxyMetadataMenuMessages.dbcFactionTemplateDescription,
    icon: HugeIcons.strokeRoundedShield01,
    domain: FeatureDomain.world,
  ),
  waypointData.module(
    title: FoxyMetadataMenuMessages.waypointDataTitle,
    description: FoxyMetadataMenuMessages.waypointDataDescription,
    icon: HugeIcons.strokeRoundedRoute01,
    domain: FeatureDomain.creature,
  ),
  poolTemplate.module(
    title: FoxyMetadataMenuMessages.poolTemplateTitle,
    description: FoxyMetadataMenuMessages.poolTemplateDescription,
    icon: HugeIcons.strokeRoundedNetwork,
    domain: FeatureDomain.world,
  ),
  holiday.module(
    title: FoxyMetadataMenuMessages.holidayTitle,
    description: FoxyMetadataMenuMessages.holidayDescription,
    icon: HugeIcons.strokeRoundedCalendar01,
    domain: FeatureDomain.world,
  ),
  gameEvent.module(
    title: FoxyMetadataMenuMessages.gameEventTitle,
    description: FoxyMetadataMenuMessages.gameEventDescription,
    icon: HugeIcons.strokeRoundedCalendarClock,
    domain: FeatureDomain.world,
  ),
  npcVendor.module(
    title: FoxyMetadataMenuMessages.npcVendorTitle,
    description: FoxyMetadataMenuMessages.npcVendorDescription,
    icon: HugeIcons.strokeRoundedStore01,
    domain: FeatureDomain.creature,
  ),
  gossipMenuOption.module(
    title: FoxyMetadataMenuMessages.gossipMenuOptionTitle,
    description: FoxyMetadataMenuMessages.gossipMenuOptionDescription,
    icon: HugeIcons.strokeRoundedMessageSquarePlus,
    domain: FeatureDomain.dialogue,
  ),
  creatureLootTemplate.module(
    title: FoxyMetadataMenuMessages.creatureLootTemplateTitle,
    legacyTitle: '击杀掉落',
    description: FoxyMetadataMenuMessages.creatureLootTemplateDescription,
    icon: HugeIcons.strokeRoundedSkull,
    domain: FeatureDomain.loot,
  ),
  pickpocketingLootTemplate.module(
    title: FoxyMetadataMenuMessages.pickpocketingLootTemplateTitle,
    description: FoxyMetadataMenuMessages.pickpocketingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedHandCoins,
    domain: FeatureDomain.loot,
  ),
  skinningLootTemplate.module(
    title: FoxyMetadataMenuMessages.skinningLootTemplateTitle,
    description: FoxyMetadataMenuMessages.skinningLootTemplateDescription,
    icon: HugeIcons.strokeRoundedScissors,
    domain: FeatureDomain.loot,
  ),
  gameObjectLootTemplate.module(
    title: FoxyMetadataMenuMessages.gameObjectLootTemplateTitle,
    legacyTitle: '物体掉落',
    description: FoxyMetadataMenuMessages.gameObjectLootTemplateDescription,
    icon: HugeIcons.strokeRoundedPackageOpen,
    domain: FeatureDomain.loot,
  );

  static final modules = List<RouterMenu>.unmodifiable(
    values.where((menu) => menu.domain != null),
  );

  final FoxyMessage title;
  final FoxyMessage description;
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
    : description = const FoxyMessage.literal(''),
      domain = null,
      legacyTitle = null,
      legacyDescription = null;

  FoxyFeatureModule get catalog => FoxyFeatureCatalog.modules[name]!;

  String get category =>
      primaryTable.startsWith('foxy.dbc_') ? 'dbc' : 'database';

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

  String detailTitle(FoxyTexts texts) => texts.navigation.details(title);

  String listTitle(FoxyTexts texts) =>
      domain == null ? texts.resolve(title) : texts.navigation.list(title);

  /// Creates a navigation node
  RouterNode toNode() {
    return RouterNode(menu: this, route: route);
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
