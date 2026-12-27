// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_entity.dart';

final class BriefAreaTriggerEntity {
  final int entry;
  final int map;
  final double x;
  final double y;
  final double z;
  final double radius;
  final String mapName;

  const BriefAreaTriggerEntity({
    this.entry = 0,
    this.map = 0,
    this.x = 0.0,
    this.y = 0.0,
    this.z = 0.0,
    this.radius = 0.0,
    this.mapName = '',
  });

  factory BriefAreaTriggerEntity.fromJson(Map<String, dynamic> json) {
    return BriefAreaTriggerEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      map: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      x: (json['x'] as num?)?.toDouble() ?? 0.0,
      y: (json['y'] as num?)?.toDouble() ?? 0.0,
      z: (json['z'] as num?)?.toDouble() ?? 0.0,
      radius: (json['radius'] as num?)?.toDouble() ?? 0.0,
      mapName: json['mapName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([entry, map, x, y, z, radius, mapName]);

  int get key => entry;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefAreaTriggerEntity &&
            entry == other.entry &&
            map == other.map &&
            x == other.x &&
            y == other.y &&
            z == other.z &&
            radius == other.radius &&
            mapName == other.mapName;
  }

  @override
  String toString() {
    return 'BriefAreaTriggerEntity('
        'entry: $entry, '
        'map: $map, '
        'x: $x, '
        'y: $y, '
        'z: $z, '
        'radius: $radius, '
        'mapName: $mapName'
        ')';
  }
}

mixin _AreaTriggerEntityMixin {
  @override
  int get hashCode {
    final self = this as AreaTriggerEntity;
    return Object.hashAll([
      self.runtimeType,
      self.entry,
      self.map,
      self.x,
      self.y,
      self.z,
      self.radius,
      self.length,
      self.width,
      self.height,
      self.orientation,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as AreaTriggerEntity;
    return identical(self, other) ||
        other is AreaTriggerEntity &&
            self.runtimeType == other.runtimeType &&
            self.entry == other.entry &&
            self.map == other.map &&
            self.x == other.x &&
            self.y == other.y &&
            self.z == other.z &&
            self.radius == other.radius &&
            self.length == other.length &&
            self.width == other.width &&
            self.height == other.height &&
            self.orientation == other.orientation;
  }

  AreaTriggerEntity copyWith({
    int? entry,
    int? map,
    double? x,
    double? y,
    double? z,
    double? radius,
    double? length,
    double? width,
    double? height,
    double? orientation,
  }) {
    final self = this as AreaTriggerEntity;
    return AreaTriggerEntity(
      entry: entry ?? self.entry,
      map: map ?? self.map,
      x: x ?? self.x,
      y: y ?? self.y,
      z: z ?? self.z,
      radius: radius ?? self.radius,
      length: length ?? self.length,
      width: width ?? self.width,
      height: height ?? self.height,
      orientation: orientation ?? self.orientation,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as AreaTriggerEntity;
    return {
      'entry': self.entry,
      'map': self.map,
      'x': self.x,
      'y': self.y,
      'z': self.z,
      'radius': self.radius,
      'length': self.length,
      'width': self.width,
      'height': self.height,
      'orientation': self.orientation,
    };
  }

  @override
  String toString() {
    final self = this as AreaTriggerEntity;
    return 'AreaTriggerEntity('
        'entry: ${self.entry}, '
        'map: ${self.map}, '
        'x: ${self.x}, '
        'y: ${self.y}, '
        'z: ${self.z}, '
        'radius: ${self.radius}, '
        'length: ${self.length}, '
        'width: ${self.width}, '
        'height: ${self.height}, '
        'orientation: ${self.orientation}'
        ')';
  }

  static AreaTriggerEntity fromJson(Map<String, dynamic> json) {
    return AreaTriggerEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      map: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      x: (json['x'] as num?)?.toDouble() ?? 0.0,
      y: (json['y'] as num?)?.toDouble() ?? 0.0,
      z: (json['z'] as num?)?.toDouble() ?? 0.0,
      radius: (json['radius'] as num?)?.toDouble() ?? 0.0,
      length: (json['length'] as num?)?.toDouble() ?? 0.0,
      width: (json['width'] as num?)?.toDouble() ?? 0.0,
      height: (json['height'] as num?)?.toDouble() ?? 0.0,
      orientation: (json['orientation'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
