import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy/app/catalog/feature_domain.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_node.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Top-level menu enum
enum RouterMenu {
  dashboard.shell(
    title: FoxyDefaults.metadataMenuDashboardTitle,
    icon: HugeIcons.strokeRoundedLayoutDashboard,
  ),
  integrityCheck.shell(
    title: FoxyDefaults.metadataMenuIntegrityCheckTitle,
    icon: HugeIcons.strokeRoundedPulse01,
  ),
  agent.shell(
    title: FoxyDefaults.metadataMenuAgentTitle,
    icon: HugeIcons.strokeRoundedAiSparkles,
  ),
  creatureTemplate.module(
    title: FoxyDefaults.metadataMenuCreatureTemplateTitle,
    description: FoxyDefaults.metadataMenuCreatureTemplateDescription,
    icon: HugeIcons.strokeRoundedPawPrint,
    domain: FeatureDomain.creature,
  ),
  creature.module(
    title: FoxyDefaults.metadataMenuCreatureTitle,
    description: FoxyDefaults.metadataMenuCreatureDescription,
    icon: HugeIcons.strokeRoundedCrosshair,
    domain: FeatureDomain.creature,
  ),
  itemTemplate.module(
    title: FoxyDefaults.metadataMenuItemTemplateTitle,
    legacyTitle: '物品',
    description: FoxyDefaults.metadataMenuItemTemplateDescription,
    icon: HugeIcons.strokeRoundedSwords,
    domain: FeatureDomain.item,
  ),
  questTemplate.module(
    title: FoxyDefaults.metadataMenuQuestTemplateTitle,
    legacyTitle: '任务',
    description: FoxyDefaults.metadataMenuQuestTemplateDescription,
    icon: HugeIcons.strokeRoundedBadgeQuestionMark,
    domain: FeatureDomain.quest,
  ),
  gameObjectTemplate.module(
    title: FoxyDefaults.metadataMenuGameObjectTemplateTitle,
    description: FoxyDefaults.metadataMenuGameObjectTemplateDescription,
    icon: HugeIcons.strokeRoundedLocation01,
    domain: FeatureDomain.world,
  ),
  gameObject.module(
    title: FoxyDefaults.metadataMenuGameObjectTitle,
    description: FoxyDefaults.metadataMenuGameObjectDescription,
    icon: HugeIcons.strokeRoundedMapPinned,
    domain: FeatureDomain.world,
  ),
  gossipMenu.module(
    title: FoxyDefaults.metadataMenuGossipMenuTitle,
    description: FoxyDefaults.metadataMenuGossipMenuDescription,
    icon: HugeIcons.strokeRoundedMessageCircle,
    domain: FeatureDomain.dialogue,
  ),
  smartScript.module(
    title: FoxyDefaults.metadataMenuSmartScriptTitle,
    description: FoxyDefaults.metadataMenuSmartScriptDescription,
    icon: HugeIcons.strokeRoundedCode,
    domain: FeatureDomain.rule,
  ),
  spell.module(
    title: FoxyDefaults.metadataMenuSpellTitle,
    description: FoxyDefaults.metadataMenuSpellDescription,
    icon: HugeIcons.strokeRoundedShell,
    domain: FeatureDomain.spell,
  ),
  more.shell(
    title: FoxyDefaults.metadataMenuMoreTitle,
    icon: HugeIcons.strokeRoundedMoreHorizontal,
  ),
  setting.shell(
    title: FoxyDefaults.metadataMenuSettingTitle,
    icon: HugeIcons.strokeRoundedSettings02,
  ),
  referenceLootTemplate.module(
    title: FoxyDefaults.metadataMenuReferenceLootTemplateTitle,
    description: FoxyDefaults.metadataMenuReferenceLootTemplateDescription,
    icon: HugeIcons.strokeRoundedList,
    domain: FeatureDomain.loot,
  ),
  pageText.module(
    title: FoxyDefaults.metadataMenuPageTextTitle,
    description: FoxyDefaults.metadataMenuPageTextDescription,
    icon: HugeIcons.strokeRoundedBookOpen01,
    domain: FeatureDomain.dialogue,
  ),
  condition.module(
    title: FoxyDefaults.metadataMenuConditionTitle,
    description: FoxyDefaults.metadataMenuConditionDescription,
    icon: HugeIcons.strokeRoundedListFilter,
    domain: FeatureDomain.rule,
  ),
  playerCreateInfo.module(
    title: FoxyDefaults.metadataMenuPlayerCreateInfoTitle,
    description: FoxyDefaults.metadataMenuPlayerCreateInfoDescription,
    icon: HugeIcons.strokeRoundedUserPlus,
    domain: FeatureDomain.world,
  ),
  areaTable.module(
    title: FoxyDefaults.metadataMenuAreaTableTitle,
    description: FoxyDefaults.metadataMenuAreaTableDescription,
    icon: HugeIcons.strokeRoundedMap,
    domain: FeatureDomain.world,
  ),
  emoteText.module(
    title: FoxyDefaults.metadataMenuEmoteTextTitle,
    description: FoxyDefaults.metadataMenuEmoteTextDescription,
    icon: HugeIcons.strokeRoundedLaugh,
    domain: FeatureDomain.dialogue,
  ),
  questFactionReward.module(
    title: FoxyDefaults.metadataMenuQuestFactionRewardTitle,
    description: FoxyDefaults.metadataMenuQuestFactionRewardDescription,
    icon: HugeIcons.strokeRoundedTrophy,
    domain: FeatureDomain.quest,
  ),
  questSort.module(
    title: FoxyDefaults.metadataMenuQuestSortTitle,
    description: FoxyDefaults.metadataMenuQuestSortDescription,
    icon: HugeIcons.strokeRoundedArrowUpDown,
    domain: FeatureDomain.quest,
  ),
  questInfo.module(
    title: FoxyDefaults.metadataMenuQuestInfoTitle,
    description: FoxyDefaults.metadataMenuQuestInfoDescription,
    legacyDescription: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
    icon: HugeIcons.strokeRoundedInformationCircle,
    domain: FeatureDomain.quest,
  ),
  itemExtendedCost.module(
    title: FoxyDefaults.metadataMenuItemExtendedCostTitle,
    description: FoxyDefaults.metadataMenuItemExtendedCostDescription,
    icon: HugeIcons.strokeRoundedCoins01,
    domain: FeatureDomain.item,
  ),
  scalingStatDistribution.module(
    title: FoxyDefaults.metadataMenuScalingStatDistributionTitle,
    description: FoxyDefaults.metadataMenuScalingStatDistributionDescription,
    icon: HugeIcons.strokeRoundedTrendingUp,
    domain: FeatureDomain.item,
  ),
  spellItemEnchantment.module(
    title: FoxyDefaults.metadataMenuSpellItemEnchantmentTitle,
    description: FoxyDefaults.metadataMenuSpellItemEnchantmentDescription,
    icon: HugeIcons.strokeRoundedWand,
    domain: FeatureDomain.spell,
  ),
  gemProperty.module(
    title: FoxyDefaults.metadataMenuGemPropertyTitle,
    description: FoxyDefaults.metadataMenuGemPropertyDescription,
    icon: HugeIcons.strokeRoundedGem,
    domain: FeatureDomain.item,
  ),
  glyphProperty.module(
    title: FoxyDefaults.metadataMenuGlyphPropertyTitle,
    description: FoxyDefaults.metadataMenuGlyphPropertyDescription,
    icon: HugeIcons.strokeRoundedTriangle,
    domain: FeatureDomain.item,
  ),
  talent.module(
    title: FoxyDefaults.metadataMenuTalentTitle,
    description: FoxyDefaults.metadataMenuTalentDescription,
    icon: HugeIcons.strokeRoundedSparkles,
    domain: FeatureDomain.spell,
  ),
  skillLine.module(
    title: FoxyDefaults.metadataMenuSkillLineTitle,
    description: FoxyDefaults.metadataMenuSkillLineDescription,
    icon: HugeIcons.strokeRoundedHammer,
    domain: FeatureDomain.spell,
  ),
  currencyType.module(
    title: FoxyDefaults.metadataMenuCurrencyTypeTitle,
    description: FoxyDefaults.metadataMenuCurrencyTypeDescription,
    icon: HugeIcons.strokeRoundedBanknote,
    domain: FeatureDomain.item,
  ),
  scalingStatValue.module(
    title: FoxyDefaults.metadataMenuScalingStatValueTitle,
    description: FoxyDefaults.metadataMenuScalingStatValueDescription,
    icon: HugeIcons.strokeRoundedRuler,
    domain: FeatureDomain.item,
  ),
  itemSet.module(
    title: FoxyDefaults.metadataMenuItemSetTitle,
    description: FoxyDefaults.metadataMenuItemSetDescription,
    icon: HugeIcons.strokeRoundedLayers01,
    domain: FeatureDomain.item,
  ),
  achievement.module(
    title: FoxyDefaults.metadataMenuAchievementTitle,
    description: FoxyDefaults.metadataMenuAchievementDescription,
    icon: HugeIcons.strokeRoundedMedal01,
    domain: FeatureDomain.world,
  ),
  trainer.module(
    title: FoxyDefaults.metadataMenuTrainerTitle,
    description: FoxyDefaults.metadataMenuTrainerDescription,
    icon: HugeIcons.strokeRoundedGraduationCap,
    domain: FeatureDomain.creature,
  ),
  spellGroup.module(
    title: FoxyDefaults.metadataMenuSpellGroupTitle,
    legacyTitle: '法术组',
    description: FoxyDefaults.metadataMenuSpellGroupDescription,
    icon: HugeIcons.strokeRoundedBoxes,
    domain: FeatureDomain.spell,
  ),
  disenchantLootTemplate.module(
    title: FoxyDefaults.metadataMenuDisenchantLootTemplateTitle,
    description: FoxyDefaults.metadataMenuDisenchantLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFlame,
    domain: FeatureDomain.loot,
  ),
  itemEnchantmentTemplate.module(
    title: FoxyDefaults.metadataMenuItemEnchantmentTemplateTitle,
    legacyTitle: '随机附魔',
    description: FoxyDefaults.metadataMenuItemEnchantmentTemplateDescription,
    icon: HugeIcons.strokeRoundedWandSparkles,
    domain: FeatureDomain.item,
  ),
  npcText.module(
    title: FoxyDefaults.metadataMenuNpcTextTitle,
    description: FoxyDefaults.metadataMenuNpcTextDescription,
    icon: HugeIcons.strokeRoundedMessageSquareText,
    domain: FeatureDomain.dialogue,
  ),
  broadcastText.module(
    title: FoxyDefaults.metadataMenuBroadcastTextTitle,
    description: FoxyDefaults.metadataMenuBroadcastTextDescription,
    icon: HugeIcons.strokeRoundedMegaphone01,
    domain: FeatureDomain.dialogue,
  ),
  creatureText.module(
    title: FoxyDefaults.metadataMenuCreatureTextTitle,
    description: FoxyDefaults.metadataMenuCreatureTextDescription,
    icon: HugeIcons.strokeRoundedMessagesSquare,
    domain: FeatureDomain.creature,
  ),
  itemRandomProperties.module(
    title: FoxyDefaults.metadataMenuItemRandomPropertiesTitle,
    description: FoxyDefaults.metadataMenuItemRandomPropertiesDescription,
    icon: HugeIcons.strokeRoundedShuffle,
    domain: FeatureDomain.item,
  ),
  itemRandomSuffix.module(
    title: FoxyDefaults.metadataMenuItemRandomSuffixTitle,
    description: FoxyDefaults.metadataMenuItemRandomSuffixDescription,
    icon: HugeIcons.strokeRoundedTag01,
    domain: FeatureDomain.item,
  ),
  itemDisplayInfo.module(
    title: FoxyDefaults.metadataMenuItemDisplayInfoTitle,
    description: FoxyDefaults.metadataMenuItemDisplayInfoDescription,
    icon: HugeIcons.strokeRoundedShirt01,
    domain: FeatureDomain.item,
  ),
  disable.module(
    title: FoxyDefaults.metadataMenuDisableTitle,
    description: FoxyDefaults.metadataMenuDisableDescription,
    icon: HugeIcons.strokeRoundedBan,
    domain: FeatureDomain.rule,
  ),
  instanceTemplate.module(
    title: FoxyDefaults.metadataMenuInstanceTemplateTitle,
    description: FoxyDefaults.metadataMenuInstanceTemplateDescription,
    icon: HugeIcons.strokeRoundedCastle,
    domain: FeatureDomain.world,
  ),
  dungeonAccessTemplate.module(
    title: FoxyDefaults.metadataMenuDungeonAccessTemplateTitle,
    description: FoxyDefaults.metadataMenuDungeonAccessTemplateDescription,
    icon: HugeIcons.strokeRoundedKeyRound,
    domain: FeatureDomain.world,
  ),
  areaTrigger.module(
    title: FoxyDefaults.metadataMenuAreaTriggerTitle,
    description: FoxyDefaults.metadataMenuAreaTriggerDescription,
    icon: HugeIcons.strokeRoundedScan,
    domain: FeatureDomain.world,
  ),
  gameTele.module(
    title: FoxyDefaults.metadataMenuGameTeleTitle,
    description: FoxyDefaults.metadataMenuGameTeleDescription,
    icon: HugeIcons.strokeRoundedCompass,
    domain: FeatureDomain.world,
  ),
  fishingLootTemplate.module(
    title: FoxyDefaults.metadataMenuFishingLootTemplateTitle,
    description: FoxyDefaults.metadataMenuFishingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFish,
    domain: FeatureDomain.loot,
  ),
  mailLootTemplate.module(
    title: FoxyDefaults.metadataMenuMailLootTemplateTitle,
    description: FoxyDefaults.metadataMenuMailLootTemplateDescription,
    icon: HugeIcons.strokeRoundedMail01,
    domain: FeatureDomain.loot,
  ),
  dbcFaction.module(
    title: FoxyDefaults.metadataMenuDbcFactionTitle,
    description: FoxyDefaults.metadataMenuDbcFactionDescription,
    icon: HugeIcons.strokeRoundedFlag01,
    domain: FeatureDomain.world,
  ),
  dbcFactionTemplate.module(
    title: FoxyDefaults.metadataMenuDbcFactionTemplateTitle,
    description: FoxyDefaults.metadataMenuDbcFactionTemplateDescription,
    icon: HugeIcons.strokeRoundedShield01,
    domain: FeatureDomain.world,
  ),
  waypointData.module(
    title: FoxyDefaults.metadataMenuWaypointDataTitle,
    description: FoxyDefaults.metadataMenuWaypointDataDescription,
    icon: HugeIcons.strokeRoundedRoute01,
    domain: FeatureDomain.creature,
  ),
  poolTemplate.module(
    title: FoxyDefaults.metadataMenuPoolTemplateTitle,
    description: FoxyDefaults.metadataMenuPoolTemplateDescription,
    icon: HugeIcons.strokeRoundedNetwork,
    domain: FeatureDomain.world,
  ),
  holiday.module(
    title: FoxyDefaults.metadataMenuHolidayTitle,
    description: FoxyDefaults.metadataMenuHolidayDescription,
    icon: HugeIcons.strokeRoundedCalendar01,
    domain: FeatureDomain.world,
  ),
  gameEvent.module(
    title: FoxyDefaults.metadataMenuGameEventTitle,
    description: FoxyDefaults.metadataMenuGameEventDescription,
    icon: HugeIcons.strokeRoundedCalendarClock,
    domain: FeatureDomain.world,
  ),
  npcVendor.module(
    title: FoxyDefaults.metadataMenuNpcVendorTitle,
    description: FoxyDefaults.metadataMenuNpcVendorDescription,
    icon: HugeIcons.strokeRoundedStore01,
    domain: FeatureDomain.creature,
  ),
  gossipMenuOption.module(
    title: FoxyDefaults.metadataMenuGossipMenuOptionTitle,
    description: FoxyDefaults.metadataMenuGossipMenuOptionDescription,
    icon: HugeIcons.strokeRoundedMessageSquarePlus,
    domain: FeatureDomain.dialogue,
  ),
  creatureLootTemplate.module(
    title: FoxyDefaults.metadataMenuCreatureLootTemplateTitle,
    legacyTitle: '击杀掉落',
    description: FoxyDefaults.metadataMenuCreatureLootTemplateDescription,
    icon: HugeIcons.strokeRoundedSkull,
    domain: FeatureDomain.loot,
  ),
  pickpocketingLootTemplate.module(
    title: FoxyDefaults.metadataMenuPickpocketingLootTemplateTitle,
    description: FoxyDefaults.metadataMenuPickpocketingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedHandCoins,
    domain: FeatureDomain.loot,
  ),
  skinningLootTemplate.module(
    title: FoxyDefaults.metadataMenuSkinningLootTemplateTitle,
    description: FoxyDefaults.metadataMenuSkinningLootTemplateDescription,
    icon: HugeIcons.strokeRoundedScissors,
    domain: FeatureDomain.loot,
  ),
  gameObjectLootTemplate.module(
    title: FoxyDefaults.metadataMenuGameObjectLootTemplateTitle,
    legacyTitle: '物体掉落',
    description: FoxyDefaults.metadataMenuGameObjectLootTemplateDescription,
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

  String get detailLabel => detailTitle(FoxyTexts.chinese);
  String get label => listTitle(FoxyTexts.chinese);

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

  String detailTitle(FoxyTexts texts) =>
      texts.navigation.details(FoxyTexts.metadataMessage(title));

  String listTitle(FoxyTexts texts) => domain == null
      ? texts.metadata(title)
      : texts.navigation.list(FoxyTexts.metadataMessage(title));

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
