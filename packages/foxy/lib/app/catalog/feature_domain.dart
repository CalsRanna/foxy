import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Business-domain grouping for data modules shown in the "More" catalog.
enum FeatureDomain {
  creature(FoxyMetadataMessages.featureDomainCreature),
  item(FoxyMetadataMessages.featureDomainItem),
  quest(FoxyMetadataMessages.featureDomainQuest),
  spell(FoxyMetadataMessages.featureDomainSpell),
  loot(FoxyMetadataMessages.featureDomainLoot),
  world(FoxyMetadataMessages.featureDomainWorld),
  dialogue(FoxyMetadataMessages.featureDomainDialogue),
  rule(FoxyMetadataMessages.featureDomainRule);

  final FoxyMessage label;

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
