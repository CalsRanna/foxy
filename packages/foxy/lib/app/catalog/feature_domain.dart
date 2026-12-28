import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy_core/foxy_core.dart';

/// Business-domain grouping for data modules shown in the "More" catalog.
enum FeatureDomain {
  creature(FoxyDefaults.metadataFeatureDomainCreature),
  item(FoxyDefaults.metadataFeatureDomainItem),
  quest(FoxyDefaults.metadataFeatureDomainQuest),
  spell(FoxyDefaults.metadataFeatureDomainSpell),
  loot(FoxyDefaults.metadataFeatureDomainLoot),
  world(FoxyDefaults.metadataFeatureDomainWorld),
  dialogue(FoxyDefaults.metadataFeatureDomainDialogue),
  rule(FoxyDefaults.metadataFeatureDomainRule);

  final String label;

  const FeatureDomain(this.label);

  static List<FeatureDomainGroup> groupFeatures(List<FeatureEntity> features) {
    final buckets = <FeatureDomain, List<FeatureEntity>>{};
    for (final feature in features) {
      final domain = feature.menu.domain!;
      (buckets[domain] ??= <FeatureEntity>[]).add(feature);
    }
    return [
      for (final domain in FeatureDomain.values)
        if (buckets[domain] case final list? when list.isNotEmpty)
          FeatureDomainGroup(domain: domain, features: list),
    ];
  }
}

/// One non-empty business-domain section rendered on the "More" page.
final class FeatureDomainGroup {
  final FeatureDomain domain;
  final List<FeatureEntity> features;

  const FeatureDomainGroup({required this.domain, required this.features});
}
