// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_create_info_action_entity.dart';

final class BriefPlayerCreateInfoActionEntity {
  final int race;
  final int class_;
  final int button;
  final int action;
  final int type;
  final String spellName;
  final String itemName;

  const BriefPlayerCreateInfoActionEntity({
    this.race = 0,
    this.class_ = 0,
    this.button = 0,
    this.action = 0,
    this.type = 0,
    this.spellName = '',
    this.itemName = '',
  });

  factory BriefPlayerCreateInfoActionEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefPlayerCreateInfoActionEntity(
      race: json['race'] == true
          ? 1
          : json['race'] == false
          ? 0
          : (json['race'] as num?)?.toInt() ?? 0,
      class_: json['class'] == true
          ? 1
          : json['class'] == false
          ? 0
          : (json['class'] as num?)?.toInt() ?? 0,
      button: json['button'] == true
          ? 1
          : json['button'] == false
          ? 0
          : (json['button'] as num?)?.toInt() ?? 0,
      action: json['action'] == true
          ? 1
          : json['action'] == false
          ? 0
          : (json['action'] as num?)?.toInt() ?? 0,
      type: json['type'] == true
          ? 1
          : json['type'] == false
          ? 0
          : (json['type'] as num?)?.toInt() ?? 0,
      spellName: json['spellName']?.toString() ?? '',
      itemName: json['itemName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([race, class_, button, action, type, spellName, itemName]);

  PlayerCreateInfoActionKey get key {
    return PlayerCreateInfoActionKey(
      race: race,
      class_: class_,
      button: button,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefPlayerCreateInfoActionEntity &&
            race == other.race &&
            class_ == other.class_ &&
            button == other.button &&
            action == other.action &&
            type == other.type &&
            spellName == other.spellName &&
            itemName == other.itemName;
  }

  @override
  String toString() {
    return 'BriefPlayerCreateInfoActionEntity('
        'race: $race, '
        'class_: $class_, '
        'button: $button, '
        'action: $action, '
        'type: $type, '
        'spellName: $spellName, '
        'itemName: $itemName'
        ')';
  }
}

final class PlayerCreateInfoActionKey {
  final int race;
  final int class_;
  final int button;

  const PlayerCreateInfoActionKey({
    required this.race,
    required this.class_,
    required this.button,
  });

  factory PlayerCreateInfoActionKey.fromEntity(
    PlayerCreateInfoActionEntity entity,
  ) {
    return PlayerCreateInfoActionKey(
      race: entity.race,
      class_: entity.class_,
      button: entity.button,
    );
  }

  @override
  int get hashCode => Object.hashAll([race, class_, button]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PlayerCreateInfoActionKey &&
            race == other.race &&
            class_ == other.class_ &&
            button == other.button;
  }

  @override
  String toString() {
    return 'PlayerCreateInfoActionKey('
        'race: $race, '
        'class_: $class_, '
        'button: $button'
        ')';
  }
}

mixin _PlayerCreateInfoActionEntityMixin {
  @override
  int get hashCode {
    final self = this as PlayerCreateInfoActionEntity;
    return Object.hashAll([
      self.runtimeType,
      self.race,
      self.class_,
      self.button,
      self.action,
      self.type,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as PlayerCreateInfoActionEntity;
    return identical(self, other) ||
        other is PlayerCreateInfoActionEntity &&
            self.runtimeType == other.runtimeType &&
            self.race == other.race &&
            self.class_ == other.class_ &&
            self.button == other.button &&
            self.action == other.action &&
            self.type == other.type;
  }

  PlayerCreateInfoActionEntity copyWith({
    int? race,
    int? class_,
    int? button,
    int? action,
    int? type,
  }) {
    final self = this as PlayerCreateInfoActionEntity;
    return PlayerCreateInfoActionEntity(
      race: race ?? self.race,
      class_: class_ ?? self.class_,
      button: button ?? self.button,
      action: action ?? self.action,
      type: type ?? self.type,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as PlayerCreateInfoActionEntity;
    return {
      'race': self.race,
      'class': self.class_,
      'button': self.button,
      'action': self.action,
      'type': self.type,
    };
  }

  @override
  String toString() {
    final self = this as PlayerCreateInfoActionEntity;
    return 'PlayerCreateInfoActionEntity('
        'race: ${self.race}, '
        'class_: ${self.class_}, '
        'button: ${self.button}, '
        'action: ${self.action}, '
        'type: ${self.type}'
        ')';
  }

  static PlayerCreateInfoActionEntity fromJson(Map<String, dynamic> json) {
    return PlayerCreateInfoActionEntity(
      race: json['race'] == true
          ? 1
          : json['race'] == false
          ? 0
          : (json['race'] as num?)?.toInt() ?? 0,
      class_: json['class'] == true
          ? 1
          : json['class'] == false
          ? 0
          : (json['class'] as num?)?.toInt() ?? 0,
      button: json['button'] == true
          ? 1
          : json['button'] == false
          ? 0
          : (json['button'] as num?)?.toInt() ?? 0,
      action: json['action'] == true
          ? 1
          : json['action'] == false
          ? 0
          : (json['action'] as num?)?.toInt() ?? 0,
      type: json['type'] == true
          ? 1
          : json['type'] == false
          ? 0
          : (json['type'] as num?)?.toInt() ?? 0,
    );
  }
}
