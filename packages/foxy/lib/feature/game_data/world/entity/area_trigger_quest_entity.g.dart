// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_quest_entity.dart';

final class BriefAreaTriggerQuestEntity {
  final int id;

  const BriefAreaTriggerQuestEntity({this.id = 0});

  factory BriefAreaTriggerQuestEntity.fromJson(Map<String, dynamic> json) {
    return BriefAreaTriggerQuestEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([id]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefAreaTriggerQuestEntity && id == other.id;
  }

  @override
  String toString() {
    return 'BriefAreaTriggerQuestEntity('
        'id: $id'
        ')';
  }
}

mixin _AreaTriggerQuestEntityMixin {
  @override
  int get hashCode {
    final self = this as AreaTriggerQuestEntity;
    return Object.hashAll([self.runtimeType, self.id, self.quest]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as AreaTriggerQuestEntity;
    return identical(self, other) ||
        other is AreaTriggerQuestEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.quest == other.quest;
  }

  AreaTriggerQuestEntity copyWith({int? id, int? quest}) {
    final self = this as AreaTriggerQuestEntity;
    return AreaTriggerQuestEntity(
      id: id ?? self.id,
      quest: quest ?? self.quest,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as AreaTriggerQuestEntity;
    return {'id': self.id, 'quest': self.quest};
  }

  @override
  String toString() {
    final self = this as AreaTriggerQuestEntity;
    return 'AreaTriggerQuestEntity('
        'id: ${self.id}, '
        'quest: ${self.quest}'
        ')';
  }

  static AreaTriggerQuestEntity fromJson(Map<String, dynamic> json) {
    return AreaTriggerQuestEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      quest: json['quest'] == true
          ? 1
          : json['quest'] == false
          ? 0
          : (json['quest'] as num?)?.toInt() ?? 0,
    );
  }
}
