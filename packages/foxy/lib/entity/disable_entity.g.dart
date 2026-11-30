// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disable_entity.dart';

final class BriefDisableEntity {
  final int sourceType;
  final int entry;
  final int flags;
  final String params0;
  final String params1;
  final String comment;

  const BriefDisableEntity({
    this.sourceType = 0,
    this.entry = 0,
    this.flags = 0,
    this.params0 = '',
    this.params1 = '',
    this.comment = '',
  });

  factory BriefDisableEntity.fromJson(Map<String, dynamic> json) {
    return BriefDisableEntity(
      sourceType: json['sourceType'] == true
          ? 1
          : json['sourceType'] == false
          ? 0
          : (json['sourceType'] as num?)?.toInt() ?? 0,
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      flags: json['flags'] == true
          ? 1
          : json['flags'] == false
          ? 0
          : (json['flags'] as num?)?.toInt() ?? 0,
      params0: json['params_0']?.toString() ?? '',
      params1: json['params_1']?.toString() ?? '',
      comment: json['comment']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([sourceType, entry, flags, params0, params1, comment]);

  DisableKey get key {
    return DisableKey(sourceType: sourceType, entry: entry);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefDisableEntity &&
            sourceType == other.sourceType &&
            entry == other.entry &&
            flags == other.flags &&
            params0 == other.params0 &&
            params1 == other.params1 &&
            comment == other.comment;
  }

  @override
  String toString() {
    return 'BriefDisableEntity('
        'sourceType: $sourceType, '
        'entry: $entry, '
        'flags: $flags, '
        'params0: $params0, '
        'params1: $params1, '
        'comment: $comment'
        ')';
  }
}

final class DisableKey {
  final int sourceType;
  final int entry;

  const DisableKey({required this.sourceType, required this.entry});

  factory DisableKey.fromEntity(DisableEntity entity) {
    return DisableKey(sourceType: entity.sourceType, entry: entity.entry);
  }

  @override
  int get hashCode => Object.hashAll([sourceType, entry]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DisableKey &&
            sourceType == other.sourceType &&
            entry == other.entry;
  }

  @override
  String toString() {
    return 'DisableKey('
        'sourceType: $sourceType, '
        'entry: $entry'
        ')';
  }
}

mixin _DisableEntityMixin {
  @override
  int get hashCode {
    final self = this as DisableEntity;
    return Object.hashAll([
      self.runtimeType,
      self.sourceType,
      self.entry,
      self.flags,
      self.params0,
      self.params1,
      self.comment,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as DisableEntity;
    return identical(self, other) ||
        other is DisableEntity &&
            self.runtimeType == other.runtimeType &&
            self.sourceType == other.sourceType &&
            self.entry == other.entry &&
            self.flags == other.flags &&
            self.params0 == other.params0 &&
            self.params1 == other.params1 &&
            self.comment == other.comment;
  }

  DisableEntity copyWith({
    int? sourceType,
    int? entry,
    int? flags,
    String? params0,
    String? params1,
    String? comment,
  }) {
    final self = this as DisableEntity;
    return DisableEntity(
      sourceType: sourceType ?? self.sourceType,
      entry: entry ?? self.entry,
      flags: flags ?? self.flags,
      params0: params0 ?? self.params0,
      params1: params1 ?? self.params1,
      comment: comment ?? self.comment,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as DisableEntity;
    return {
      'sourceType': self.sourceType,
      'entry': self.entry,
      'flags': self.flags,
      'params_0': self.params0,
      'params_1': self.params1,
      'comment': self.comment,
    };
  }

  @override
  String toString() {
    final self = this as DisableEntity;
    return 'DisableEntity('
        'sourceType: ${self.sourceType}, '
        'entry: ${self.entry}, '
        'flags: ${self.flags}, '
        'params0: ${self.params0}, '
        'params1: ${self.params1}, '
        'comment: ${self.comment}'
        ')';
  }

  static DisableEntity fromJson(Map<String, dynamic> json) {
    return DisableEntity(
      sourceType: json['sourceType'] == true
          ? 1
          : json['sourceType'] == false
          ? 0
          : (json['sourceType'] as num?)?.toInt() ?? 0,
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      flags: json['flags'] == true
          ? 1
          : json['flags'] == false
          ? 0
          : (json['flags'] as num?)?.toInt() ?? 0,
      params0: json['params_0']?.toString() ?? '',
      params1: json['params_1']?.toString() ?? '',
      comment: json['comment']?.toString() ?? '',
    );
  }
}
