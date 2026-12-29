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
    title: FoxyMsg.metadataMenuDashboardTitle,
    icon: HugeIcons.strokeRoundedLayoutDashboard,
  ),
  integrityCheck.shell(
    title: FoxyMsg.metadataMenuIntegrityCheckTitle,
    icon: HugeIcons.strokeRoundedPulse01,
  ),
  agent.shell(
    title: FoxyMsg.metadataMenuAgentTitle,
    icon: HugeIcons.strokeRoundedAiSparkles,
  ),
  creatureTemplate.module(
    title: FoxyMsg.metadataMenuCreatureTemplateTitle,
    description: FoxyMsg.metadataMenuCreatureTemplateDescription,
    icon: HugeIcons.strokeRoundedPawPrint,
    domain: FeatureDomain.creature,
  ),
  creature.module(
    title: FoxyMsg.metadataMenuCreatureTitle,
    description: FoxyMsg.metadataMenuCreatureDescription,
    icon: HugeIcons.strokeRoundedCrosshair,
    domain: FeatureDomain.creature,
  ),
  itemTemplate.module(
    title: FoxyMsg.metadataMenuItemTemplateTitle,
    legacyTitle: '物品',
    description: FoxyMsg.metadataMenuItemTemplateDescription,
    icon: HugeIcons.strokeRoundedSwords,
    domain: FeatureDomain.item,
  ),
  questTemplate.module(
    title: FoxyMsg.metadataMenuQuestTemplateTitle,
    legacyTitle: '任务',
    description: FoxyMsg.metadataMenuQuestTemplateDescription,
    icon: HugeIcons.strokeRoundedBadgeQuestionMark,
    domain: FeatureDomain.quest,
  ),
  gameObjectTemplate.module(
    title: FoxyMsg.metadataMenuGameObjectTemplateTitle,
    description: FoxyMsg.metadataMenuGameObjectTemplateDescription,
    icon: HugeIcons.strokeRoundedLocation01,
    domain: FeatureDomain.world,
  ),
  gameObject.module(
    title: FoxyMsg.metadataMenuGameObjectTitle,
    description: FoxyMsg.metadataMenuGameObjectDescription,
    icon: HugeIcons.strokeRoundedMapPinned,
    domain: FeatureDomain.world,
  ),
  gossipMenu.module(
    title: FoxyMsg.metadataMenuGossipMenuTitle,
    description: FoxyMsg.metadataMenuGossipMenuDescription,
    icon: HugeIcons.strokeRoundedMessageCircle,
    domain: FeatureDomain.dialogue,
  ),
  smartScript.module(
    title: FoxyMsg.metadataMenuSmartScriptTitle,
    description: FoxyMsg.metadataMenuSmartScriptDescription,
    icon: HugeIcons.strokeRoundedCode,
    domain: FeatureDomain.rule,
  ),
  spell.module(
    title: FoxyMsg.metadataMenuSpellTitle,
    description: FoxyMsg.metadataMenuSpellDescription,
    icon: HugeIcons.strokeRoundedShell,
    domain: FeatureDomain.spell,
  ),
  more.shell(
    title: FoxyMsg.metadataMenuMoreTitle,
    icon: HugeIcons.strokeRoundedMoreHorizontal,
  ),
  setting.shell(
    title: FoxyMsg.metadataMenuSettingTitle,
    icon: HugeIcons.strokeRoundedSettings02,
  ),
  referenceLootTemplate.module(
    title: FoxyMsg.metadataMenuReferenceLootTemplateTitle,
    description: FoxyMsg.metadataMenuReferenceLootTemplateDescription,
    icon: HugeIcons.strokeRoundedList,
    domain: FeatureDomain.loot,
  ),
  pageText.module(
    title: FoxyMsg.metadataMenuPageTextTitle,
    description: FoxyMsg.metadataMenuPageTextDescription,
    icon: HugeIcons.strokeRoundedBookOpen01,
    domain: FeatureDomain.dialogue,
  ),
  condition.module(
    title: FoxyMsg.metadataMenuConditionTitle,
    description: FoxyMsg.metadataMenuConditionDescription,
    icon: HugeIcons.strokeRoundedListFilter,
    domain: FeatureDomain.rule,
  ),
  playerCreateInfo.module(
    title: FoxyMsg.metadataMenuPlayerCreateInfoTitle,
    description: FoxyMsg.metadataMenuPlayerCreateInfoDescription,
    icon: HugeIcons.strokeRoundedUserPlus,
    domain: FeatureDomain.world,
  ),
  areaTable.module(
    title: FoxyMsg.metadataMenuAreaTableTitle,
    description: FoxyMsg.metadataMenuAreaTableDescription,
    icon: HugeIcons.strokeRoundedMap,
    domain: FeatureDomain.world,
  ),
  emoteText.module(
    title: FoxyMsg.metadataMenuEmoteTextTitle,
    description: FoxyMsg.metadataMenuEmoteTextDescription,
    icon: HugeIcons.strokeRoundedLaugh,
    domain: FeatureDomain.dialogue,
  ),
  questFactionReward.module(
    title: FoxyMsg.metadataMenuQuestFactionRewardTitle,
    description: FoxyMsg.metadataMenuQuestFactionRewardDescription,
    icon: HugeIcons.strokeRoundedTrophy,
    domain: FeatureDomain.quest,
  ),
  questSort.module(
    title: FoxyMsg.metadataMenuQuestSortTitle,
    description: FoxyMsg.metadataMenuQuestSortDescription,
    icon: HugeIcons.strokeRoundedArrowUpDown,
    domain: FeatureDomain.quest,
  ),
  questInfo.module(
    title: FoxyMsg.metadataMenuQuestInfoTitle,
    description: FoxyMsg.metadataMenuQuestInfoDescription,
    legacyDescription: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
    icon: HugeIcons.strokeRoundedInformationCircle,
    domain: FeatureDomain.quest,
  ),
  itemExtendedCost.module(
    title: FoxyMsg.metadataMenuItemExtendedCostTitle,
    description: FoxyMsg.metadataMenuItemExtendedCostDescription,
    icon: HugeIcons.strokeRoundedCoins01,
    domain: FeatureDomain.item,
  ),
  scalingStatDistribution.module(
    title: FoxyMsg.metadataMenuScalingStatDistributionTitle,
    description: FoxyMsg.metadataMenuScalingStatDistributionDescription,
    icon: HugeIcons.strokeRoundedTrendingUp,
    domain: FeatureDomain.item,
  ),
  spellItemEnchantment.module(
    title: FoxyMsg.metadataMenuSpellItemEnchantmentTitle,
    description: FoxyMsg.metadataMenuSpellItemEnchantmentDescription,
    icon: HugeIcons.strokeRoundedWand,
    domain: FeatureDomain.spell,
  ),
  gemProperty.module(
    title: FoxyMsg.metadataMenuGemPropertyTitle,
    description: FoxyMsg.metadataMenuGemPropertyDescription,
    icon: HugeIcons.strokeRoundedGem,
    domain: FeatureDomain.item,
  ),
  glyphProperty.module(
    title: FoxyMsg.metadataMenuGlyphPropertyTitle,
    description: FoxyMsg.metadataMenuGlyphPropertyDescription,
    icon: HugeIcons.strokeRoundedTriangle,
    domain: FeatureDomain.item,
  ),
  talent.module(
    title: FoxyMsg.metadataMenuTalentTitle,
    description: FoxyMsg.metadataMenuTalentDescription,
    icon: HugeIcons.strokeRoundedSparkles,
    domain: FeatureDomain.spell,
  ),
  skillLine.module(
    title: FoxyMsg.metadataMenuSkillLineTitle,
    description: FoxyMsg.metadataMenuSkillLineDescription,
    icon: HugeIcons.strokeRoundedHammer,
    domain: FeatureDomain.spell,
  ),
  currencyType.module(
    title: FoxyMsg.metadataMenuCurrencyTypeTitle,
    description: FoxyMsg.metadataMenuCurrencyTypeDescription,
    icon: HugeIcons.strokeRoundedBanknote,
    domain: FeatureDomain.item,
  ),
  scalingStatValue.module(
    title: FoxyMsg.metadataMenuScalingStatValueTitle,
    description: FoxyMsg.metadataMenuScalingStatValueDescription,
    icon: HugeIcons.strokeRoundedRuler,
    domain: FeatureDomain.item,
  ),
  itemSet.module(
    title: FoxyMsg.metadataMenuItemSetTitle,
    description: FoxyMsg.metadataMenuItemSetDescription,
    icon: HugeIcons.strokeRoundedLayers01,
    domain: FeatureDomain.item,
  ),
  achievement.module(
    title: FoxyMsg.metadataMenuAchievementTitle,
    description: FoxyMsg.metadataMenuAchievementDescription,
    icon: HugeIcons.strokeRoundedMedal01,
    domain: FeatureDomain.world,
  ),
  trainer.module(
    title: FoxyMsg.metadataMenuTrainerTitle,
    description: FoxyMsg.metadataMenuTrainerDescription,
    icon: HugeIcons.strokeRoundedGraduationCap,
    domain: FeatureDomain.creature,
  ),
  spellGroup.module(
    title: FoxyMsg.metadataMenuSpellGroupTitle,
    legacyTitle: '法术组',
    description: FoxyMsg.metadataMenuSpellGroupDescription,
    icon: HugeIcons.strokeRoundedBoxes,
    domain: FeatureDomain.spell,
  ),
  disenchantLootTemplate.module(
    title: FoxyMsg.metadataMenuDisenchantLootTemplateTitle,
    description: FoxyMsg.metadataMenuDisenchantLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFlame,
    domain: FeatureDomain.loot,
  ),
  itemEnchantmentTemplate.module(
    title: FoxyMsg.metadataMenuItemEnchantmentTemplateTitle,
    legacyTitle: '随机附魔',
    description: FoxyMsg.metadataMenuItemEnchantmentTemplateDescription,
    icon: HugeIcons.strokeRoundedWandSparkles,
    domain: FeatureDomain.item,
  ),
  npcText.module(
    title: FoxyMsg.metadataMenuNpcTextTitle,
    description: FoxyMsg.metadataMenuNpcTextDescription,
    icon: HugeIcons.strokeRoundedMessageSquareText,
    domain: FeatureDomain.dialogue,
  ),
  broadcastText.module(
    title: FoxyMsg.metadataMenuBroadcastTextTitle,
    description: FoxyMsg.metadataMenuBroadcastTextDescription,
    icon: HugeIcons.strokeRoundedMegaphone01,
    domain: FeatureDomain.dialogue,
  ),
  creatureText.module(
    title: FoxyMsg.metadataMenuCreatureTextTitle,
    description: FoxyMsg.metadataMenuCreatureTextDescription,
    icon: HugeIcons.strokeRoundedMessagesSquare,
    domain: FeatureDomain.creature,
  ),
  itemRandomProperties.module(
    title: FoxyMsg.metadataMenuItemRandomPropertiesTitle,
    description: FoxyMsg.metadataMenuItemRandomPropertiesDescription,
    icon: HugeIcons.strokeRoundedShuffle,
    domain: FeatureDomain.item,
  ),
  itemRandomSuffix.module(
    title: FoxyMsg.metadataMenuItemRandomSuffixTitle,
    description: FoxyMsg.metadataMenuItemRandomSuffixDescription,
    icon: HugeIcons.strokeRoundedTag01,
    domain: FeatureDomain.item,
  ),
  itemDisplayInfo.module(
    title: FoxyMsg.metadataMenuItemDisplayInfoTitle,
    description: FoxyMsg.metadataMenuItemDisplayInfoDescription,
    icon: HugeIcons.strokeRoundedShirt01,
    domain: FeatureDomain.item,
  ),
  disable.module(
    title: FoxyMsg.metadataMenuDisableTitle,
    description: FoxyMsg.metadataMenuDisableDescription,
    icon: HugeIcons.strokeRoundedBan,
    domain: FeatureDomain.rule,
  ),
  instanceTemplate.module(
    title: FoxyMsg.metadataMenuInstanceTemplateTitle,
    description: FoxyMsg.metadataMenuInstanceTemplateDescription,
    icon: HugeIcons.strokeRoundedCastle,
    domain: FeatureDomain.world,
  ),
  dungeonAccessTemplate.module(
    title: FoxyMsg.metadataMenuDungeonAccessTemplateTitle,
    description: FoxyMsg.metadataMenuDungeonAccessTemplateDescription,
    icon: HugeIcons.strokeRoundedKeyRound,
    domain: FeatureDomain.world,
  ),
  areaTrigger.module(
    title: FoxyMsg.metadataMenuAreaTriggerTitle,
    description: FoxyMsg.metadataMenuAreaTriggerDescription,
    icon: HugeIcons.strokeRoundedScan,
    domain: FeatureDomain.world,
  ),
  gameTele.module(
    title: FoxyMsg.metadataMenuGameTeleTitle,
    description: FoxyMsg.metadataMenuGameTeleDescription,
    icon: HugeIcons.strokeRoundedCompass,
    domain: FeatureDomain.world,
  ),
  fishingLootTemplate.module(
    title: FoxyMsg.metadataMenuFishingLootTemplateTitle,
    description: FoxyMsg.metadataMenuFishingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFish,
    domain: FeatureDomain.loot,
  ),
  mailLootTemplate.module(
    title: FoxyMsg.metadataMenuMailLootTemplateTitle,
    description: FoxyMsg.metadataMenuMailLootTemplateDescription,
    icon: HugeIcons.strokeRoundedMail01,
    domain: FeatureDomain.loot,
  ),
  dbcFaction.module(
    title: FoxyMsg.metadataMenuDbcFactionTitle,
    description: FoxyMsg.metadataMenuDbcFactionDescription,
    icon: HugeIcons.strokeRoundedFlag01,
    domain: FeatureDomain.world,
  ),
  dbcFactionTemplate.module(
    title: FoxyMsg.metadataMenuDbcFactionTemplateTitle,
    description: FoxyMsg.metadataMenuDbcFactionTemplateDescription,
    icon: HugeIcons.strokeRoundedShield01,
    domain: FeatureDomain.world,
  ),
  waypointData.module(
    title: FoxyMsg.metadataMenuWaypointDataTitle,
    description: FoxyMsg.metadataMenuWaypointDataDescription,
    icon: HugeIcons.strokeRoundedRoute01,
    domain: FeatureDomain.creature,
  ),
  poolTemplate.module(
    title: FoxyMsg.metadataMenuPoolTemplateTitle,
    description: FoxyMsg.metadataMenuPoolTemplateDescription,
    icon: HugeIcons.strokeRoundedNetwork,
    domain: FeatureDomain.world,
  ),
  holiday.module(
    title: FoxyMsg.metadataMenuHolidayTitle,
    description: FoxyMsg.metadataMenuHolidayDescription,
    icon: HugeIcons.strokeRoundedCalendar01,
    domain: FeatureDomain.world,
  ),
  gameEvent.module(
    title: FoxyMsg.metadataMenuGameEventTitle,
    description: FoxyMsg.metadataMenuGameEventDescription,
    icon: HugeIcons.strokeRoundedCalendarClock,
    domain: FeatureDomain.world,
  ),
  npcVendor.module(
    title: FoxyMsg.metadataMenuNpcVendorTitle,
    description: FoxyMsg.metadataMenuNpcVendorDescription,
    icon: HugeIcons.strokeRoundedStore01,
    domain: FeatureDomain.creature,
  ),
  gossipMenuOption.module(
    title: FoxyMsg.metadataMenuGossipMenuOptionTitle,
    description: FoxyMsg.metadataMenuGossipMenuOptionDescription,
    icon: HugeIcons.strokeRoundedMessageSquarePlus,
    domain: FeatureDomain.dialogue,
  ),
  creatureLootTemplate.module(
    title: FoxyMsg.metadataMenuCreatureLootTemplateTitle,
    legacyTitle: '击杀掉落',
    description: FoxyMsg.metadataMenuCreatureLootTemplateDescription,
    icon: HugeIcons.strokeRoundedSkull,
    domain: FeatureDomain.loot,
  ),
  pickpocketingLootTemplate.module(
    title: FoxyMsg.metadataMenuPickpocketingLootTemplateTitle,
    description: FoxyMsg.metadataMenuPickpocketingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedHandCoins,
    domain: FeatureDomain.loot,
  ),
  skinningLootTemplate.module(
    title: FoxyMsg.metadataMenuSkinningLootTemplateTitle,
    description: FoxyMsg.metadataMenuSkinningLootTemplateDescription,
    icon: HugeIcons.strokeRoundedScissors,
    domain: FeatureDomain.loot,
  ),
  gameObjectLootTemplate.module(
    title: FoxyMsg.metadataMenuGameObjectLootTemplateTitle,
    legacyTitle: '物体掉落',
    description: FoxyMsg.metadataMenuGameObjectLootTemplateDescription,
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
