// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_npc_vendor_entity.dart';

final class BriefGameEventNpcVendorEntity {
  final int eventEntry;
  final int guid;
  final int slot;
  final int item;
  final int maxcount;
  final int incrtime;
  final int extendedCost;
  final int creatureId;
  final String creatureName;
  final String itemName;

  const BriefGameEventNpcVendorEntity({
    this.eventEntry = 0,
    this.guid = 0,
    this.slot = 0,
    this.item = 0,
    this.maxcount = 0,
    this.incrtime = 0,
    this.extendedCost = 0,
    this.creatureId = 0,
    this.creatureName = '',
    this.itemName = '',
  });

  factory BriefGameEventNpcVendorEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameEventNpcVendorEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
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
      creatureId: json['creatureId'] == true
          ? 1
          : json['creatureId'] == false
          ? 0
          : (json['creatureId'] as num?)?.toInt() ?? 0,
      creatureName: json['creatureName']?.toString() ?? '',
      itemName: json['itemName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    eventEntry,
    guid,
    slot,
    item,
    maxcount,
    incrtime,
    extendedCost,
    creatureId,
    creatureName,
    itemName,
  ]);

  GameEventNpcVendorKey get key {
    return GameEventNpcVendorKey(
      eventEntry: eventEntry,
      guid: guid,
      item: item,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventNpcVendorEntity &&
            eventEntry == other.eventEntry &&
            guid == other.guid &&
            slot == other.slot &&
            item == other.item &&
            maxcount == other.maxcount &&
            incrtime == other.incrtime &&
            extendedCost == other.extendedCost &&
            creatureId == other.creatureId &&
            creatureName == other.creatureName &&
            itemName == other.itemName;
  }

  @override
  String toString() {
    return 'BriefGameEventNpcVendorEntity('
        'eventEntry: $eventEntry, '
        'guid: $guid, '
        'slot: $slot, '
        'item: $item, '
        'maxcount: $maxcount, '
        'incrtime: $incrtime, '
        'extendedCost: $extendedCost, '
        'creatureId: $creatureId, '
        'creatureName: $creatureName, '
        'itemName: $itemName'
        ')';
  }
}

final class GameEventNpcVendorKey {
  final int eventEntry;
  final int guid;
  final int item;

  const GameEventNpcVendorKey({
    required this.eventEntry,
    required this.guid,
    required this.item,
  });

  factory GameEventNpcVendorKey.fromEntity(GameEventNpcVendorEntity entity) {
    return GameEventNpcVendorKey(
      eventEntry: entity.eventEntry,
      guid: entity.guid,
      item: entity.item,
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, guid, item]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventNpcVendorKey &&
            eventEntry == other.eventEntry &&
            guid == other.guid &&
            item == other.item;
  }

  @override
  String toString() {
    return 'GameEventNpcVendorKey('
        'eventEntry: $eventEntry, '
        'guid: $guid, '
        'item: $item'
        ')';
  }
}

mixin _GameEventNpcVendorEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventNpcVendorEntity;
    return Object.hashAll([
      self.runtimeType,
      self.eventEntry,
      self.guid,
      self.slot,
      self.item,
      self.maxcount,
      self.incrtime,
      self.extendedCost,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventNpcVendorEntity;
    return identical(self, other) ||
        other is GameEventNpcVendorEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.guid == other.guid &&
            self.slot == other.slot &&
            self.item == other.item &&
            self.maxcount == other.maxcount &&
            self.incrtime == other.incrtime &&
            self.extendedCost == other.extendedCost;
  }

  GameEventNpcVendorEntity copyWith({
    int? eventEntry,
    int? guid,
    int? slot,
    int? item,
    int? maxcount,
    int? incrtime,
    int? extendedCost,
  }) {
    final self = this as GameEventNpcVendorEntity;
    return GameEventNpcVendorEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      guid: guid ?? self.guid,
      slot: slot ?? self.slot,
      item: item ?? self.item,
      maxcount: maxcount ?? self.maxcount,
      incrtime: incrtime ?? self.incrtime,
      extendedCost: extendedCost ?? self.extendedCost,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventNpcVendorEntity;
    return {
      'eventEntry': self.eventEntry,
      'guid': self.guid,
      'slot': self.slot,
      'item': self.item,
      'maxcount': self.maxcount,
      'incrtime': self.incrtime,
      'ExtendedCost': self.extendedCost,
    };
  }

  @override
  String toString() {
    final self = this as GameEventNpcVendorEntity;
    return 'GameEventNpcVendorEntity('
        'eventEntry: ${self.eventEntry}, '
        'guid: ${self.guid}, '
        'slot: ${self.slot}, '
        'item: ${self.item}, '
        'maxcount: ${self.maxcount}, '
        'incrtime: ${self.incrtime}, '
        'extendedCost: ${self.extendedCost}'
        ')';
  }

  static GameEventNpcVendorEntity fromJson(Map<String, dynamic> json) {
    return GameEventNpcVendorEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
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
    );
  }
}
