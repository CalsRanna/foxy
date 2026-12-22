// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'light_entity.dart';

final class BriefLightEntity {
  final int id;
  final int continentId;
  final double gameCoords0;
  final double gameCoords1;
  final double gameCoords2;
  final String mapName;

  const BriefLightEntity({
    this.id = 0,
    this.continentId = 0,
    this.gameCoords0 = 0.0,
    this.gameCoords1 = 0.0,
    this.gameCoords2 = 0.0,
    this.mapName = '',
  });

  factory BriefLightEntity.fromJson(Map<String, dynamic> json) {
    return BriefLightEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      continentId: json['ContinentID'] == true
          ? 1
          : json['ContinentID'] == false
          ? 0
          : (json['ContinentID'] as num?)?.toInt() ?? 0,
      gameCoords0: (json['GameCoords0'] as num?)?.toDouble() ?? 0.0,
      gameCoords1: (json['GameCoords1'] as num?)?.toDouble() ?? 0.0,
      gameCoords2: (json['GameCoords2'] as num?)?.toDouble() ?? 0.0,
      mapName: json['mapName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    continentId,
    gameCoords0,
    gameCoords1,
    gameCoords2,
    mapName,
  ]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefLightEntity &&
            id == other.id &&
            continentId == other.continentId &&
            gameCoords0 == other.gameCoords0 &&
            gameCoords1 == other.gameCoords1 &&
            gameCoords2 == other.gameCoords2 &&
            mapName == other.mapName;
  }

  @override
  String toString() {
    return 'BriefLightEntity('
        'id: $id, '
        'continentId: $continentId, '
        'gameCoords0: $gameCoords0, '
        'gameCoords1: $gameCoords1, '
        'gameCoords2: $gameCoords2, '
        'mapName: $mapName'
        ')';
  }
}

