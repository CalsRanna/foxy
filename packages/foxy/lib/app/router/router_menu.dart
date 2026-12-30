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
    title: FoxyConstMessages.metadataMenuDashboardTitle,
    icon: HugeIcons.strokeRoundedLayoutDashboard,
  ),
  integrityCheck.shell(
    title: FoxyConstMessages.metadataMenuIntegrityCheckTitle,
    icon: HugeIcons.strokeRoundedPulse01,
  ),
  agent.shell(
    title: FoxyConstMessages.metadataMenuAgentTitle,
    icon: HugeIcons.strokeRoundedAiSparkles,
  ),
  creatureTemplate.module(
    title: FoxyConstMessages.metadataMenuCreatureTemplateTitle,
    description: FoxyConstMessages.metadataMenuCreatureTemplateDescription,
    icon: HugeIcons.strokeRoundedPawPrint,
    domain: FeatureDomain.creature,
  ),
  creature.module(
    title: FoxyConstMessages.metadataMenuCreatureTitle,
    description: FoxyConstMessages.metadataMenuCreatureDescription,
    icon: HugeIcons.strokeRoundedCrosshair,
    domain: FeatureDomain.creature,
  ),
  itemTemplate.module(
    title: FoxyConstMessages.metadataMenuItemTemplateTitle,
    legacyTitle: '物品',
    description: FoxyConstMessages.metadataMenuItemTemplateDescription,
    icon: HugeIcons.strokeRoundedSwords,
    domain: FeatureDomain.item,
  ),
  questTemplate.module(
    title: FoxyConstMessages.metadataMenuQuestTemplateTitle,
    legacyTitle: '任务',
    description: FoxyConstMessages.metadataMenuQuestTemplateDescription,
    icon: HugeIcons.strokeRoundedBadgeQuestionMark,
    domain: FeatureDomain.quest,
  ),
  gameObjectTemplate.module(
    title: FoxyConstMessages.metadataMenuGameObjectTemplateTitle,
    description: FoxyConstMessages.metadataMenuGameObjectTemplateDescription,
    icon: HugeIcons.strokeRoundedLocation01,
    domain: FeatureDomain.world,
  ),
  gameObject.module(
    title: FoxyConstMessages.metadataMenuGameObjectTitle,
    description: FoxyConstMessages.metadataMenuGameObjectDescription,
    icon: HugeIcons.strokeRoundedMapPinned,
    domain: FeatureDomain.world,
  ),
  gossipMenu.module(
    title: FoxyConstMessages.metadataMenuGossipMenuTitle,
    description: FoxyConstMessages.metadataMenuGossipMenuDescription,
    icon: HugeIcons.strokeRoundedMessageCircle,
    domain: FeatureDomain.dialogue,
  ),
  smartScript.module(
    title: FoxyConstMessages.metadataMenuSmartScriptTitle,
    description: FoxyConstMessages.metadataMenuSmartScriptDescription,
    icon: HugeIcons.strokeRoundedCode,
    domain: FeatureDomain.rule,
  ),
  spell.module(
    title: FoxyConstMessages.metadataMenuSpellTitle,
    description: FoxyConstMessages.metadataMenuSpellDescription,
    icon: HugeIcons.strokeRoundedShell,
    domain: FeatureDomain.spell,
  ),
  more.shell(
    title: FoxyConstMessages.metadataMenuMoreTitle,
    icon: HugeIcons.strokeRoundedMoreHorizontal,
  ),
  setting.shell(
    title: FoxyConstMessages.metadataMenuSettingTitle,
    icon: HugeIcons.strokeRoundedSettings02,
  ),
  referenceLootTemplate.module(
    title: FoxyConstMessages.metadataMenuReferenceLootTemplateTitle,
    description: FoxyConstMessages.metadataMenuReferenceLootTemplateDescription,
    icon: HugeIcons.strokeRoundedList,
    domain: FeatureDomain.loot,
  ),
  pageText.module(
    title: FoxyConstMessages.metadataMenuPageTextTitle,
    description: FoxyConstMessages.metadataMenuPageTextDescription,
    icon: HugeIcons.strokeRoundedBookOpen01,
    domain: FeatureDomain.dialogue,
  ),
  condition.module(
    title: FoxyConstMessages.metadataMenuConditionTitle,
    description: FoxyConstMessages.metadataMenuConditionDescription,
    icon: HugeIcons.strokeRoundedListFilter,
    domain: FeatureDomain.rule,
  ),
  playerCreateInfo.module(
    title: FoxyConstMessages.metadataMenuPlayerCreateInfoTitle,
    description: FoxyConstMessages.metadataMenuPlayerCreateInfoDescription,
    icon: HugeIcons.strokeRoundedUserPlus,
    domain: FeatureDomain.world,
  ),
  areaTable.module(
    title: FoxyConstMessages.metadataMenuAreaTableTitle,
    description: FoxyConstMessages.metadataMenuAreaTableDescription,
    icon: HugeIcons.strokeRoundedMap,
    domain: FeatureDomain.world,
  ),
  emoteText.module(
    title: FoxyConstMessages.metadataMenuEmoteTextTitle,
    description: FoxyConstMessages.metadataMenuEmoteTextDescription,
    icon: HugeIcons.strokeRoundedLaugh,
    domain: FeatureDomain.dialogue,
  ),
  questFactionReward.module(
    title: FoxyConstMessages.metadataMenuQuestFactionRewardTitle,
    description: FoxyConstMessages.metadataMenuQuestFactionRewardDescription,
    icon: HugeIcons.strokeRoundedTrophy,
    domain: FeatureDomain.quest,
  ),
  questSort.module(
    title: FoxyConstMessages.metadataMenuQuestSortTitle,
    description: FoxyConstMessages.metadataMenuQuestSortDescription,
    icon: HugeIcons.strokeRoundedArrowUpDown,
    domain: FeatureDomain.quest,
  ),
  questInfo.module(
    title: FoxyConstMessages.metadataMenuQuestInfoTitle,
    description: FoxyConstMessages.metadataMenuQuestInfoDescription,
    legacyDescription: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
    icon: HugeIcons.strokeRoundedInformationCircle,
    domain: FeatureDomain.quest,
  ),
  itemExtendedCost.module(
    title: FoxyConstMessages.metadataMenuItemExtendedCostTitle,
    description: FoxyConstMessages.metadataMenuItemExtendedCostDescription,
    icon: HugeIcons.strokeRoundedCoins01,
    domain: FeatureDomain.item,
  ),
  scalingStatDistribution.module(
    title: FoxyConstMessages.metadataMenuScalingStatDistributionTitle,
    description:
        FoxyConstMessages.metadataMenuScalingStatDistributionDescription,
    icon: HugeIcons.strokeRoundedTrendingUp,
    domain: FeatureDomain.item,
  ),
  spellItemEnchantment.module(
    title: FoxyConstMessages.metadataMenuSpellItemEnchantmentTitle,
    description: FoxyConstMessages.metadataMenuSpellItemEnchantmentDescription,
    icon: HugeIcons.strokeRoundedWand,
    domain: FeatureDomain.spell,
  ),
  gemProperty.module(
    title: FoxyConstMessages.metadataMenuGemPropertyTitle,
    description: FoxyConstMessages.metadataMenuGemPropertyDescription,
    icon: HugeIcons.strokeRoundedGem,
    domain: FeatureDomain.item,
  ),
  glyphProperty.module(
    title: FoxyConstMessages.metadataMenuGlyphPropertyTitle,
    description: FoxyConstMessages.metadataMenuGlyphPropertyDescription,
    icon: HugeIcons.strokeRoundedTriangle,
    domain: FeatureDomain.item,
  ),
  talent.module(
    title: FoxyConstMessages.metadataMenuTalentTitle,
    description: FoxyConstMessages.metadataMenuTalentDescription,
    icon: HugeIcons.strokeRoundedSparkles,
    domain: FeatureDomain.spell,
  ),
  skillLine.module(
    title: FoxyConstMessages.metadataMenuSkillLineTitle,
    description: FoxyConstMessages.metadataMenuSkillLineDescription,
    icon: HugeIcons.strokeRoundedHammer,
    domain: FeatureDomain.spell,
  ),
  currencyType.module(
    title: FoxyConstMessages.metadataMenuCurrencyTypeTitle,
    description: FoxyConstMessages.metadataMenuCurrencyTypeDescription,
    icon: HugeIcons.strokeRoundedBanknote,
    domain: FeatureDomain.item,
  ),
  scalingStatValue.module(
    title: FoxyConstMessages.metadataMenuScalingStatValueTitle,
    description: FoxyConstMessages.metadataMenuScalingStatValueDescription,
    icon: HugeIcons.strokeRoundedRuler,
    domain: FeatureDomain.item,
  ),
  itemSet.module(
    title: FoxyConstMessages.metadataMenuItemSetTitle,
    description: FoxyConstMessages.metadataMenuItemSetDescription,
    icon: HugeIcons.strokeRoundedLayers01,
    domain: FeatureDomain.item,
  ),
  achievement.module(
    title: FoxyConstMessages.metadataMenuAchievementTitle,
    description: FoxyConstMessages.metadataMenuAchievementDescription,
    icon: HugeIcons.strokeRoundedMedal01,
    domain: FeatureDomain.world,
  ),
  trainer.module(
    title: FoxyConstMessages.metadataMenuTrainerTitle,
    description: FoxyConstMessages.metadataMenuTrainerDescription,
    icon: HugeIcons.strokeRoundedGraduationCap,
    domain: FeatureDomain.creature,
  ),
  spellGroup.module(
    title: FoxyConstMessages.metadataMenuSpellGroupTitle,
    legacyTitle: '法术组',
    description: FoxyConstMessages.metadataMenuSpellGroupDescription,
    icon: HugeIcons.strokeRoundedBoxes,
    domain: FeatureDomain.spell,
  ),
  disenchantLootTemplate.module(
    title: FoxyConstMessages.metadataMenuDisenchantLootTemplateTitle,
    description:
        FoxyConstMessages.metadataMenuDisenchantLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFlame,
    domain: FeatureDomain.loot,
  ),
  itemEnchantmentTemplate.module(
    title: FoxyConstMessages.metadataMenuItemEnchantmentTemplateTitle,
    legacyTitle: '随机附魔',
    description:
        FoxyConstMessages.metadataMenuItemEnchantmentTemplateDescription,
    icon: HugeIcons.strokeRoundedWandSparkles,
    domain: FeatureDomain.item,
  ),
  npcText.module(
    title: FoxyConstMessages.metadataMenuNpcTextTitle,
    description: FoxyConstMessages.metadataMenuNpcTextDescription,
    icon: HugeIcons.strokeRoundedMessageSquareText,
    domain: FeatureDomain.dialogue,
  ),
  broadcastText.module(
    title: FoxyConstMessages.metadataMenuBroadcastTextTitle,
    description: FoxyConstMessages.metadataMenuBroadcastTextDescription,
    icon: HugeIcons.strokeRoundedMegaphone01,
    domain: FeatureDomain.dialogue,
  ),
  creatureText.module(
    title: FoxyConstMessages.metadataMenuCreatureTextTitle,
    description: FoxyConstMessages.metadataMenuCreatureTextDescription,
    icon: HugeIcons.strokeRoundedMessagesSquare,
    domain: FeatureDomain.creature,
  ),
  itemRandomProperties.module(
    title: FoxyConstMessages.metadataMenuItemRandomPropertiesTitle,
    description: FoxyConstMessages.metadataMenuItemRandomPropertiesDescription,
    icon: HugeIcons.strokeRoundedShuffle,
    domain: FeatureDomain.item,
  ),
  itemRandomSuffix.module(
    title: FoxyConstMessages.metadataMenuItemRandomSuffixTitle,
    description: FoxyConstMessages.metadataMenuItemRandomSuffixDescription,
    icon: HugeIcons.strokeRoundedTag01,
    domain: FeatureDomain.item,
  ),
  itemDisplayInfo.module(
    title: FoxyConstMessages.metadataMenuItemDisplayInfoTitle,
    description: FoxyConstMessages.metadataMenuItemDisplayInfoDescription,
    icon: HugeIcons.strokeRoundedShirt01,
    domain: FeatureDomain.item,
  ),
  disable.module(
    title: FoxyConstMessages.metadataMenuDisableTitle,
    description: FoxyConstMessages.metadataMenuDisableDescription,
    icon: HugeIcons.strokeRoundedBan,
    domain: FeatureDomain.rule,
  ),
  instanceTemplate.module(
    title: FoxyConstMessages.metadataMenuInstanceTemplateTitle,
    description: FoxyConstMessages.metadataMenuInstanceTemplateDescription,
    icon: HugeIcons.strokeRoundedCastle,
    domain: FeatureDomain.world,
  ),
  dungeonAccessTemplate.module(
    title: FoxyConstMessages.metadataMenuDungeonAccessTemplateTitle,
    description: FoxyConstMessages.metadataMenuDungeonAccessTemplateDescription,
    icon: HugeIcons.strokeRoundedKeyRound,
    domain: FeatureDomain.world,
  ),
  areaTrigger.module(
    title: FoxyConstMessages.metadataMenuAreaTriggerTitle,
    description: FoxyConstMessages.metadataMenuAreaTriggerDescription,
    icon: HugeIcons.strokeRoundedScan,
    domain: FeatureDomain.world,
  ),
  gameTele.module(
    title: FoxyConstMessages.metadataMenuGameTeleTitle,
    description: FoxyConstMessages.metadataMenuGameTeleDescription,
    icon: HugeIcons.strokeRoundedCompass,
    domain: FeatureDomain.world,
  ),
  fishingLootTemplate.module(
    title: FoxyConstMessages.metadataMenuFishingLootTemplateTitle,
    description: FoxyConstMessages.metadataMenuFishingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFish,
    domain: FeatureDomain.loot,
  ),
  mailLootTemplate.module(
    title: FoxyConstMessages.metadataMenuMailLootTemplateTitle,
    description: FoxyConstMessages.metadataMenuMailLootTemplateDescription,
    icon: HugeIcons.strokeRoundedMail01,
    domain: FeatureDomain.loot,
  ),
  dbcFaction.module(
    title: FoxyConstMessages.metadataMenuDbcFactionTitle,
    description: FoxyConstMessages.metadataMenuDbcFactionDescription,
    icon: HugeIcons.strokeRoundedFlag01,
    domain: FeatureDomain.world,
  ),
  dbcFactionTemplate.module(
    title: FoxyConstMessages.metadataMenuDbcFactionTemplateTitle,
    description: FoxyConstMessages.metadataMenuDbcFactionTemplateDescription,
    icon: HugeIcons.strokeRoundedShield01,
    domain: FeatureDomain.world,
  ),
  waypointData.module(
    title: FoxyConstMessages.metadataMenuWaypointDataTitle,
    description: FoxyConstMessages.metadataMenuWaypointDataDescription,
    icon: HugeIcons.strokeRoundedRoute01,
    domain: FeatureDomain.creature,
  ),
  poolTemplate.module(
    title: FoxyConstMessages.metadataMenuPoolTemplateTitle,
    description: FoxyConstMessages.metadataMenuPoolTemplateDescription,
    icon: HugeIcons.strokeRoundedNetwork,
    domain: FeatureDomain.world,
  ),
  holiday.module(
    title: FoxyConstMessages.metadataMenuHolidayTitle,
    description: FoxyConstMessages.metadataMenuHolidayDescription,
    icon: HugeIcons.strokeRoundedCalendar01,
    domain: FeatureDomain.world,
  ),
  gameEvent.module(
    title: FoxyConstMessages.metadataMenuGameEventTitle,
    description: FoxyConstMessages.metadataMenuGameEventDescription,
    icon: HugeIcons.strokeRoundedCalendarClock,
    domain: FeatureDomain.world,
  ),
  npcVendor.module(
    title: FoxyConstMessages.metadataMenuNpcVendorTitle,
    description: FoxyConstMessages.metadataMenuNpcVendorDescription,
    icon: HugeIcons.strokeRoundedStore01,
    domain: FeatureDomain.creature,
  ),
  gossipMenuOption.module(
    title: FoxyConstMessages.metadataMenuGossipMenuOptionTitle,
    description: FoxyConstMessages.metadataMenuGossipMenuOptionDescription,
    icon: HugeIcons.strokeRoundedMessageSquarePlus,
    domain: FeatureDomain.dialogue,
  ),
  creatureLootTemplate.module(
    title: FoxyConstMessages.metadataMenuCreatureLootTemplateTitle,
    legacyTitle: '击杀掉落',
    description: FoxyConstMessages.metadataMenuCreatureLootTemplateDescription,
    icon: HugeIcons.strokeRoundedSkull,
    domain: FeatureDomain.loot,
  ),
  pickpocketingLootTemplate.module(
    title: FoxyConstMessages.metadataMenuPickpocketingLootTemplateTitle,
    description:
        FoxyConstMessages.metadataMenuPickpocketingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedHandCoins,
    domain: FeatureDomain.loot,
  ),
  skinningLootTemplate.module(
    title: FoxyConstMessages.metadataMenuSkinningLootTemplateTitle,
    description: FoxyConstMessages.metadataMenuSkinningLootTemplateDescription,
    icon: HugeIcons.strokeRoundedScissors,
    domain: FeatureDomain.loot,
  ),
  gameObjectLootTemplate.module(
    title: FoxyConstMessages.metadataMenuGameObjectLootTemplateTitle,
    legacyTitle: '物体掉落',
    description:
        FoxyConstMessages.metadataMenuGameObjectLootTemplateDescription,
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
