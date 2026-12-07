// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_quest_entity.dart';

final class BriefPoolQuestEntity {
  final int entry;
  final int poolEntry;
  final String description;
  final String questTitle;

  const BriefPoolQuestEntity({
    this.entry = 0,
    this.poolEntry = 0,
    this.description = '',
    this.questTitle = '',
  });

  factory BriefPoolQuestEntity.fromJson(Map<String, dynamic> json) {
    return BriefPoolQuestEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      poolEntry: json['pool_entry'] == true
          ? 1
          : json['pool_entry'] == false
          ? 0
          : (json['pool_entry'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
      questTitle: json['questTitle']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([entry, poolEntry, description, questTitle]);

  PoolQuestKey get key {
    return PoolQuestKey(entry: entry, poolEntry: poolEntry);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefPoolQuestEntity &&
            entry == other.entry &&
            poolEntry == other.poolEntry &&
            description == other.description &&
            questTitle == other.questTitle;
  }

  @override
  String toString() {
    return 'BriefPoolQuestEntity('
        'entry: $entry, '
        'poolEntry: $poolEntry, '
        'description: $description, '
        'questTitle: $questTitle'
        ')';
  }
}

final class PoolQuestKey {
  final int entry;
  final int poolEntry;

  const PoolQuestKey({required this.entry, required this.poolEntry});

  factory PoolQuestKey.fromEntity(PoolQuestEntity entity) {
    return PoolQuestKey(entry: entity.entry, poolEntry: entity.poolEntry);
  }

  @override
  int get hashCode => Object.hashAll([entry, poolEntry]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PoolQuestKey &&
            entry == other.entry &&
            poolEntry == other.poolEntry;
  }

  @override
  String toString() {
    return 'PoolQuestKey('
        'entry: $entry, '
        'poolEntry: $poolEntry'
        ')';
  }
}

mixin _PoolQuestEntityMixin {
  @override
  int get hashCode {
    final self = this as PoolQuestEntity;
    return Object.hashAll([
      self.runtimeType,
      self.entry,
      self.poolEntry,
      self.description,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as PoolQuestEntity;
    return identical(self, other) ||
        other is PoolQuestEntity &&
            self.runtimeType == other.runtimeType &&
            self.entry == other.entry &&
            self.poolEntry == other.poolEntry &&
            self.description == other.description;
  }

  PoolQuestEntity copyWith({int? entry, int? poolEntry, String? description}) {
    final self = this as PoolQuestEntity;
    return PoolQuestEntity(
      entry: entry ?? self.entry,
      poolEntry: poolEntry ?? self.poolEntry,
      description: description ?? self.description,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as PoolQuestEntity;
    return {
      'entry': self.entry,
      'pool_entry': self.poolEntry,
      'description': self.description,
    };
  }

  @override
  String toString() {
    final self = this as PoolQuestEntity;
    return 'PoolQuestEntity('
        'entry: ${self.entry}, '
        'poolEntry: ${self.poolEntry}, '
        'description: ${self.description}'
        ')';
  }

  static PoolQuestEntity fromJson(Map<String, dynamic> json) {
    return PoolQuestEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      poolEntry: json['pool_entry'] == true
          ? 1
          : json['pool_entry'] == false
          ? 0
          : (json['pool_entry'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
    );
  }
}
