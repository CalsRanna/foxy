// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_access_template_entity.dart';

final class BriefDungeonAccessTemplateEntity {
  final int id;
  final int? mapId;
  final int difficulty;
  final int? minLevel;
  final int? maxLevel;
  final int? minAvgItemLevel;
  final String? comment;
  final String mapName;

  const BriefDungeonAccessTemplateEntity({
    this.id = 0,
    this.mapId,
    this.difficulty = 0,
    this.minLevel,
    this.maxLevel,
    this.minAvgItemLevel,
    this.comment,
    this.mapName = '',
  });

  factory BriefDungeonAccessTemplateEntity.fromJson(Map<String, dynamic> json) {
    return BriefDungeonAccessTemplateEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      mapId: json['map_id'] == true
          ? 1
          : json['map_id'] == false
          ? 0
          : (json['map_id'] as num?)?.toInt(),
      difficulty: json['difficulty'] == true
          ? 1
          : json['difficulty'] == false
          ? 0
          : (json['difficulty'] as num?)?.toInt() ?? 0,
      minLevel: json['min_level'] == true
          ? 1
          : json['min_level'] == false
          ? 0
          : (json['min_level'] as num?)?.toInt(),
      maxLevel: json['max_level'] == true
          ? 1
          : json['max_level'] == false
          ? 0
          : (json['max_level'] as num?)?.toInt(),
      minAvgItemLevel: json['min_avg_item_level'] == true
          ? 1
          : json['min_avg_item_level'] == false
          ? 0
          : (json['min_avg_item_level'] as num?)?.toInt(),
      comment: json['comment']?.toString(),
      mapName: json['mapName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    mapId,
    difficulty,
    minLevel,
    maxLevel,
    minAvgItemLevel,
    comment,
    mapName,
  ]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefDungeonAccessTemplateEntity &&
            id == other.id &&
            mapId == other.mapId &&
            difficulty == other.difficulty &&
            minLevel == other.minLevel &&
            maxLevel == other.maxLevel &&
            minAvgItemLevel == other.minAvgItemLevel &&
            comment == other.comment &&
            mapName == other.mapName;
  }

  @override
  String toString() {
    return 'BriefDungeonAccessTemplateEntity('
        'id: $id, '
        'mapId: $mapId, '
        'difficulty: $difficulty, '
        'minLevel: $minLevel, '
        'maxLevel: $maxLevel, '
        'minAvgItemLevel: $minAvgItemLevel, '
        'comment: $comment, '
        'mapName: $mapName'
        ')';
  }
}

mixin _DungeonAccessTemplateEntityMixin {
  @override
  int get hashCode {
    final self = this as DungeonAccessTemplateEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.mapId,
      self.difficulty,
      self.minLevel,
      self.maxLevel,
      self.minAvgItemLevel,
      self.comment,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as DungeonAccessTemplateEntity;
    return identical(self, other) ||
        other is DungeonAccessTemplateEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.mapId == other.mapId &&
            self.difficulty == other.difficulty &&
            self.minLevel == other.minLevel &&
            self.maxLevel == other.maxLevel &&
            self.minAvgItemLevel == other.minAvgItemLevel &&
            self.comment == other.comment;
  }

  DungeonAccessTemplateEntity copyWith({
    int? id,
    int? mapId,
    int? difficulty,
    int? minLevel,
    int? maxLevel,
    int? minAvgItemLevel,
    String? comment,
  }) {
    final self = this as DungeonAccessTemplateEntity;
    return DungeonAccessTemplateEntity(
      id: id ?? self.id,
      mapId: mapId ?? self.mapId,
      difficulty: difficulty ?? self.difficulty,
      minLevel: minLevel ?? self.minLevel,
      maxLevel: maxLevel ?? self.maxLevel,
      minAvgItemLevel: minAvgItemLevel ?? self.minAvgItemLevel,
      comment: comment ?? self.comment,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as DungeonAccessTemplateEntity;
    return {
      'id': self.id,
      'map_id': self.mapId,
      'difficulty': self.difficulty,
      'min_level': self.minLevel,
      'max_level': self.maxLevel,
      'min_avg_item_level': self.minAvgItemLevel,
      'comment': self.comment,
    };
  }

  @override
  String toString() {
    final self = this as DungeonAccessTemplateEntity;
    return 'DungeonAccessTemplateEntity('
        'id: ${self.id}, '
        'mapId: ${self.mapId}, '
        'difficulty: ${self.difficulty}, '
        'minLevel: ${self.minLevel}, '
        'maxLevel: ${self.maxLevel}, '
        'minAvgItemLevel: ${self.minAvgItemLevel}, '
        'comment: ${self.comment}'
        ')';
  }

  static DungeonAccessTemplateEntity fromJson(Map<String, dynamic> json) {
    return DungeonAccessTemplateEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      mapId: json['map_id'] == true
          ? 1
          : json['map_id'] == false
          ? 0
          : (json['map_id'] as num?)?.toInt(),
      difficulty: json['difficulty'] == true
          ? 1
          : json['difficulty'] == false
          ? 0
          : (json['difficulty'] as num?)?.toInt() ?? 0,
      minLevel: json['min_level'] == true
          ? 1
          : json['min_level'] == false
          ? 0
          : (json['min_level'] as num?)?.toInt(),
      maxLevel: json['max_level'] == true
          ? 1
          : json['max_level'] == false
          ? 0
          : (json['max_level'] as num?)?.toInt(),
      minAvgItemLevel: json['min_avg_item_level'] == true
          ? 1
          : json['min_avg_item_level'] == false
          ? 0
          : (json['min_avg_item_level'] as num?)?.toInt(),
      comment: json['comment']?.toString(),
    );
  }
}
