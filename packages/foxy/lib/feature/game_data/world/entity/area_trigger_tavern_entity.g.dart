// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_tavern_entity.dart';

final class BriefAreaTriggerTavernEntity {
  final int id;

  const BriefAreaTriggerTavernEntity({this.id = 0});

  factory BriefAreaTriggerTavernEntity.fromJson(Map<String, dynamic> json) {
    return BriefAreaTriggerTavernEntity(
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
        other is BriefAreaTriggerTavernEntity && id == other.id;
  }

  @override
  String toString() {
    return 'BriefAreaTriggerTavernEntity('
        'id: $id'
        ')';
  }
}

mixin _AreaTriggerTavernEntityMixin {
  @override
  int get hashCode {
    final self = this as AreaTriggerTavernEntity;
    return Object.hashAll([self.runtimeType, self.id, self.name, self.faction]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as AreaTriggerTavernEntity;
    return identical(self, other) ||
        other is AreaTriggerTavernEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.name == other.name &&
            self.faction == other.faction;
  }

  AreaTriggerTavernEntity copyWith({int? id, String? name, int? faction}) {
    final self = this as AreaTriggerTavernEntity;
    return AreaTriggerTavernEntity(
      id: id ?? self.id,
      name: name ?? self.name,
      faction: faction ?? self.faction,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as AreaTriggerTavernEntity;
    return {'id': self.id, 'name': self.name, 'faction': self.faction};
  }

  @override
  String toString() {
    final self = this as AreaTriggerTavernEntity;
    return 'AreaTriggerTavernEntity('
        'id: ${self.id}, '
        'name: ${self.name}, '
        'faction: ${self.faction}'
        ')';
  }

  static AreaTriggerTavernEntity fromJson(Map<String, dynamic> json) {
    return AreaTriggerTavernEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString(),
      faction: json['faction'] == true
          ? 1
          : json['faction'] == false
          ? 0
          : (json['faction'] as num?)?.toInt() ?? 0,
    );
  }
}
