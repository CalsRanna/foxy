// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_group_stack_rule_entity.dart';

final class BriefSpellGroupStackRuleEntity {
  final int groupId;
  final int stackRule;
  final String description;
  final int memberCount;
  final bool hasStackRule;

  const BriefSpellGroupStackRuleEntity({
    this.groupId = 0,
    this.stackRule = 0,
    this.description = '',
    this.memberCount = 0,
    this.hasStackRule = true,
  });

  factory BriefSpellGroupStackRuleEntity.fromJson(Map<String, dynamic> json) {
    return BriefSpellGroupStackRuleEntity(
      groupId: json['group_id'] == true
          ? 1
          : json['group_id'] == false
          ? 0
          : (json['group_id'] as num?)?.toInt() ?? 0,
      stackRule: json['stack_rule'] == true
          ? 1
          : json['stack_rule'] == false
          ? 0
          : (json['stack_rule'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
      memberCount: json['memberCount'] == true
          ? 1
          : json['memberCount'] == false
          ? 0
          : (json['memberCount'] as num?)?.toInt() ?? 0,
      hasStackRule: json['hasStackRule'] == null
          ? true
          : (json['hasStackRule'] == true || json['hasStackRule'] == 1),
    );
  }

  @override
  int get hashCode => Object.hashAll([
    groupId,
    stackRule,
    description,
    memberCount,
    hasStackRule,
  ]);

  int get key => groupId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefSpellGroupStackRuleEntity &&
            groupId == other.groupId &&
            stackRule == other.stackRule &&
            description == other.description &&
            memberCount == other.memberCount &&
            hasStackRule == other.hasStackRule;
  }

  @override
  String toString() {
    return 'BriefSpellGroupStackRuleEntity('
        'groupId: $groupId, '
        'stackRule: $stackRule, '
        'description: $description, '
        'memberCount: $memberCount, '
        'hasStackRule: $hasStackRule'
        ')';
  }
}

mixin _SpellGroupStackRuleEntityMixin {
  @override
  int get hashCode {
    final self = this as SpellGroupStackRuleEntity;
    return Object.hashAll([
      self.runtimeType,
      self.groupId,
      self.stackRule,
      self.description,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as SpellGroupStackRuleEntity;
    return identical(self, other) ||
        other is SpellGroupStackRuleEntity &&
            self.runtimeType == other.runtimeType &&
            self.groupId == other.groupId &&
            self.stackRule == other.stackRule &&
            self.description == other.description;
  }

  SpellGroupStackRuleEntity copyWith({
    int? groupId,
    int? stackRule,
    String? description,
  }) {
    final self = this as SpellGroupStackRuleEntity;
    return SpellGroupStackRuleEntity(
      groupId: groupId ?? self.groupId,
      stackRule: stackRule ?? self.stackRule,
      description: description ?? self.description,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as SpellGroupStackRuleEntity;
    return {
      'group_id': self.groupId,
      'stack_rule': self.stackRule,
      'description': self.description,
    };
  }

  @override
  String toString() {
    final self = this as SpellGroupStackRuleEntity;
    return 'SpellGroupStackRuleEntity('
        'groupId: ${self.groupId}, '
        'stackRule: ${self.stackRule}, '
        'description: ${self.description}'
        ')';
  }

  static SpellGroupStackRuleEntity fromJson(Map<String, dynamic> json) {
    return SpellGroupStackRuleEntity(
      groupId: json['group_id'] == true
          ? 1
          : json['group_id'] == false
          ? 0
          : (json['group_id'] as num?)?.toInt() ?? 0,
      stackRule: json['stack_rule'] == true
          ? 1
          : json['stack_rule'] == false
          ? 0
          : (json['stack_rule'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
    );
  }
}
