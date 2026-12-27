import 'package:auto_route/auto_route.dart';
import 'package:foxy/app/router/router.gr.dart';

@AutoRouterConfig()
class FoxyRouter extends RootStackRouter {
  static final router = FoxyRouter();
  @override
  RouteType get defaultRouteType {
    return RouteType.custom(
      duration: Duration.zero,
      reverseDuration: Duration.zero,
    );
  }

  @override
  List<AutoRoute> get routes {
    final children = [
      /// Scaffold
      AutoRoute(page: DashboardRoute.page),
      AutoRoute(page: IntegrityCheckRoute.page),
      AutoRoute(page: AgentRoute.page),
      AutoRoute(page: CreatureTemplateListRoute.page),
      AutoRoute(page: CreatureListRoute.page),
      AutoRoute(page: ItemTemplateListRoute.page),
      AutoRoute(page: GameObjectTemplateListRoute.page),
      AutoRoute(page: GameObjectListRoute.page),
      AutoRoute(page: QuestTemplateListRoute.page),
      AutoRoute(page: GossipMenuListRoute.page),
      AutoRoute(page: SmartScriptListRoute.page),
      AutoRoute(page: SettingRoute.page),

      /// Creature Template
      AutoRoute(page: CreatureTemplateDetailRoute.page),
      AutoRoute(page: CreatureDetailRoute.page),

      /// Quest Template
      AutoRoute(page: QuestTemplateDetailRoute.page),

      /// Smart Script
      AutoRoute(page: SmartScriptDetailRoute.page),

      /// Spell
      AutoRoute(page: SpellListRoute.page),
      AutoRoute(page: SpellDetailRoute.page),

      /// GameObject Template
      AutoRoute(page: GameObjectTemplateDetailRoute.page),
      AutoRoute(page: GameObjectDetailRoute.page),

      /// Gossip Menu
      AutoRoute(page: GossipMenuDetailRoute.page),

      /// Item Template
      AutoRoute(page: ItemTemplateDetailRoute.page),

      /// Reference Loot Template
      AutoRoute(page: ReferenceLootTemplateListRoute.page),
      AutoRoute(page: ReferenceLootTemplateDetailRoute.page),

      /// Page Text
      AutoRoute(page: PageTextListRoute.page),
      AutoRoute(page: PageTextDetailRoute.page),

      /// Condition
      AutoRoute(page: ConditionListRoute.page),
      AutoRoute(page: ConditionDetailRoute.page),

      /// AreaTable
      AutoRoute(page: AreaTableListRoute.page),
      AutoRoute(page: AreaTableDetailRoute.page),

      /// EmoteText
      AutoRoute(page: EmoteTextListRoute.page),
      AutoRoute(page: EmoteTextDetailRoute.page),

      /// QuestFactionReward
      AutoRoute(page: QuestFactionRewardListRoute.page),
      AutoRoute(page: QuestFactionRewardDetailRoute.page),

      /// QuestSort
      AutoRoute(page: QuestSortListRoute.page),
      AutoRoute(page: QuestSortDetailRoute.page),

      /// QuestInfo
      AutoRoute(page: QuestInfoListRoute.page),
      AutoRoute(page: QuestInfoDetailRoute.page),

      /// Item Extended Cost
      AutoRoute(page: ItemExtendedCostListRoute.page),
      AutoRoute(page: ItemExtendedCostDetailRoute.page),

      /// Scaling Stat Distribution
      AutoRoute(page: ScalingStatDistributionListRoute.page),
      AutoRoute(page: ScalingStatDistributionDetailRoute.page),

      /// Spell Item Enchantment
      AutoRoute(page: SpellItemEnchantmentListRoute.page),
      AutoRoute(page: SpellItemEnchantmentDetailRoute.page),

      /// Gem Property
      AutoRoute(page: GemPropertyListRoute.page),
      AutoRoute(page: GemPropertyDetailRoute.page),

      /// Glyph Property
      AutoRoute(page: GlyphPropertyListRoute.page),
      AutoRoute(page: GlyphPropertyDetailRoute.page),

      /// Talent
      AutoRoute(page: TalentListRoute.page),
      AutoRoute(page: TalentDetailRoute.page),

      /// Skill Line
      AutoRoute(page: SkillLineListRoute.page),
      AutoRoute(page: SkillLineDetailRoute.page),

      /// Scaling Stat Value
      AutoRoute(page: ScalingStatValueListRoute.page),
      AutoRoute(page: ScalingStatValueDetailRoute.page),

      /// Currency Type
      AutoRoute(page: CurrencyTypeListRoute.page),
      AutoRoute(page: CurrencyTypeDetailRoute.page),

      /// Item Set
      AutoRoute(page: ItemSetListRoute.page),
      AutoRoute(page: ItemSetDetailRoute.page),

      /// Achievement
      AutoRoute(page: AchievementListRoute.page),
      AutoRoute(page: AchievementDetailRoute.page),

      /// Player Create Info
      AutoRoute(page: PlayerCreateInfoListRoute.page),
      AutoRoute(page: PlayerCreateInfoDetailRoute.page),

      /// Trainer
      AutoRoute(page: TrainerListRoute.page),
      AutoRoute(page: TrainerDetailRoute.page),

      /// Spell Group
      AutoRoute(page: SpellGroupListRoute.page),
      AutoRoute(page: SpellGroupDetailRoute.page),

      /// Disenchant Loot Template
      AutoRoute(page: DisenchantLootTemplateListRoute.page),
      AutoRoute(page: DisenchantLootTemplateDetailRoute.page),

      /// Item Enchantment Template
      AutoRoute(page: ItemEnchantmentTemplateListRoute.page),
      AutoRoute(page: ItemEnchantmentTemplateDetailRoute.page),

      /// NPC Text
      AutoRoute(page: NpcTextListRoute.page),
      AutoRoute(page: NpcTextDetailRoute.page),

      /// Broadcast Text
      AutoRoute(page: BroadcastTextListRoute.page),
      AutoRoute(page: BroadcastTextDetailRoute.page),

      /// Creature Text
      AutoRoute(page: CreatureTextListRoute.page),
      AutoRoute(page: CreatureTextDetailRoute.page),

      /// Item Random Properties
      AutoRoute(page: ItemRandomPropertiesListRoute.page),
      AutoRoute(page: ItemRandomPropertiesDetailRoute.page),

      /// Item Random Suffix
      AutoRoute(page: ItemRandomSuffixListRoute.page),
      AutoRoute(page: ItemRandomSuffixDetailRoute.page),

      /// Item Display Info
      AutoRoute(page: ItemDisplayInfoListRoute.page),
      AutoRoute(page: ItemDisplayInfoDetailRoute.page),

      /// Disable
      AutoRoute(page: DisableListRoute.page),
      AutoRoute(page: DisableDetailRoute.page),

      /// Game Tele
      AutoRoute(page: InstanceTemplateListRoute.page),
      AutoRoute(page: InstanceTemplateDetailRoute.page),
      AutoRoute(page: DungeonAccessTemplateListRoute.page),
      AutoRoute(page: DungeonAccessTemplateDetailRoute.page),
      AutoRoute(page: AreaTriggerListRoute.page),
      AutoRoute(page: AreaTriggerDetailRoute.page),
      AutoRoute(page: GameTeleListRoute.page),
      AutoRoute(page: GameTeleDetailRoute.page),

      /// Fishing Loot Template
      AutoRoute(page: FishingLootTemplateListRoute.page),
      AutoRoute(page: FishingLootTemplateDetailRoute.page),

      /// Mail Loot Template
      AutoRoute(page: MailLootTemplateListRoute.page),
      AutoRoute(page: MailLootTemplateDetailRoute.page),

      /// DBC Faction
      AutoRoute(page: DbcFactionListRoute.page),
      AutoRoute(page: DbcFactionDetailRoute.page),

      /// DBC Faction Template
      AutoRoute(page: DbcFactionTemplateListRoute.page),
      AutoRoute(page: DbcFactionTemplateDetailRoute.page),

      /// Waypoint Data
      AutoRoute(page: WaypointDataListRoute.page),
      AutoRoute(page: WaypointDataDetailRoute.page),

      /// Pool Template
      AutoRoute(page: PoolTemplateListRoute.page),
      AutoRoute(page: PoolTemplateDetailRoute.page),

      /// Holiday
      AutoRoute(page: HolidayListRoute.page),
      AutoRoute(page: HolidayDetailRoute.page),

      /// Game Event
      AutoRoute(page: GameEventListRoute.page),
      AutoRoute(page: GameEventDetailRoute.page),

      /// Dual-entry standalone modules
      AutoRoute(page: NpcVendorListRoute.page),
      AutoRoute(page: NpcVendorDetailRoute.page),
      AutoRoute(page: GossipMenuOptionListRoute.page),
      AutoRoute(page: GossipMenuOptionDetailRoute.page),
      AutoRoute(page: CreatureLootTemplateListRoute.page),
      AutoRoute(page: CreatureLootTemplateDetailRoute.page),
      AutoRoute(page: PickpocketingLootTemplateListRoute.page),
      AutoRoute(page: PickpocketingLootTemplateDetailRoute.page),
      AutoRoute(page: SkinningLootTemplateListRoute.page),
      AutoRoute(page: SkinningLootTemplateDetailRoute.page),
      AutoRoute(page: GameObjectLootTemplateListRoute.page),
      AutoRoute(page: GameObjectLootTemplateDetailRoute.page),

      /// More
      AutoRoute(page: MoreRoute.page),
    ];
    return [
      AutoRoute(page: BootstrapRoute.page, initial: true),
      AutoRoute(page: ScaffoldRoute.page, children: children),
    ];
  }
}
