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
  creature('creature_loot_template'),
  pickpocketing('pickpocketing_loot_template'),
  skinning('skinning_loot_template'),
  gameObject('gameobject_loot_template');

  final String module;

  const SharedLootKind(this.module);
}
