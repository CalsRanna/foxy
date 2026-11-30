// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_text_entity.dart';

final class BriefCreatureTextEntity {
  final int creatureId;
  final int groupId;
  final int id;
  final String text;
  final int type;
  final int language;
  final double probability;
  final int broadcastTextId;
  final String comment;
  final String localeText;
  final String creatureName;
  final String creatureLocaleName;

  const BriefCreatureTextEntity({
    this.creatureId = 0,
    this.groupId = 0,
    this.id = 0,
    this.text = '',
    this.type = 12,
    this.language = 0,
    this.probability = 100.0,
    this.broadcastTextId = 0,
    this.comment = '',
    this.localeText = '',
    this.creatureName = '',
    this.creatureLocaleName = '',
  });

  factory BriefCreatureTextEntity.fromJson(Map<String, dynamic> json) {
    return BriefCreatureTextEntity(
      creatureId: json['CreatureID'] == true
          ? 1
          : json['CreatureID'] == false
          ? 0
          : (json['CreatureID'] as num?)?.toInt() ?? 0,
      groupId: json['GroupID'] == true
          ? 1
          : json['GroupID'] == false
          ? 0
          : (json['GroupID'] as num?)?.toInt() ?? 0,
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      text: json['Text']?.toString() ?? '',
      type: json['Type'] == true
          ? 1
          : json['Type'] == false
          ? 0
          : (json['Type'] as num?)?.toInt() ?? 12,
      language: json['Language'] == true
          ? 1
          : json['Language'] == false
          ? 0
          : (json['Language'] as num?)?.toInt() ?? 0,
      probability: (json['Probability'] as num?)?.toDouble() ?? 100.0,
      broadcastTextId: json['BroadcastTextId'] == true
          ? 1
          : json['BroadcastTextId'] == false
          ? 0
          : (json['BroadcastTextId'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString() ?? '',
      localeText: json['localeText']?.toString() ?? '',
      creatureName: json['creatureName']?.toString() ?? '',
      creatureLocaleName: json['creatureLocaleName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    creatureId,
    groupId,
    id,
    text,
    type,
    language,
    probability,
    broadcastTextId,
    comment,
    localeText,
    creatureName,
    creatureLocaleName,
  ]);

  CreatureTextKey get key {
    return CreatureTextKey(creatureId: creatureId, groupId: groupId, id: id);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureTextEntity &&
            creatureId == other.creatureId &&
            groupId == other.groupId &&
            id == other.id &&
            text == other.text &&
            type == other.type &&
            language == other.language &&
            probability == other.probability &&
            broadcastTextId == other.broadcastTextId &&
            comment == other.comment &&
            localeText == other.localeText &&
            creatureName == other.creatureName &&
            creatureLocaleName == other.creatureLocaleName;
  }

  @override
  String toString() {
    return 'BriefCreatureTextEntity('
        'creatureId: $creatureId, '
        'groupId: $groupId, '
        'id: $id, '
        'text: $text, '
        'type: $type, '
        'language: $language, '
        'probability: $probability, '
        'broadcastTextId: $broadcastTextId, '
        'comment: $comment, '
        'localeText: $localeText, '
        'creatureName: $creatureName, '
        'creatureLocaleName: $creatureLocaleName'
        ')';
  }
}

final class CreatureTextKey {
  final int creatureId;
  final int groupId;
  final int id;

  const CreatureTextKey({
    required this.creatureId,
    required this.groupId,
    required this.id,
  });

  factory CreatureTextKey.fromEntity(CreatureTextEntity entity) {
    return CreatureTextKey(
      creatureId: entity.creatureId,
      groupId: entity.groupId,
      id: entity.id,
    );
  }

  @override
  int get hashCode => Object.hashAll([creatureId, groupId, id]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CreatureTextKey &&
            creatureId == other.creatureId &&
            groupId == other.groupId &&
            id == other.id;
  }

  @override
  String toString() {
    return 'CreatureTextKey('
        'creatureId: $creatureId, '
        'groupId: $groupId, '
        'id: $id'
        ')';
  }
}

mixin _CreatureTextEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureTextEntity;
    return Object.hashAll([
      self.runtimeType,
      self.creatureId,
      self.groupId,
      self.id,
      self.text,
      self.type,
      self.language,
      self.probability,
      self.emote,
      self.duration,
      self.sound,
      self.broadcastTextId,
      self.textRange,
      self.comment,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureTextEntity;
    return identical(self, other) ||
        other is CreatureTextEntity &&
            self.runtimeType == other.runtimeType &&
            self.creatureId == other.creatureId &&
            self.groupId == other.groupId &&
            self.id == other.id &&
            self.text == other.text &&
            self.type == other.type &&
            self.language == other.language &&
            self.probability == other.probability &&
            self.emote == other.emote &&
            self.duration == other.duration &&
            self.sound == other.sound &&
            self.broadcastTextId == other.broadcastTextId &&
            self.textRange == other.textRange &&
            self.comment == other.comment;
  }

  CreatureTextEntity copyWith({
    int? creatureId,
    int? groupId,
    int? id,
    String? text,
    int? type,
    int? language,
    double? probability,
    int? emote,
    int? duration,
    int? sound,
    int? broadcastTextId,
    int? textRange,
    String? comment,
  }) {
    final self = this as CreatureTextEntity;
    return CreatureTextEntity(
      creatureId: creatureId ?? self.creatureId,
      groupId: groupId ?? self.groupId,
      id: id ?? self.id,
      text: text ?? self.text,
      type: type ?? self.type,
      language: language ?? self.language,
      probability: probability ?? self.probability,
      emote: emote ?? self.emote,
      duration: duration ?? self.duration,
      sound: sound ?? self.sound,
      broadcastTextId: broadcastTextId ?? self.broadcastTextId,
      textRange: textRange ?? self.textRange,
      comment: comment ?? self.comment,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureTextEntity;
    return {
      'CreatureID': self.creatureId,
      'GroupID': self.groupId,
      'ID': self.id,
      'Text': self.text,
      'Type': self.type,
      'Language': self.language,
      'Probability': self.probability,
      'Emote': self.emote,
      'Duration': self.duration,
      'Sound': self.sound,
      'BroadcastTextId': self.broadcastTextId,
      'TextRange': self.textRange,
      'comment': self.comment,
    };
  }

  @override
  String toString() {
    final self = this as CreatureTextEntity;
    return 'CreatureTextEntity('
        'creatureId: ${self.creatureId}, '
        'groupId: ${self.groupId}, '
        'id: ${self.id}, '
        'text: ${self.text}, '
        'type: ${self.type}, '
        'language: ${self.language}, '
        'probability: ${self.probability}, '
        'emote: ${self.emote}, '
        'duration: ${self.duration}, '
        'sound: ${self.sound}, '
        'broadcastTextId: ${self.broadcastTextId}, '
        'textRange: ${self.textRange}, '
        'comment: ${self.comment}'
        ')';
  }

  static CreatureTextEntity fromJson(Map<String, dynamic> json) {
    return CreatureTextEntity(
      creatureId: json['CreatureID'] == true
          ? 1
          : json['CreatureID'] == false
          ? 0
          : (json['CreatureID'] as num?)?.toInt() ?? 0,
      groupId: json['GroupID'] == true
          ? 1
          : json['GroupID'] == false
          ? 0
          : (json['GroupID'] as num?)?.toInt() ?? 0,
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      text: json['Text']?.toString() ?? '',
      type: json['Type'] == true
          ? 1
          : json['Type'] == false
          ? 0
          : (json['Type'] as num?)?.toInt() ?? 12,
      language: json['Language'] == true
          ? 1
          : json['Language'] == false
          ? 0
          : (json['Language'] as num?)?.toInt() ?? 0,
      probability: (json['Probability'] as num?)?.toDouble() ?? 100.0,
      emote: json['Emote'] == true
          ? 1
          : json['Emote'] == false
          ? 0
          : (json['Emote'] as num?)?.toInt() ?? 0,
      duration: json['Duration'] == true
          ? 1
          : json['Duration'] == false
          ? 0
          : (json['Duration'] as num?)?.toInt() ?? 0,
      sound: json['Sound'] == true
          ? 1
          : json['Sound'] == false
          ? 0
          : (json['Sound'] as num?)?.toInt() ?? 0,
      broadcastTextId: json['BroadcastTextId'] == true
          ? 1
          : json['BroadcastTextId'] == false
          ? 0
          : (json['BroadcastTextId'] as num?)?.toInt() ?? 0,
      textRange: json['TextRange'] == true
          ? 1
          : json['TextRange'] == false
          ? 0
          : (json['TextRange'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString() ?? '',
    );
  }
}
