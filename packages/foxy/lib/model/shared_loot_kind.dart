/// Normalized list row shared by the 4 global `*_loot_template` lookup pages.
final class SharedLootBriefRow {
  final int entry;
  final int item;
  final int reference;
  final double chance;
  final bool questRequired;
  final int groupId;
  final int minCount;
  final int maxCount;
  final String displayName;
  final int itemQuality;
  final String itemIcon;

  const SharedLootBriefRow({
    required this.entry,
    required this.item,
    required this.reference,
    required this.chance,
    required this.questRequired,
    required this.groupId,
    required this.minCount,
    required this.maxCount,
    required this.displayName,
    required this.itemQuality,
    required this.itemIcon,
  });
}

/// Which shared `*_loot_template` table a global loot lookup page operates on.
enum SharedLootKind {
  creature(
    title: '击杀掉落列表',
    detailTitle: '击杀掉落详情',
    module: 'creature_loot_template',
  ),
  pickpocketing(
    title: '偷窃掉落列表',
    detailTitle: '偷窃掉落详情',
    module: 'pickpocketing_loot_template',
  ),
  skinning(
    title: '剥皮掉落列表',
    detailTitle: '剥皮掉落详情',
    module: 'skinning_loot_template',
  ),
  gameObject(
    title: '物体掉落列表',
    detailTitle: '物体掉落详情',
    module: 'gameobject_loot_template',
  );

  final String title;
  final String detailTitle;
  final String module;

  const SharedLootKind({
    required this.title,
    required this.detailTitle,
    required this.module,
  });
}
