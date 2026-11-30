// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_prerequisite_entity.dart';

final class BriefGameEventPrerequisiteEntity {
  final int eventEntry;
  final int prerequisiteEvent;
  final String prerequisiteDescription;

  const BriefGameEventPrerequisiteEntity({
    this.eventEntry = 0,
    this.prerequisiteEvent = 0,
    this.prerequisiteDescription = '',
  });

  factory BriefGameEventPrerequisiteEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameEventPrerequisiteEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      prerequisiteEvent: json['prerequisite_event'] == true
          ? 1
          : json['prerequisite_event'] == false
          ? 0
          : (json['prerequisite_event'] as num?)?.toInt() ?? 0,
      prerequisiteDescription:
          json['prerequisiteDescription']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([eventEntry, prerequisiteEvent, prerequisiteDescription]);

  GameEventPrerequisiteKey get key {
    return GameEventPrerequisiteKey(
      eventEntry: eventEntry,
      prerequisiteEvent: prerequisiteEvent,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventPrerequisiteEntity &&
            eventEntry == other.eventEntry &&
            prerequisiteEvent == other.prerequisiteEvent &&
            prerequisiteDescription == other.prerequisiteDescription;
  }

  @override
  String toString() {
    return 'BriefGameEventPrerequisiteEntity('
        'eventEntry: $eventEntry, '
        'prerequisiteEvent: $prerequisiteEvent, '
        'prerequisiteDescription: $prerequisiteDescription'
        ')';
  }
}

final class GameEventPrerequisiteKey {
  final int eventEntry;
  final int prerequisiteEvent;

  const GameEventPrerequisiteKey({
    required this.eventEntry,
    required this.prerequisiteEvent,
  });

  factory GameEventPrerequisiteKey.fromEntity(
    GameEventPrerequisiteEntity entity,
  ) {
    return GameEventPrerequisiteKey(
      eventEntry: entity.eventEntry,
      prerequisiteEvent: entity.prerequisiteEvent,
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, prerequisiteEvent]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventPrerequisiteKey &&
            eventEntry == other.eventEntry &&
            prerequisiteEvent == other.prerequisiteEvent;
  }

  @override
  String toString() {
    return 'GameEventPrerequisiteKey('
        'eventEntry: $eventEntry, '
        'prerequisiteEvent: $prerequisiteEvent'
        ')';
  }
}

mixin _GameEventPrerequisiteEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventPrerequisiteEntity;
    return Object.hashAll([
      self.runtimeType,
      self.eventEntry,
      self.prerequisiteEvent,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventPrerequisiteEntity;
    return identical(self, other) ||
        other is GameEventPrerequisiteEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.prerequisiteEvent == other.prerequisiteEvent;
  }

  GameEventPrerequisiteEntity copyWith({
    int? eventEntry,
    int? prerequisiteEvent,
  }) {
    final self = this as GameEventPrerequisiteEntity;
    return GameEventPrerequisiteEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      prerequisiteEvent: prerequisiteEvent ?? self.prerequisiteEvent,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventPrerequisiteEntity;
    return {
      'eventEntry': self.eventEntry,
      'prerequisite_event': self.prerequisiteEvent,
    };
  }

  @override
  String toString() {
    final self = this as GameEventPrerequisiteEntity;
    return 'GameEventPrerequisiteEntity('
        'eventEntry: ${self.eventEntry}, '
        'prerequisiteEvent: ${self.prerequisiteEvent}'
        ')';
  }

  static GameEventPrerequisiteEntity fromJson(Map<String, dynamic> json) {
    return GameEventPrerequisiteEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      prerequisiteEvent: json['prerequisite_event'] == true
          ? 1
          : json['prerequisite_event'] == false
          ? 0
          : (json['prerequisite_event'] as num?)?.toInt() ?? 0,
    );
  }
}
