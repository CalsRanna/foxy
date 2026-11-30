import 'package:foxy_annotation/entity_annotations.dart';

part 'item_enchantment_template_entity.g.dart';

enum ItemEnchantmentKind { randomProperty, randomSuffix }

enum ItemEnchantmentReferenceKind {
  unbound,
  randomProperty,
  randomSuffix,
  conflict,
}

/// Item enchantment template — maps to the item_enchantment_template table
/// (composite key: entry + ench).
@FoxyBriefEntity()
@FoxyBriefField.text('propertyName')
@FoxyBriefField.text('suffixName')
@FoxyBriefField.integer('propertyItemCount')
@FoxyBriefField.integer('suffixItemCount')
@FoxyBriefField.integer('itemCount')
@FoxyFullEntity()
class ItemEnchantmentTemplateEntity with _ItemEnchantmentTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  // References ItemRandomProperties.dbc or ItemRandomSuffix.dbc depending on
  // whether the owning item uses RandomProperty or RandomSuffix.
  @FoxyBriefField()
  @FoxyFullField('ench', key: true)
  final int ench;

  @FoxyBriefField()
  @FoxyFullField('chance')
  final double chance;

  const ItemEnchantmentTemplateEntity({
    this.entry = 0,
    this.ench = 0,
    this.chance = 0,
  });

  factory ItemEnchantmentTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _ItemEnchantmentTemplateEntityMixin.fromJson(json);
}

extension BriefItemEnchantmentTemplateEntityDisplay
    on BriefItemEnchantmentTemplateEntity {
  String get displayName => switch (referenceKind) {
    ItemEnchantmentReferenceKind.randomProperty =>
      propertyName.isNotEmpty ? propertyName : '-',
    ItemEnchantmentReferenceKind.randomSuffix =>
      suffixName.isNotEmpty ? suffixName : '-',
    ItemEnchantmentReferenceKind.unbound ||
    ItemEnchantmentReferenceKind.conflict => _ambiguousName,
  };

  ItemEnchantmentReferenceKind get referenceKind {
    final hasProperty = propertyItemCount > 0;
    final hasSuffix = suffixItemCount > 0;
    if (hasProperty && hasSuffix) return ItemEnchantmentReferenceKind.conflict;
    if (hasProperty) return ItemEnchantmentReferenceKind.randomProperty;
    if (hasSuffix) return ItemEnchantmentReferenceKind.randomSuffix;
    return ItemEnchantmentReferenceKind.unbound;
  }

  String get referenceKindLabel => switch (referenceKind) {
    ItemEnchantmentReferenceKind.randomProperty => '随机属性',
    ItemEnchantmentReferenceKind.randomSuffix => '随机后缀',
    ItemEnchantmentReferenceKind.conflict => '冲突',
    ItemEnchantmentReferenceKind.unbound => '未绑定',
  };

  String get _ambiguousName {
    if (propertyName.isEmpty && suffixName.isEmpty) return '-';
    if (propertyName.isEmpty) return suffixName;
    if (suffixName.isEmpty) return propertyName;
    if (propertyName == suffixName) return propertyName;
    return '$propertyName / $suffixName';
  }
}
