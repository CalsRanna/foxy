import 'package:foxy/app/catalog/feature_entity.dart';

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