mixin _LightEntityMixin {
  @override
  int get hashCode {
    final self = this as LightEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.continentId,
      self.gameCoords0,
      self.gameCoords1,
      self.gameCoords2,
      self.gameFalloffStart,
      self.gameFalloffEnd,
      self.lightParamsId0,
      self.lightParamsId1,
      self.lightParamsId2,
      self.lightParamsId3,
      self.lightParamsId4,
      self.lightParamsId5,
      self.lightParamsId6,
      self.lightParamsId7,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as LightEntity;
    return identical(self, other) ||
        other is LightEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.continentId == other.continentId &&
            self.gameCoords0 == other.gameCoords0 &&
            self.gameCoords1 == other.gameCoords1 &&
            self.gameCoords2 == other.gameCoords2 &&
            self.gameFalloffStart == other.gameFalloffStart &&
            self.gameFalloffEnd == other.gameFalloffEnd &&
            self.lightParamsId0 == other.lightParamsId0 &&
            self.lightParamsId1 == other.lightParamsId1 &&
            self.lightParamsId2 == other.lightParamsId2 &&
            self.lightParamsId3 == other.lightParamsId3 &&
            self.lightParamsId4 == other.lightParamsId4 &&
            self.lightParamsId5 == other.lightParamsId5 &&
            self.lightParamsId6 == other.lightParamsId6 &&
            self.lightParamsId7 == other.lightParamsId7;
  }

  LightEntity copyWith({
    int? id,
    int? continentId,
    double? gameCoords0,
    double? gameCoords1,
    double? gameCoords2,
    double? gameFalloffStart,
    double? gameFalloffEnd,
    int? lightParamsId0,
    int? lightParamsId1,
    int? lightParamsId2,
    int? lightParamsId3,
    int? lightParamsId4,
    int? lightParamsId5,
    int? lightParamsId6,
    int? lightParamsId7,
  }) {
    final self = this as LightEntity;
    return LightEntity(
      id: id ?? self.id,
      continentId: continentId ?? self.continentId,
      gameCoords0: gameCoords0 ?? self.gameCoords0,
      gameCoords1: gameCoords1 ?? self.gameCoords1,
      gameCoords2: gameCoords2 ?? self.gameCoords2,
      gameFalloffStart: gameFalloffStart ?? self.gameFalloffStart,
      gameFalloffEnd: gameFalloffEnd ?? self.gameFalloffEnd,
      lightParamsId0: lightParamsId0 ?? self.lightParamsId0,
      lightParamsId1: lightParamsId1 ?? self.lightParamsId1,
      lightParamsId2: lightParamsId2 ?? self.lightParamsId2,
      lightParamsId3: lightParamsId3 ?? self.lightParamsId3,
      lightParamsId4: lightParamsId4 ?? self.lightParamsId4,
      lightParamsId5: lightParamsId5 ?? self.lightParamsId5,
      lightParamsId6: lightParamsId6 ?? self.lightParamsId6,
      lightParamsId7: lightParamsId7 ?? self.lightParamsId7,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as LightEntity;
    return {
      'ID': self.id,
      'ContinentID': self.continentId,
      'GameCoords0': self.gameCoords0,
      'GameCoords1': self.gameCoords1,
      'GameCoords2': self.gameCoords2,
      'GameFalloffStart': self.gameFalloffStart,
      'GameFalloffEnd': self.gameFalloffEnd,
      'LightParamsID0': self.lightParamsId0,
      'LightParamsID1': self.lightParamsId1,
      'LightParamsID2': self.lightParamsId2,
      'LightParamsID3': self.lightParamsId3,
      'LightParamsID4': self.lightParamsId4,
      'LightParamsID5': self.lightParamsId5,
      'LightParamsID6': self.lightParamsId6,
      'LightParamsID7': self.lightParamsId7,
    };
  }

  @override
  String toString() {
    final self = this as LightEntity;
    return 'LightEntity('
        'id: ${self.id}, '
        'continentId: ${self.continentId}, '
        'gameCoords0: ${self.gameCoords0}, '
        'gameCoords1: ${self.gameCoords1}, '
        'gameCoords2: ${self.gameCoords2}, '
        'gameFalloffStart: ${self.gameFalloffStart}, '
        'gameFalloffEnd: ${self.gameFalloffEnd}, '
        'lightParamsId0: ${self.lightParamsId0}, '
        'lightParamsId1: ${self.lightParamsId1}, '
        'lightParamsId2: ${self.lightParamsId2}, '
        'lightParamsId3: ${self.lightParamsId3}, '
        'lightParamsId4: ${self.lightParamsId4}, '
        'lightParamsId5: ${self.lightParamsId5}, '
        'lightParamsId6: ${self.lightParamsId6}, '
        'lightParamsId7: ${self.lightParamsId7}'
        ')';
  }

  static LightEntity fromJson(Map<String, dynamic> json) {
    return LightEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      continentId: json['ContinentID'] == true
          ? 1
          : json['ContinentID'] == false
          ? 0
          : (json['ContinentID'] as num?)?.toInt() ?? 0,
      gameCoords0: (json['GameCoords0'] as num?)?.toDouble() ?? 0.0,
      gameCoords1: (json['GameCoords1'] as num?)?.toDouble() ?? 0.0,
      gameCoords2: (json['GameCoords2'] as num?)?.toDouble() ?? 0.0,
      gameFalloffStart: (json['GameFalloffStart'] as num?)?.toDouble() ?? 0.0,
      gameFalloffEnd: (json['GameFalloffEnd'] as num?)?.toDouble() ?? 0.0,
      lightParamsId0: json['LightParamsID0'] == true
          ? 1
          : json['LightParamsID0'] == false
          ? 0
          : (json['LightParamsID0'] as num?)?.toInt() ?? 0,
      lightParamsId1: json['LightParamsID1'] == true
          ? 1
          : json['LightParamsID1'] == false
          ? 0
          : (json['LightParamsID1'] as num?)?.toInt() ?? 0,
      lightParamsId2: json['LightParamsID2'] == true
          ? 1
          : json['LightParamsID2'] == false
          ? 0
          : (json['LightParamsID2'] as num?)?.toInt() ?? 0,
      lightParamsId3: json['LightParamsID3'] == true
          ? 1
          : json['LightParamsID3'] == false
          ? 0
          : (json['LightParamsID3'] as num?)?.toInt() ?? 0,
      lightParamsId4: json['LightParamsID4'] == true
          ? 1
          : json['LightParamsID4'] == false
          ? 0
          : (json['LightParamsID4'] as num?)?.toInt() ?? 0,
      lightParamsId5: json['LightParamsID5'] == true
          ? 1
          : json['LightParamsID5'] == false
          ? 0
          : (json['LightParamsID5'] as num?)?.toInt() ?? 0,
      lightParamsId6: json['LightParamsID6'] == true
          ? 1
          : json['LightParamsID6'] == false
          ? 0
          : (json['LightParamsID6'] as num?)?.toInt() ?? 0,
      lightParamsId7: json['LightParamsID7'] == true
          ? 1
          : json['LightParamsID7'] == false
          ? 0
          : (json['LightParamsID7'] as num?)?.toInt() ?? 0,
    );
  }
}
