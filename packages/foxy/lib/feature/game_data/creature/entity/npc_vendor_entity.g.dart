// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'npc_vendor_entity.dart';

final class BriefNpcVendorEntity {
  final int entry;
  final int slot;
  final int item;
  final int maxcount;
  final int incrtime;
  final int extendedCost;
  final String creatureName;
  final String creatureLocaleName;
  final String itemName;
  final String itemLocaleName;
  final int itemQuality;
  final String itemIcon;

  const BriefNpcVendorEntity({
    this.entry = 0,
    this.slot = 0,
    this.item = 0,
    this.maxcount = 0,
    this.incrtime = 0,
    this.extendedCost = 0,
    this.creatureName = '',
    this.creatureLocaleName = '',
    this.itemName = '',
    this.itemLocaleName = '',
    this.itemQuality = 0,
    this.itemIcon = '',
  });

  factory BriefNpcVendorEntity.fromJson(Map<String, dynamic> json) {
    return BriefNpcVendorEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      slot: json['slot'] == true
          ? 1
          : json['slot'] == false
          ? 0
          : (json['slot'] as num?)?.toInt() ?? 0,
      item: json['item'] == true
          ? 1
          : json['item'] == false
          ? 0
          : (json['item'] as num?)?.toInt() ?? 0,
      maxcount: json['maxcount'] == true
          ? 1
          : json['maxcount'] == false
          ? 0
          : (json['maxcount'] as num?)?.toInt() ?? 0,
      incrtime: json['incrtime'] == true
          ? 1
          : json['incrtime'] == false
          ? 0
          : (json['incrtime'] as num?)?.toInt() ?? 0,
      extendedCost: json['ExtendedCost'] == true
          ? 1
          : json['ExtendedCost'] == false
          ? 0
          : (json['ExtendedCost'] as num?)?.toInt() ?? 0,
      creatureName: json['creatureName']?.toString() ?? '',
      creatureLocaleName: json['creatureLocaleName']?.toString() ?? '',
      itemName: json['itemName']?.toString() ?? '',
      itemLocaleName: json['itemLocaleName']?.toString() ?? '',
      itemQuality: json['itemQuality'] == true
          ? 1
          : json['itemQuality'] == false
          ? 0
          : (json['itemQuality'] as num?)?.toInt() ?? 0,
      itemIcon: json['itemIcon']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    entry,
    slot,
    item,
    maxcount,
    incrtime,
    extendedCost,
    creatureName,
    creatureLocaleName,
    itemName,
    itemLocaleName,
    itemQuality,
    itemIcon,
  ]);

  NpcVendorKey get key {
    return NpcVendorKey(entry: entry, item: item, extendedCost: extendedCost);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefNpcVendorEntity &&
            entry == other.entry &&
            slot == other.slot &&
            item == other.item &&
            maxcount == other.maxcount &&
            incrtime == other.incrtime &&
            extendedCost == other.extendedCost &&
            creatureName == other.creatureName &&
            creatureLocaleName == other.creatureLocaleName &&
            itemName == other.itemName &&
            itemLocaleName == other.itemLocaleName &&
            itemQuality == other.itemQuality &&
            itemIcon == other.itemIcon;
  }

  @override
  String toString() {
    return 'BriefNpcVendorEntity('
        'entry: $entry, '
        'slot: $slot, '
        'item: $item, '
        'maxcount: $maxcount, '
        'incrtime: $incrtime, '
        'extendedCost: $extendedCost, '
        'creatureName: $creatureName, '
        'creatureLocaleName: $creatureLocaleName, '
        'itemName: $itemName, '
        'itemLocaleName: $itemLocaleName, '
        'itemQuality: $itemQuality, '
        'itemIcon: $itemIcon'
        ')';
  }
}

final class NpcVendorKey {
  final int entry;
  final int item;
  final int extendedCost;

  const NpcVendorKey({
    required this.entry,
    required this.item,
    required this.extendedCost,
  });

  factory NpcVendorKey.fromEntity(NpcVendorEntity entity) {
    return NpcVendorKey(
      entry: entity.entry,
      item: entity.item,
      extendedCost: entity.extendedCost,
    );
  }

  @override
  int get hashCode => Object.hashAll([entry, item, extendedCost]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is NpcVendorKey &&
            entry == other.entry &&
            item == other.item &&
            extendedCost == other.extendedCost;
  }

  @override
  String toString() {
    return 'NpcVendorKey('
        'entry: $entry, '
        'item: $item, '
        'extendedCost: $extendedCost'
        ')';
  }
}

mixin _NpcVendorEntityMixin {
  @override
  int get hashCode {
    final self = this as NpcVendorEntity;
    return Object.hashAll([
      self.runtimeType,
      self.entry,
      self.slot,
      self.item,
      self.maxcount,
      self.incrtime,
      self.extendedCost,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as NpcVendorEntity;
    return identical(self, other) ||
        other is NpcVendorEntity &&
            self.runtimeType == other.runtimeType &&
            self.entry == other.entry &&
            self.slot == other.slot &&
            self.item == other.item &&
            self.maxcount == other.maxcount &&
            self.incrtime == other.incrtime &&
            self.extendedCost == other.extendedCost &&
            self.verifiedBuild == other.verifiedBuild;
  }

  NpcVendorEntity copyWith({
    int? entry,
    int? slot,
    int? item,
    int? maxcount,
    int? incrtime,
    int? extendedCost,
    int? verifiedBuild,
  }) {
    final self = this as NpcVendorEntity;
    return NpcVendorEntity(
      entry: entry ?? self.entry,
      slot: slot ?? self.slot,
      item: item ?? self.item,
      maxcount: maxcount ?? self.maxcount,
      incrtime: incrtime ?? self.incrtime,
      extendedCost: extendedCost ?? self.extendedCost,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as NpcVendorEntity;
    return {
      'entry': self.entry,
      'slot': self.slot,
      'item': self.item,
      'maxcount': self.maxcount,
      'incrtime': self.incrtime,
      'ExtendedCost': self.extendedCost,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as NpcVendorEntity;
    return 'NpcVendorEntity('
        'entry: ${self.entry}, '
        'slot: ${self.slot}, '
        'item: ${self.item}, '
        'maxcount: ${self.maxcount}, '
        'incrtime: ${self.incrtime}, '
        'extendedCost: ${self.extendedCost}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static NpcVendorEntity fromJson(Map<String, dynamic> json) {
    return NpcVendorEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      slot: json['slot'] == true
          ? 1
          : json['slot'] == false
          ? 0
          : (json['slot'] as num?)?.toInt() ?? 0,
      item: json['item'] == true
          ? 1
          : json['item'] == false
          ? 0
          : (json['item'] as num?)?.toInt() ?? 0,
      maxcount: json['maxcount'] == true
          ? 1
          : json['maxcount'] == false
          ? 0
          : (json['maxcount'] as num?)?.toInt() ?? 0,
      incrtime: json['incrtime'] == true
          ? 1
          : json['incrtime'] == false
          ? 0
          : (json['incrtime'] as num?)?.toInt() ?? 0,
      extendedCost: json['ExtendedCost'] == true
          ? 1
          : json['ExtendedCost'] == false
          ? 0
          : (json['ExtendedCost'] as num?)?.toInt() ?? 0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
