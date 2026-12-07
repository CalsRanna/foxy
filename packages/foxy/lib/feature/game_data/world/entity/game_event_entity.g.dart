// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_entity.dart';

final class BriefGameEventEntity {
  final int eventEntry;
  final String startTime;
  final String endTime;
  final int occurence;
  final int length;
  final int holiday;
  final String description;
  final int worldEvent;

  const BriefGameEventEntity({
    this.eventEntry = 0,
    this.startTime = '',
    this.endTime = '',
    this.occurence = 5184000,
    this.length = 2592000,
    this.holiday = 0,
    this.description = '',
    this.worldEvent = 0,
  });

  factory BriefGameEventEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameEventEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      startTime: json['start_time']?.toString() ?? '',
      endTime: json['end_time']?.toString() ?? '',
      occurence: json['occurence'] == true
          ? 1
          : json['occurence'] == false
          ? 0
          : (json['occurence'] as num?)?.toInt() ?? 5184000,
      length: json['length'] == true
          ? 1
          : json['length'] == false
          ? 0
          : (json['length'] as num?)?.toInt() ?? 2592000,
      holiday: json['holiday'] == true
          ? 1
          : json['holiday'] == false
          ? 0
          : (json['holiday'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
      worldEvent: json['world_event'] == true
          ? 1
          : json['world_event'] == false
          ? 0
          : (json['world_event'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([
    eventEntry,
    startTime,
    endTime,
    occurence,
    length,
    holiday,
    description,
    worldEvent,
  ]);

  int get key => eventEntry;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventEntity &&
            eventEntry == other.eventEntry &&
            startTime == other.startTime &&
            endTime == other.endTime &&
            occurence == other.occurence &&
            length == other.length &&
            holiday == other.holiday &&
            description == other.description &&
            worldEvent == other.worldEvent;
  }

  @override
  String toString() {
    return 'BriefGameEventEntity('
        'eventEntry: $eventEntry, '
        'startTime: $startTime, '
        'endTime: $endTime, '
        'occurence: $occurence, '
        'length: $length, '
        'holiday: $holiday, '
        'description: $description, '
        'worldEvent: $worldEvent'
        ')';
  }
}

mixin _GameEventEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventEntity;
    return Object.hashAll([
      self.runtimeType,
      self.eventEntry,
      self.startTime,
      self.endTime,
      self.occurence,
      self.length,
      self.holiday,
      self.holidayStage,
      self.description,
      self.worldEvent,
      self.announce,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventEntity;
    return identical(self, other) ||
        other is GameEventEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.startTime == other.startTime &&
            self.endTime == other.endTime &&
            self.occurence == other.occurence &&
            self.length == other.length &&
            self.holiday == other.holiday &&
            self.holidayStage == other.holidayStage &&
            self.description == other.description &&
            self.worldEvent == other.worldEvent &&
            self.announce == other.announce;
  }

  GameEventEntity copyWith({
    int? eventEntry,
    String? startTime,
    String? endTime,
    int? occurence,
    int? length,
    int? holiday,
    int? holidayStage,
    String? description,
    int? worldEvent,
    int? announce,
  }) {
    final self = this as GameEventEntity;
    return GameEventEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      startTime: startTime ?? self.startTime,
      endTime: endTime ?? self.endTime,
      occurence: occurence ?? self.occurence,
      length: length ?? self.length,
      holiday: holiday ?? self.holiday,
      holidayStage: holidayStage ?? self.holidayStage,
      description: description ?? self.description,
      worldEvent: worldEvent ?? self.worldEvent,
      announce: announce ?? self.announce,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventEntity;
    return {
      'eventEntry': self.eventEntry,
      'start_time': self.startTime,
      'end_time': self.endTime,
      'occurence': self.occurence,
      'length': self.length,
      'holiday': self.holiday,
      'holidayStage': self.holidayStage,
      'description': self.description,
      'world_event': self.worldEvent,
      'announce': self.announce,
    };
  }

  @override
  String toString() {
    final self = this as GameEventEntity;
    return 'GameEventEntity('
        'eventEntry: ${self.eventEntry}, '
        'startTime: ${self.startTime}, '
        'endTime: ${self.endTime}, '
        'occurence: ${self.occurence}, '
        'length: ${self.length}, '
        'holiday: ${self.holiday}, '
        'holidayStage: ${self.holidayStage}, '
        'description: ${self.description}, '
        'worldEvent: ${self.worldEvent}, '
        'announce: ${self.announce}'
        ')';
  }

  static GameEventEntity fromJson(Map<String, dynamic> json) {
    return GameEventEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      startTime: json['start_time']?.toString() ?? '',
      endTime: json['end_time']?.toString() ?? '',
      occurence: json['occurence'] == true
          ? 1
          : json['occurence'] == false
          ? 0
          : (json['occurence'] as num?)?.toInt() ?? 5184000,
      length: json['length'] == true
          ? 1
          : json['length'] == false
          ? 0
          : (json['length'] as num?)?.toInt() ?? 2592000,
      holiday: json['holiday'] == true
          ? 1
          : json['holiday'] == false
          ? 0
          : (json['holiday'] as num?)?.toInt() ?? 0,
      holidayStage: json['holidayStage'] == true
          ? 1
          : json['holidayStage'] == false
          ? 0
          : (json['holidayStage'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
      worldEvent: json['world_event'] == true
          ? 1
          : json['world_event'] == false
          ? 0
          : (json['world_event'] as num?)?.toInt() ?? 0,
      announce: json['announce'] == true
          ? 1
          : json['announce'] == false
          ? 0
          : (json['announce'] as num?)?.toInt() ?? 2,
    );
  }
}
