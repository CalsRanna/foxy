// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_tele_entity.dart';

final class BriefGameTeleEntity {
  final int id;
  final double positionX;
  final double positionY;
  final double positionZ;
  final double orientation;
  final int map;
  final String name;
  final String mapName;

  const BriefGameTeleEntity({
    this.id = 0,
    this.positionX = 0.0,
    this.positionY = 0.0,
    this.positionZ = 0.0,
    this.orientation = 0.0,
    this.map = 0,
    this.name = '',
    this.mapName = '',
  });

  factory BriefGameTeleEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameTeleEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      orientation: (json['orientation'] as num?)?.toDouble() ?? 0.0,
      map: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      mapName: json['mapName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    positionX,
    positionY,
    positionZ,
    orientation,
    map,
    name,
    mapName,
  ]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameTeleEntity &&
            id == other.id &&
            positionX == other.positionX &&
            positionY == other.positionY &&
            positionZ == other.positionZ &&
            orientation == other.orientation &&
            map == other.map &&
            name == other.name &&
            mapName == other.mapName;
  }

  @override
  String toString() {
    return 'BriefGameTeleEntity('
        'id: $id, '
        'positionX: $positionX, '
        'positionY: $positionY, '
        'positionZ: $positionZ, '
        'orientation: $orientation, '
        'map: $map, '
        'name: $name, '
        'mapName: $mapName'
        ')';
  }
}

mixin _GameTeleEntityMixin {
  @override
  int get hashCode {
    final self = this as GameTeleEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.positionX,
      self.positionY,
      self.positionZ,
      self.orientation,
      self.map,
      self.name,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameTeleEntity;
    return identical(self, other) ||
        other is GameTeleEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.positionX == other.positionX &&
            self.positionY == other.positionY &&
            self.positionZ == other.positionZ &&
            self.orientation == other.orientation &&
            self.map == other.map &&
            self.name == other.name;
  }

  GameTeleEntity copyWith({
    int? id,
    double? positionX,
    double? positionY,
    double? positionZ,
    double? orientation,
    int? map,
    String? name,
  }) {
    final self = this as GameTeleEntity;
    return GameTeleEntity(
      id: id ?? self.id,
      positionX: positionX ?? self.positionX,
      positionY: positionY ?? self.positionY,
      positionZ: positionZ ?? self.positionZ,
      orientation: orientation ?? self.orientation,
      map: map ?? self.map,
      name: name ?? self.name,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameTeleEntity;
    return {
      'id': self.id,
      'position_x': self.positionX,
      'position_y': self.positionY,
      'position_z': self.positionZ,
      'orientation': self.orientation,
      'map': self.map,
      'name': self.name,
    };
  }

  @override
  String toString() {
    final self = this as GameTeleEntity;
    return 'GameTeleEntity('
        'id: ${self.id}, '
        'positionX: ${self.positionX}, '
        'positionY: ${self.positionY}, '
        'positionZ: ${self.positionZ}, '
        'orientation: ${self.orientation}, '
        'map: ${self.map}, '
        'name: ${self.name}'
        ')';
  }

  static GameTeleEntity fromJson(Map<String, dynamic> json) {
    return GameTeleEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      orientation: (json['orientation'] as num?)?.toDouble() ?? 0.0,
      map: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }
}
