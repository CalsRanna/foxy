// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instance_template_entity.dart';

final class BriefInstanceTemplateEntity {
  final int map;
  final int parent;
  final String script;
  final int allowMount;
  final String mapName;

  const BriefInstanceTemplateEntity({
    this.map = 0,
    this.parent = 0,
    this.script = '',
    this.allowMount = 0,
    this.mapName = '',
  });

  factory BriefInstanceTemplateEntity.fromJson(Map<String, dynamic> json) {
    return BriefInstanceTemplateEntity(
      map: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      parent: json['parent'] == true
          ? 1
          : json['parent'] == false
          ? 0
          : (json['parent'] as num?)?.toInt() ?? 0,
      script: json['script']?.toString() ?? '',
      allowMount: json['allowMount'] == true
          ? 1
          : json['allowMount'] == false
          ? 0
          : (json['allowMount'] as num?)?.toInt() ?? 0,
      mapName: json['mapName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([map, parent, script, allowMount, mapName]);

  int get key => map;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefInstanceTemplateEntity &&
            map == other.map &&
            parent == other.parent &&
            script == other.script &&
            allowMount == other.allowMount &&
            mapName == other.mapName;
  }

  @override
  String toString() {
    return 'BriefInstanceTemplateEntity('
        'map: $map, '
        'parent: $parent, '
        'script: $script, '
        'allowMount: $allowMount, '
        'mapName: $mapName'
        ')';
  }
}

mixin _InstanceTemplateEntityMixin {
  @override
  int get hashCode {
    final self = this as InstanceTemplateEntity;
    return Object.hashAll([
      self.runtimeType,
      self.map,
      self.parent,
      self.script,
      self.allowMount,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as InstanceTemplateEntity;
    return identical(self, other) ||
        other is InstanceTemplateEntity &&
            self.runtimeType == other.runtimeType &&
            self.map == other.map &&
            self.parent == other.parent &&
            self.script == other.script &&
            self.allowMount == other.allowMount;
  }

  InstanceTemplateEntity copyWith({
    int? map,
    int? parent,
    String? script,
    int? allowMount,
  }) {
    final self = this as InstanceTemplateEntity;
    return InstanceTemplateEntity(
      map: map ?? self.map,
      parent: parent ?? self.parent,
      script: script ?? self.script,
      allowMount: allowMount ?? self.allowMount,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as InstanceTemplateEntity;
    return {
      'map': self.map,
      'parent': self.parent,
      'script': self.script,
      'allowMount': self.allowMount,
    };
  }

  @override
  String toString() {
    final self = this as InstanceTemplateEntity;
    return 'InstanceTemplateEntity('
        'map: ${self.map}, '
        'parent: ${self.parent}, '
        'script: ${self.script}, '
        'allowMount: ${self.allowMount}'
        ')';
  }

  static InstanceTemplateEntity fromJson(Map<String, dynamic> json) {
    return InstanceTemplateEntity(
      map: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      parent: json['parent'] == true
          ? 1
          : json['parent'] == false
          ? 0
          : (json['parent'] as num?)?.toInt() ?? 0,
      script: json['script']?.toString() ?? '',
      allowMount: json['allowMount'] == true
          ? 1
          : json['allowMount'] == false
          ? 0
          : (json['allowMount'] as num?)?.toInt() ?? 0,
    );
  }
}
