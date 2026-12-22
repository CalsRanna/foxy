import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';

/// Business-domain grouping for data modules shown in the "More" catalog.
enum FeatureDomain {
  creature('生物与 NPC'),
  item('物品与装备'),
  quest('任务系统'),
  spell('法术与技能'),
  loot('掉落模板'),
  world('世界与活动'),
  dialogue('对话与文本'),
  rule('脚本与规则');

  final String label;

  const FeatureDomain(this.label);

  static List<FeatureDomainGroup> groupFeatures(List<FeatureEntity> features) {
    final buckets = <FeatureDomain, List<FeatureEntity>>{};
    for (final feature in features) {
      final domain = ofFeature(feature);
      (buckets[domain] ??= <FeatureEntity>[]).add(feature);
    }
    return [
      for (final domain in FeatureDomain.values)
        if (buckets[domain] case final list? when list.isNotEmpty)
          FeatureDomainGroup(domain: domain, features: list),
    ];
  }

  static FeatureDomain ofFeature(FeatureEntity feature) {
    for (final menu in RouterMenu.values) {
      if (menu.name == feature.routerMenu) {
        return ofMenu(menu) ?? FeatureDomain.rule;
      }
    }
    return FeatureDomain.rule;
  }

  /// Maps every data [RouterMenu] to its business domain.
  ///
  /// Shell menus return `null` so they are never placed in a data domain.
  static FeatureDomain? ofMenu(RouterMenu menu) {
    return switch (menu) {
      RouterMenu.dashboard ||
      RouterMenu.integrityCheck ||
      RouterMenu.agent ||
      RouterMenu.more ||
      RouterMenu.setting => null,
      RouterMenu.creatureTemplate ||
      RouterMenu.creature ||
      RouterMenu.trainer ||
      RouterMenu.npcVendor ||
      RouterMenu.creatureText ||
      RouterMenu.waypointData => FeatureDomain.creature,
      RouterMenu.itemTemplate ||
      RouterMenu.itemSet ||
      RouterMenu.itemExtendedCost ||
      RouterMenu.itemDisplayInfo ||
      RouterMenu.itemEnchantmentTemplate ||
      RouterMenu.itemRandomProperties ||
      RouterMenu.itemRandomSuffix ||
      RouterMenu.scalingStatDistribution ||
      RouterMenu.scalingStatValue ||
      RouterMenu.gemProperty ||
      RouterMenu.glyphProperty ||
      RouterMenu.currencyType => FeatureDomain.item,
      RouterMenu.questTemplate ||
      RouterMenu.questSort ||
      RouterMenu.questInfo ||
      RouterMenu.questFactionReward => FeatureDomain.quest,
      RouterMenu.spell ||
      RouterMenu.spellGroup ||
      RouterMenu.spellItemEnchantment ||
      RouterMenu.skillLine ||
      RouterMenu.talent => FeatureDomain.spell,
      RouterMenu.referenceLootTemplate ||
      RouterMenu.creatureLootTemplate ||
      RouterMenu.pickpocketingLootTemplate ||
      RouterMenu.skinningLootTemplate ||
      RouterMenu.gameObjectLootTemplate ||
      RouterMenu.disenchantLootTemplate ||
      RouterMenu.fishingLootTemplate ||
      RouterMenu.mailLootTemplate => FeatureDomain.loot,
      RouterMenu.gameObjectTemplate ||
      RouterMenu.gameObject ||
      RouterMenu.areaTable ||
      RouterMenu.gameTele ||
      RouterMenu.poolTemplate ||
      RouterMenu.gameEvent ||
      RouterMenu.holiday ||
      RouterMenu.achievement ||
      RouterMenu.dbcFaction ||
      RouterMenu.dbcFactionTemplate ||
      RouterMenu.playerCreateInfo => FeatureDomain.world,
      RouterMenu.gossipMenu ||
      RouterMenu.gossipMenuOption ||
      RouterMenu.npcText ||
      RouterMenu.pageText ||
      RouterMenu.broadcastText ||
      RouterMenu.emoteText => FeatureDomain.dialogue,
      RouterMenu.smartScript ||
      RouterMenu.condition ||
      RouterMenu.disable => FeatureDomain.rule,
    };
  }
}

/// One non-empty business-domain section rendered on the "More" page.
final class FeatureDomainGroup {
  final FeatureDomain domain;
  final List<FeatureEntity> features;

  const FeatureDomainGroup({required this.domain, required this.features});
}
