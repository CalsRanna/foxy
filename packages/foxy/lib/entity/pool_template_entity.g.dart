// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_template_entity.dart';

final class BriefPoolTemplateEntity {
  final int entry;
  final int maxLimit;
  final String description;

  const BriefPoolTemplateEntity({
    this.entry = 0,
    this.maxLimit = 1,
    this.description = '',
  });

  factory BriefPoolTemplateEntity.fromJson(Map<String, dynamic> json) {
    return BriefPoolTemplateEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      maxLimit: json['max_limit'] == true
          ? 1
          : json['max_limit'] == false
          ? 0
          : (json['max_limit'] as num?)?.toInt() ?? 1,
      description: json['description']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([entry, maxLimit, description]);

  int get key => entry;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefPoolTemplateEntity &&
            entry == other.entry &&
            maxLimit == other.maxLimit &&
            description == other.description;
  }

  @override
  String toString() {
    return 'BriefPoolTemplateEntity('
        'entry: $entry, '
        'maxLimit: $maxLimit, '
        'description: $description'
        ')';
  }
}

mixin _PoolTemplateEntityMixin {
  @override
  int get hashCode {
    final self = this as PoolTemplateEntity;
    return Object.hashAll([
      self.runtimeType,
      self.entry,
      self.maxLimit,
      self.description,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as PoolTemplateEntity;
    return identical(self, other) ||
        other is PoolTemplateEntity &&
            self.runtimeType == other.runtimeType &&
            self.entry == other.entry &&
            self.maxLimit == other.maxLimit &&
            self.description == other.description;
  }

  PoolTemplateEntity copyWith({
    int? entry,
    int? maxLimit,
    String? description,
  }) {
    final self = this as PoolTemplateEntity;
    return PoolTemplateEntity(
      entry: entry ?? self.entry,
      maxLimit: maxLimit ?? self.maxLimit,
      description: description ?? self.description,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as PoolTemplateEntity;
    return {
      'entry': self.entry,
      'max_limit': self.maxLimit,
      'description': self.description,
    };
  }

  @override
  String toString() {
    final self = this as PoolTemplateEntity;
    return 'PoolTemplateEntity('
        'entry: ${self.entry}, '
        'maxLimit: ${self.maxLimit}, '
        'description: ${self.description}'
        ')';
  }

  static PoolTemplateEntity fromJson(Map<String, dynamic> json) {
    return PoolTemplateEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      maxLimit: json['max_limit'] == true
          ? 1
          : json['max_limit'] == false
          ? 0
          : (json['max_limit'] as num?)?.toInt() ?? 1,
      description: json['description']?.toString() ?? '',
    );
  }
}
