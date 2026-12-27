// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_access_requirement_repository.dart';

mixin _DungeonAccessRequirementRepositoryMixin on RepositoryMixin {
  String get _table => 'dungeon_access_requirements';

  Future<DungeonAccessRequirementKey> copyDungeonAccessRequirement(
    DungeonAccessRequirementKey key,
  ) async {
    final source = await getDungeonAccessRequirement(key);
    if (source == null) {
      throw RecordNotFoundException(
        'dungeon_access_requirements record not found',
      );
    }
    final blank = await createDungeonAccessRequirement(source.dungeonAccessId);
    final copied = source.copyWith(
      dungeonAccessId: blank.dungeonAccessId,
      requirementType: blank.requirementType,
      requirementId: blank.requirementId,
    );
    await storeDungeonAccessRequirement(copied);
    return DungeonAccessRequirementKey.fromEntity(copied);
  }

  Future<int> countDungeonAccessRequirements(int dungeonAccessId) {
    return laconic
        .table(_table)
        .where('`dungeon_access_id`', dungeonAccessId)
        .count();
  }

  Future<DungeonAccessRequirementEntity> createDungeonAccessRequirement(
    int dungeonAccessId,
  ) async {
    return DungeonAccessRequirementEntity(
      dungeonAccessId: dungeonAccessId,
      requirementType: await nextMaxPlusOne(
        _table,
        '`requirement_type`',
        where: {'`dungeon_access_id`': dungeonAccessId},
      ),
      requirementId: await nextMaxPlusOne(
        _table,
        '`requirement_id`',
        where: {'`dungeon_access_id`': dungeonAccessId},
      ),
    );
  }

  Future<void> destroyDungeonAccessRequirement(
    DungeonAccessRequirementKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'dungeon_access_requirements record not found',
      );
    }
  }

  Future<DungeonAccessRequirementEntity?> getDungeonAccessRequirement(
    DungeonAccessRequirementKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DungeonAccessRequirementEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefDungeonAccessRequirementEntity>>
  getBriefDungeonAccessRequirements(int dungeonAccessId, {int page = 1}) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`dungeon_access_id`',
      '`requirement_type`',
      '`requirement_id`',
      '`faction`',
      '`priority`',
      '`leader_only`',
      '`comment`',
    ]);
    builder = builder.where('`dungeon_access_id`', dungeonAccessId);
    builder = builder
        .orderBy('`dungeon_access_id`')
        .orderBy('`requirement_type`')
        .orderBy('`requirement_id`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefDungeonAccessRequirementEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeDungeonAccessRequirement(
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) async {
    await _beforeStore(dungeonAccessRequirement);
    final json = prepareWriteJson(dungeonAccessRequirement.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          DungeonAccessRequirementKey.fromEntity(dungeonAccessRequirement),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException(
        'duplicate key in dungeon_access_requirements',
      );
    }
  }

  Future<void> updateDungeonAccessRequirement(
    DungeonAccessRequirementKey originalKey,
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) async {
    await _beforeUpdate(originalKey, dungeonAccessRequirement);
    final values = dungeonAccessRequirement.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          DungeonAccessRequirementKey.fromEntity(dungeonAccessRequirement),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in dungeon_access_requirements',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'dungeon_access_requirements record not found',
      );
    }
  }

  Future<void> _beforeDestroy(DungeonAccessRequirementKey key) async {}

  Future<void> _beforeStore(
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) async {}

  Future<void> _beforeUpdate(
    DungeonAccessRequirementKey originalKey,
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) async {}

  Map<String, Object?> activityKey(DungeonAccessRequirementKey key) => {
    'dungeon_access_id': key.dungeonAccessId,
    'requirement_type': key.requirementType,
    'requirement_id': key.requirementId,
  };

  QueryBuilder _whereKey(
    QueryBuilder builder,
    DungeonAccessRequirementKey key,
  ) {
    var query = builder;
    query = query.where('`dungeon_access_id`', key.dungeonAccessId);
    query = query.where('`requirement_type`', key.requirementType);
    query = query.where('`requirement_id`', key.requirementId);
    return query;
  }
}
