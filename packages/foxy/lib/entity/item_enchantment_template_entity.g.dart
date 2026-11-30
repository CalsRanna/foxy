// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_enchantment_template_entity.dart';

final class BriefItemEnchantmentTemplateEntity {
  final int entry;
  final int ench;
  final double chance;
  final String propertyName;
  final String suffixName;
  final int propertyItemCount;
  final int suffixItemCount;
  final int itemCount;

  const BriefItemEnchantmentTemplateEntity({
    this.entry = 0,
    this.ench = 0,
    this.chance = 0.0,
    this.propertyName = '',
    this.suffixName = '',
    this.propertyItemCount = 0,
    this.suffixItemCount = 0,
    this.itemCount = 0,
  });

  factory BriefItemEnchantmentTemplateEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefItemEnchantmentTemplateEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      ench: json['ench'] == true
          ? 1
          : json['ench'] == false
          ? 0
          : (json['ench'] as num?)?.toInt() ?? 0,
      chance: (json['chance'] as num?)?.toDouble() ?? 0.0,
      propertyName: json['propertyName']?.toString() ?? '',
      suffixName: json['suffixName']?.toString() ?? '',
      propertyItemCount: json['propertyItemCount'] == true
          ? 1
          : json['propertyItemCount'] == false
          ? 0
          : (json['propertyItemCount'] as num?)?.toInt() ?? 0,
      suffixItemCount: json['suffixItemCount'] == true
          ? 1
          : json['suffixItemCount'] == false
          ? 0
          : (json['suffixItemCount'] as num?)?.toInt() ?? 0,
      itemCount: json['itemCount'] == true
          ? 1
          : json['itemCount'] == false
          ? 0
          : (json['itemCount'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([
    entry,
    ench,
    chance,
    propertyName,
    suffixName,
    propertyItemCount,
    suffixItemCount,
    itemCount,
  ]);

  ItemEnchantmentTemplateKey get key {
    return ItemEnchantmentTemplateKey(entry: entry, ench: ench);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefItemEnchantmentTemplateEntity &&
            entry == other.entry &&
            ench == other.ench &&
            chance == other.chance &&
            propertyName == other.propertyName &&
            suffixName == other.suffixName &&
            propertyItemCount == other.propertyItemCount &&
            suffixItemCount == other.suffixItemCount &&
            itemCount == other.itemCount;
  }

  @override
  String toString() {
    return 'BriefItemEnchantmentTemplateEntity('
        'entry: $entry, '
        'ench: $ench, '
        'chance: $chance, '
        'propertyName: $propertyName, '
        'suffixName: $suffixName, '
        'propertyItemCount: $propertyItemCount, '
        'suffixItemCount: $suffixItemCount, '
        'itemCount: $itemCount'
        ')';
  }
}

final class ItemEnchantmentTemplateKey {
  final int entry;
  final int ench;

  const ItemEnchantmentTemplateKey({required this.entry, required this.ench});

  factory ItemEnchantmentTemplateKey.fromEntity(
    ItemEnchantmentTemplateEntity entity,
  ) {
    return ItemEnchantmentTemplateKey(entry: entity.entry, ench: entity.ench);
  }

  @override
  int get hashCode => Object.hashAll([entry, ench]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ItemEnchantmentTemplateKey &&
            entry == other.entry &&
            ench == other.ench;
  }

  @override
  String toString() {
    return 'ItemEnchantmentTemplateKey('
        'entry: $entry, '
        'ench: $ench'
        ')';
  }
}

mixin _ItemEnchantmentTemplateEntityMixin {
  @override
  int get hashCode {
    final self = this as ItemEnchantmentTemplateEntity;
    return Object.hashAll([
      self.runtimeType,
      self.entry,
      self.ench,
      self.chance,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as ItemEnchantmentTemplateEntity;
    return identical(self, other) ||
        other is ItemEnchantmentTemplateEntity &&
            self.runtimeType == other.runtimeType &&
            self.entry == other.entry &&
            self.ench == other.ench &&
            self.chance == other.chance;
  }

  ItemEnchantmentTemplateEntity copyWith({
    int? entry,
    int? ench,
    double? chance,
  }) {
    final self = this as ItemEnchantmentTemplateEntity;
    return ItemEnchantmentTemplateEntity(
      entry: entry ?? self.entry,
      ench: ench ?? self.ench,
      chance: chance ?? self.chance,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as ItemEnchantmentTemplateEntity;
    return {'entry': self.entry, 'ench': self.ench, 'chance': self.chance};
  }

  @override
  String toString() {
    final self = this as ItemEnchantmentTemplateEntity;
    return 'ItemEnchantmentTemplateEntity('
        'entry: ${self.entry}, '
        'ench: ${self.ench}, '
        'chance: ${self.chance}'
        ')';
  }

  static ItemEnchantmentTemplateEntity fromJson(Map<String, dynamic> json) {
    return ItemEnchantmentTemplateEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      ench: json['ench'] == true
          ? 1
          : json['ench'] == false
          ? 0
          : (json['ench'] as num?)?.toInt() ?? 0,
      chance: (json['chance'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
