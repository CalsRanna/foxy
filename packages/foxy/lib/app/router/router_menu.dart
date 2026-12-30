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
    title: FoxyMetadataMessages.menuDashboardTitle,
    icon: HugeIcons.strokeRoundedLayoutDashboard,
  ),
  integrityCheck.shell(
    title: FoxyMetadataMessages.menuIntegrityCheckTitle,
    icon: HugeIcons.strokeRoundedPulse01,
  ),
  agent.shell(
    title: FoxyMetadataMessages.menuAgentTitle,
    icon: HugeIcons.strokeRoundedAiSparkles,
  ),
  creatureTemplate.module(
    title: FoxyMetadataMessages.menuCreatureTemplateTitle,
    description: FoxyMetadataMessages.menuCreatureTemplateDescription,
    icon: HugeIcons.strokeRoundedPawPrint,
    domain: FeatureDomain.creature,
  ),
  creature.module(
    title: FoxyMetadataMessages.menuCreatureTitle,
    description: FoxyMetadataMessages.menuCreatureDescription,
    icon: HugeIcons.strokeRoundedCrosshair,
    domain: FeatureDomain.creature,
  ),
  itemTemplate.module(
    title: FoxyMetadataMessages.menuItemTemplateTitle,
    legacyTitle: '物品',
    description: FoxyMetadataMessages.menuItemTemplateDescription,
    icon: HugeIcons.strokeRoundedSwords,
    domain: FeatureDomain.item,
  ),
  questTemplate.module(
    title: FoxyMetadataMessages.menuQuestTemplateTitle,
    legacyTitle: '任务',
    description: FoxyMetadataMessages.menuQuestTemplateDescription,
    icon: HugeIcons.strokeRoundedBadgeQuestionMark,
    domain: FeatureDomain.quest,
  ),
  gameObjectTemplate.module(
    title: FoxyMetadataMessages.menuGameObjectTemplateTitle,
    description: FoxyMetadataMessages.menuGameObjectTemplateDescription,
    icon: HugeIcons.strokeRoundedLocation01,
    domain: FeatureDomain.world,
  ),
  gameObject.module(
    title: FoxyMetadataMessages.menuGameObjectTitle,
    description: FoxyMetadataMessages.menuGameObjectDescription,
    icon: HugeIcons.strokeRoundedMapPinned,
    domain: FeatureDomain.world,
  ),
  gossipMenu.module(
    title: FoxyMetadataMessages.menuGossipMenuTitle,
    description: FoxyMetadataMessages.menuGossipMenuDescription,
    icon: HugeIcons.strokeRoundedMessageCircle,
    domain: FeatureDomain.dialogue,
  ),
  smartScript.module(
    title: FoxyMetadataMessages.menuSmartScriptTitle,
    description: FoxyMetadataMessages.menuSmartScriptDescription,
    icon: HugeIcons.strokeRoundedCode,
    domain: FeatureDomain.rule,
  ),
  spell.module(
    title: FoxyMetadataMessages.menuSpellTitle,
    description: FoxyMetadataMessages.menuSpellDescription,
    icon: HugeIcons.strokeRoundedShell,
    domain: FeatureDomain.spell,
  ),
  more.shell(
    title: FoxyMetadataMessages.menuMoreTitle,
    icon: HugeIcons.strokeRoundedMoreHorizontal,
  ),
  setting.shell(
    title: FoxyMetadataMessages.menuSettingTitle,
    icon: HugeIcons.strokeRoundedSettings02,
  ),
  referenceLootTemplate.module(
    title: FoxyMetadataMessages.menuReferenceLootTemplateTitle,
    description: FoxyMetadataMessages.menuReferenceLootTemplateDescription,
    icon: HugeIcons.strokeRoundedList,
    domain: FeatureDomain.loot,
  ),
  pageText.module(
    title: FoxyMetadataMessages.menuPageTextTitle,
    description: FoxyMetadataMessages.menuPageTextDescription,
    icon: HugeIcons.strokeRoundedBookOpen01,
    domain: FeatureDomain.dialogue,
  ),
  condition.module(
    title: FoxyMetadataMessages.menuConditionTitle,
    description: FoxyMetadataMessages.menuConditionDescription,
    icon: HugeIcons.strokeRoundedListFilter,
    domain: FeatureDomain.rule,
  ),
  playerCreateInfo.module(
    title: FoxyMetadataMessages.menuPlayerCreateInfoTitle,
    description: FoxyMetadataMessages.menuPlayerCreateInfoDescription,
    icon: HugeIcons.strokeRoundedUserPlus,
    domain: FeatureDomain.world,
  ),
  areaTable.module(
    title: FoxyMetadataMessages.menuAreaTableTitle,
    description: FoxyMetadataMessages.menuAreaTableDescription,
    icon: HugeIcons.strokeRoundedMap,
    domain: FeatureDomain.world,
  ),
  emoteText.module(
    title: FoxyMetadataMessages.menuEmoteTextTitle,
    description: FoxyMetadataMessages.menuEmoteTextDescription,
    icon: HugeIcons.strokeRoundedLaugh,
    domain: FeatureDomain.dialogue,
  ),
  questFactionReward.module(
    title: FoxyMetadataMessages.menuQuestFactionRewardTitle,
    description: FoxyMetadataMessages.menuQuestFactionRewardDescription,
    icon: HugeIcons.strokeRoundedTrophy,
    domain: FeatureDomain.quest,
  ),
  questSort.module(
    title: FoxyMetadataMessages.menuQuestSortTitle,
    description: FoxyMetadataMessages.menuQuestSortDescription,
    icon: HugeIcons.strokeRoundedArrowUpDown,
    domain: FeatureDomain.quest,
  ),
  questInfo.module(
    title: FoxyMetadataMessages.menuQuestInfoTitle,
    description: FoxyMetadataMessages.menuQuestInfoDescription,
    legacyDescription: '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
    icon: HugeIcons.strokeRoundedInformationCircle,
    domain: FeatureDomain.quest,
  ),
  itemExtendedCost.module(
    title: FoxyMetadataMessages.menuItemExtendedCostTitle,
    description: FoxyMetadataMessages.menuItemExtendedCostDescription,
    icon: HugeIcons.strokeRoundedCoins01,
    domain: FeatureDomain.item,
  ),
  scalingStatDistribution.module(
    title: FoxyMetadataMessages.menuScalingStatDistributionTitle,
    description: FoxyMetadataMessages.menuScalingStatDistributionDescription,
    icon: HugeIcons.strokeRoundedTrendingUp,
    domain: FeatureDomain.item,
  ),
  spellItemEnchantment.module(
    title: FoxyMetadataMessages.menuSpellItemEnchantmentTitle,
    description: FoxyMetadataMessages.menuSpellItemEnchantmentDescription,
    icon: HugeIcons.strokeRoundedWand,
    domain: FeatureDomain.spell,
  ),
  gemProperty.module(
    title: FoxyMetadataMessages.menuGemPropertyTitle,
    description: FoxyMetadataMessages.menuGemPropertyDescription,
    icon: HugeIcons.strokeRoundedGem,
    domain: FeatureDomain.item,
  ),
  glyphProperty.module(
    title: FoxyMetadataMessages.menuGlyphPropertyTitle,
    description: FoxyMetadataMessages.menuGlyphPropertyDescription,
    icon: HugeIcons.strokeRoundedTriangle,
    domain: FeatureDomain.item,
  ),
  talent.module(
    title: FoxyMetadataMessages.menuTalentTitle,
    description: FoxyMetadataMessages.menuTalentDescription,
    icon: HugeIcons.strokeRoundedSparkles,
    domain: FeatureDomain.spell,
  ),
  skillLine.module(
    title: FoxyMetadataMessages.menuSkillLineTitle,
    description: FoxyMetadataMessages.menuSkillLineDescription,
    icon: HugeIcons.strokeRoundedHammer,
    domain: FeatureDomain.spell,
  ),
  currencyType.module(
    title: FoxyMetadataMessages.menuCurrencyTypeTitle,
    description: FoxyMetadataMessages.menuCurrencyTypeDescription,
    icon: HugeIcons.strokeRoundedBanknote,
    domain: FeatureDomain.item,
  ),
  scalingStatValue.module(
    title: FoxyMetadataMessages.menuScalingStatValueTitle,
    description: FoxyMetadataMessages.menuScalingStatValueDescription,
    icon: HugeIcons.strokeRoundedRuler,
    domain: FeatureDomain.item,
  ),
  itemSet.module(
    title: FoxyMetadataMessages.menuItemSetTitle,
    description: FoxyMetadataMessages.menuItemSetDescription,
    icon: HugeIcons.strokeRoundedLayers01,
    domain: FeatureDomain.item,
  ),
  achievement.module(
    title: FoxyMetadataMessages.menuAchievementTitle,
    description: FoxyMetadataMessages.menuAchievementDescription,
    icon: HugeIcons.strokeRoundedMedal01,
    domain: FeatureDomain.world,
  ),
  trainer.module(
    title: FoxyMetadataMessages.menuTrainerTitle,
    description: FoxyMetadataMessages.menuTrainerDescription,
    icon: HugeIcons.strokeRoundedGraduationCap,
    domain: FeatureDomain.creature,
  ),
  spellGroup.module(
    title: FoxyMetadataMessages.menuSpellGroupTitle,
    legacyTitle: '法术组',
    description: FoxyMetadataMessages.menuSpellGroupDescription,
    icon: HugeIcons.strokeRoundedBoxes,
    domain: FeatureDomain.spell,
  ),
  disenchantLootTemplate.module(
    title: FoxyMetadataMessages.menuDisenchantLootTemplateTitle,
    description: FoxyMetadataMessages.menuDisenchantLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFlame,
    domain: FeatureDomain.loot,
  ),
  itemEnchantmentTemplate.module(
    title: FoxyMetadataMessages.menuItemEnchantmentTemplateTitle,
    legacyTitle: '随机附魔',
    description: FoxyMetadataMessages.menuItemEnchantmentTemplateDescription,
    icon: HugeIcons.strokeRoundedWandSparkles,
    domain: FeatureDomain.item,
  ),
  npcText.module(
    title: FoxyMetadataMessages.menuNpcTextTitle,
    description: FoxyMetadataMessages.menuNpcTextDescription,
    icon: HugeIcons.strokeRoundedMessageSquareText,
    domain: FeatureDomain.dialogue,
  ),
  broadcastText.module(
    title: FoxyMetadataMessages.menuBroadcastTextTitle,
    description: FoxyMetadataMessages.menuBroadcastTextDescription,
    icon: HugeIcons.strokeRoundedMegaphone01,
    domain: FeatureDomain.dialogue,
  ),
  creatureText.module(
    title: FoxyMetadataMessages.menuCreatureTextTitle,
    description: FoxyMetadataMessages.menuCreatureTextDescription,
    icon: HugeIcons.strokeRoundedMessagesSquare,
    domain: FeatureDomain.creature,
  ),
  itemRandomProperties.module(
    title: FoxyMetadataMessages.menuItemRandomPropertiesTitle,
    description: FoxyMetadataMessages.menuItemRandomPropertiesDescription,
    icon: HugeIcons.strokeRoundedShuffle,
    domain: FeatureDomain.item,
  ),
  itemRandomSuffix.module(
    title: FoxyMetadataMessages.menuItemRandomSuffixTitle,
    description: FoxyMetadataMessages.menuItemRandomSuffixDescription,
    icon: HugeIcons.strokeRoundedTag01,
    domain: FeatureDomain.item,
  ),
  itemDisplayInfo.module(
    title: FoxyMetadataMessages.menuItemDisplayInfoTitle,
    description: FoxyMetadataMessages.menuItemDisplayInfoDescription,
    icon: HugeIcons.strokeRoundedShirt01,
    domain: FeatureDomain.item,
  ),
  disable.module(
    title: FoxyMetadataMessages.menuDisableTitle,
    description: FoxyMetadataMessages.menuDisableDescription,
    icon: HugeIcons.strokeRoundedBan,
    domain: FeatureDomain.rule,
  ),
  instanceTemplate.module(
    title: FoxyMetadataMessages.menuInstanceTemplateTitle,
    description: FoxyMetadataMessages.menuInstanceTemplateDescription,
    icon: HugeIcons.strokeRoundedCastle,
    domain: FeatureDomain.world,
  ),
  dungeonAccessTemplate.module(
    title: FoxyMetadataMessages.menuDungeonAccessTemplateTitle,
    description: FoxyMetadataMessages.menuDungeonAccessTemplateDescription,
    icon: HugeIcons.strokeRoundedKeyRound,
    domain: FeatureDomain.world,
  ),
  areaTrigger.module(
    title: FoxyMetadataMessages.menuAreaTriggerTitle,
    description: FoxyMetadataMessages.menuAreaTriggerDescription,
    icon: HugeIcons.strokeRoundedScan,
    domain: FeatureDomain.world,
  ),
  gameTele.module(
    title: FoxyMetadataMessages.menuGameTeleTitle,
    description: FoxyMetadataMessages.menuGameTeleDescription,
    icon: HugeIcons.strokeRoundedCompass,
    domain: FeatureDomain.world,
  ),
  fishingLootTemplate.module(
    title: FoxyMetadataMessages.menuFishingLootTemplateTitle,
    description: FoxyMetadataMessages.menuFishingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedFish,
    domain: FeatureDomain.loot,
  ),
  mailLootTemplate.module(
    title: FoxyMetadataMessages.menuMailLootTemplateTitle,
    description: FoxyMetadataMessages.menuMailLootTemplateDescription,
    icon: HugeIcons.strokeRoundedMail01,
    domain: FeatureDomain.loot,
  ),
  dbcFaction.module(
    title: FoxyMetadataMessages.menuDbcFactionTitle,
    description: FoxyMetadataMessages.menuDbcFactionDescription,
    icon: HugeIcons.strokeRoundedFlag01,
    domain: FeatureDomain.world,
  ),
  dbcFactionTemplate.module(
    title: FoxyMetadataMessages.menuDbcFactionTemplateTitle,
    description: FoxyMetadataMessages.menuDbcFactionTemplateDescription,
    icon: HugeIcons.strokeRoundedShield01,
    domain: FeatureDomain.world,
  ),
  waypointData.module(
    title: FoxyMetadataMessages.menuWaypointDataTitle,
    description: FoxyMetadataMessages.menuWaypointDataDescription,
    icon: HugeIcons.strokeRoundedRoute01,
    domain: FeatureDomain.creature,
  ),
  poolTemplate.module(
    title: FoxyMetadataMessages.menuPoolTemplateTitle,
    description: FoxyMetadataMessages.menuPoolTemplateDescription,
    icon: HugeIcons.strokeRoundedNetwork,
    domain: FeatureDomain.world,
  ),
  holiday.module(
    title: FoxyMetadataMessages.menuHolidayTitle,
    description: FoxyMetadataMessages.menuHolidayDescription,
    icon: HugeIcons.strokeRoundedCalendar01,
    domain: FeatureDomain.world,
  ),
  gameEvent.module(
    title: FoxyMetadataMessages.menuGameEventTitle,
    description: FoxyMetadataMessages.menuGameEventDescription,
    icon: HugeIcons.strokeRoundedCalendarClock,
    domain: FeatureDomain.world,
  ),
  npcVendor.module(
    title: FoxyMetadataMessages.menuNpcVendorTitle,
    description: FoxyMetadataMessages.menuNpcVendorDescription,
    icon: HugeIcons.strokeRoundedStore01,
    domain: FeatureDomain.creature,
  ),
  gossipMenuOption.module(
    title: FoxyMetadataMessages.menuGossipMenuOptionTitle,
    description: FoxyMetadataMessages.menuGossipMenuOptionDescription,
    icon: HugeIcons.strokeRoundedMessageSquarePlus,
    domain: FeatureDomain.dialogue,
  ),
  creatureLootTemplate.module(
    title: FoxyMetadataMessages.menuCreatureLootTemplateTitle,
    legacyTitle: '击杀掉落',
    description: FoxyMetadataMessages.menuCreatureLootTemplateDescription,
    icon: HugeIcons.strokeRoundedSkull,
    domain: FeatureDomain.loot,
  ),
  pickpocketingLootTemplate.module(
    title: FoxyMetadataMessages.menuPickpocketingLootTemplateTitle,
    description: FoxyMetadataMessages.menuPickpocketingLootTemplateDescription,
    icon: HugeIcons.strokeRoundedHandCoins,
    domain: FeatureDomain.loot,
  ),
  skinningLootTemplate.module(
    title: FoxyMetadataMessages.menuSkinningLootTemplateTitle,
    description: FoxyMetadataMessages.menuSkinningLootTemplateDescription,
    icon: HugeIcons.strokeRoundedScissors,
    domain: FeatureDomain.loot,
  ),
  gameObjectLootTemplate.module(
    title: FoxyMetadataMessages.menuGameObjectLootTemplateTitle,
    legacyTitle: '物体掉落',
    description: FoxyMetadataMessages.menuGameObjectLootTemplateDescription,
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
