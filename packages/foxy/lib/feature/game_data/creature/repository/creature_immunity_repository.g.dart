// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_immunity_repository.dart';

final class CreatureImmunityFilter {
  final int id;
  final String comment;

  const CreatureImmunityFilter({this.id = 0, this.comment = ''});

  factory CreatureImmunityFilter.fromJson(Map<String, dynamic> json) {
    return CreatureImmunityFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString() ?? '',
    );
  }

  CreatureImmunityFilter copyWith({int? id, String? comment}) {
    return CreatureImmunityFilter(
      id: id ?? this.id,
      comment: comment ?? this.comment,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'comment': comment};
  }
}

mixin _CreatureImmunityRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_immunities';

  Future<void> destroyCreatureImmunity(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_immunities record not found');
    }
  }

  Future<CreatureImmunityEntity?> getCreatureImmunity(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureImmunityEntity.fromJson(results.first.toMap());
  }

  Future<int> storeCreatureImmunity(
    CreatureImmunityEntity creatureImmunity,
  ) async {
    _validatePrimaryKey(creatureImmunity);
    await _beforeStore(creatureImmunity);
    final json = prepareWriteJson(creatureImmunity.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creatureImmunity.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creatureImmunity.copyWith(
        id: await nextMaxPlusOne(_table, '`ID`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.id),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.id;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in creature_immunities');
        }
        rethrow;
      }
    }
    return creatureImmunity.id;
  }

  Future<void> updateCreatureImmunity(
    int originalKey,
    CreatureImmunityEntity creatureImmunity,
  ) async {
    _validatePrimaryKey(creatureImmunity);
    await _beforeUpdate(originalKey, creatureImmunity);
    final values = creatureImmunity.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creatureImmunity.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_immunities');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_immunities record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(CreatureImmunityEntity creatureImmunity) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CreatureImmunityEntity creatureImmunity,
  ) async {}

  void _validatePrimaryKey(CreatureImmunityEntity creatureImmunity) {
    if (creatureImmunity.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
