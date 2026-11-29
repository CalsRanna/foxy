import 'package:foxy/entity/item_enchantment_template_entity.dart';

/// Item-enchantment-template list display model (includes the enchantment
/// names from the linked DBC tables).
class BriefItemEnchantmentTemplateEntity {
  final int entry;
  final int ench;
  final double chance;
  final String name;
  final String propertyName;
  final String suffixName;
  final String enchantment1Name;
  final String enchantment2Name;
  final String enchantment3Name;
  final String enchantment4Name;
  final String enchantment5Name;
  final ItemEnchantmentKind kind;
  final int itemCount;

  const BriefItemEnchantmentTemplateEntity({
    this.entry = 0,
    this.ench = 0,
    this.chance = 0,
    this.name = '',
    this.propertyName = '',
    this.suffixName = '',
    this.enchantment1Name = '',
    this.enchantment2Name = '',
    this.enchantment3Name = '',
    this.enchantment4Name = '',
    this.enchantment5Name = '',
    this.kind = ItemEnchantmentKind.randomProperty,
    this.itemCount = 0,
  });

  factory BriefItemEnchantmentTemplateEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    final propertyName = (json['propertyName'] ?? '').toString();
    final suffixName = (json['suffixName'] ?? '').toString();
    final rawName = (json['name'] ?? '').toString();
    return BriefItemEnchantmentTemplateEntity(
      entry: json['entry'] ?? 0,
      ench: json['ench'] ?? 0,
      chance: ((json['chance'] ?? 0) as num).toDouble(),
      name: rawName.isNotEmpty
          ? rawName
          : (propertyName.isNotEmpty ? propertyName : suffixName),
      propertyName: propertyName,
      suffixName: suffixName,
      enchantment1Name: json['Enchantment_1'] ?? '',
      enchantment2Name: json['Enchantment_2'] ?? '',
      enchantment3Name: json['Enchantment_3'] ?? '',
      enchantment4Name: json['Enchantment_4'] ?? '',
      enchantment5Name: json['Enchantment_5'] ?? '',
      kind: json['kind'] == ItemEnchantmentKind.randomSuffix.name
          ? ItemEnchantmentKind.randomSuffix
          : ItemEnchantmentKind.randomProperty,
      itemCount: json['ItemCount'] ?? 0,
    );
  }

  ItemEnchantmentTemplateKey get key =>
      ItemEnchantmentTemplateKey(entry: entry, ench: ench);
}
