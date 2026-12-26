/// Normalized list row shared by the 4 global `*_loot_template` lookup pages.
final class LootTemplateRow<K extends Object> {
  final K key;
  final int entry;
  final int item;
  final int reference;
  final double chance;
  final int groupId;
  final int minCount;
  final int maxCount;
  final String displayName;
  final int itemQuality;
  final String itemIcon;

  const LootTemplateRow({
    required this.key,
    required this.entry,
    required this.item,
    required this.reference,
    required this.chance,
    required this.groupId,
    required this.minCount,
    required this.maxCount,
    required this.displayName,
    required this.itemQuality,
    required this.itemIcon,
  });
}
