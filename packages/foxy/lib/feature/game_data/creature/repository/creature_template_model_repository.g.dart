// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_template_model_repository.dart';

mixin _CreatureTemplateModelRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_template_model';

  Future<CreatureTemplateModelKey> copyCreatureTemplateModel(
    CreatureTemplateModelKey key,
  ) async {
    final source = await getCreatureTemplateModel(key);
    if (source == null) {
      throw RecordNotFoundException('creature_template_model record not found');
    }
    final blank = await createCreatureTemplateModel(source.creatureID);
    final copied = source.copyWith(
      creatureID: blank.creatureID,
      idx: blank.idx,
    );
    return storeCreatureTemplateModel(copied);
  }

  Future<int> countCreatureTemplateModels(int creatureID) {
    return laconic.table(_table).where('`CreatureID`', creatureID).count();
  }

  Future<CreatureTemplateModelEntity> createCreatureTemplateModel(
    int creatureID,
  ) async {
    return CreatureTemplateModelEntity(
      creatureID: creatureID,
      idx: await nextMaxPlusOne(
        _table,
        '`Idx`',
        where: {'`CreatureID`': creatureID},
      ),
    );
  }

  Future<void> destroyCreatureTemplateModel(
    CreatureTemplateModelKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_template_model record not found');
    }
  }

  Future<CreatureTemplateModelEntity?> getCreatureTemplateModel(
    CreatureTemplateModelKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureTemplateModelEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefCreatureTemplateModelEntity>> getBriefCreatureTemplateModels(
    int creatureID, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`CreatureID`',
      '`Idx`',
      '`CreatureDisplayID`',
      '`DisplayScale`',
      '`Probability`',
      '`VerifiedBuild`',
    ]);
    builder = builder.where('`CreatureID`', creatureID);
    builder = builder.orderBy('`CreatureID`').orderBy('`Idx`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefCreatureTemplateModelEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<CreatureTemplateModelKey> storeCreatureTemplateModel(
    CreatureTemplateModelEntity creatureTemplateModel,
  ) async {
    await _beforeStore(creatureTemplateModel);
    final json = prepareWriteJson(creatureTemplateModel.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          CreatureTemplateModelKey.fromEntity(creatureTemplateModel),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creatureTemplateModel.copyWith(
        idx: await _nextSequence(creatureTemplateModel),
      );
      await _beforeStore(retried);
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(CreatureTemplateModelKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return CreatureTemplateModelKey.fromEntity(retried);
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in creature_template_model',
          );
        }
        rethrow;
      }
    }
    return CreatureTemplateModelKey.fromEntity(creatureTemplateModel);
  }

  Future<void> updateCreatureTemplateModel(
    CreatureTemplateModelKey originalKey,
    CreatureTemplateModelEntity creatureTemplateModel,
  ) async {
    await _beforeUpdate(originalKey, creatureTemplateModel);
    final values = creatureTemplateModel.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          CreatureTemplateModelKey.fromEntity(creatureTemplateModel),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_template_model');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_template_model record not found');
    }
  }

  Future<void> _beforeDestroy(CreatureTemplateModelKey key) async {}

  Future<void> _beforeStore(
    CreatureTemplateModelEntity creatureTemplateModel,
  ) async {}

  Future<void> _beforeUpdate(
    CreatureTemplateModelKey originalKey,
    CreatureTemplateModelEntity creatureTemplateModel,
  ) async {}

  Future<int> _nextSequence(CreatureTemplateModelEntity row) async {
    return (await createCreatureTemplateModel(row.creatureID)).idx;
  }

  Map<String, Object?> activityKey(CreatureTemplateModelKey key) => {
    'CreatureID': key.creatureID,
    'Idx': key.idx,
  };

  QueryBuilder _whereKey(QueryBuilder builder, CreatureTemplateModelKey key) {
    var query = builder;
    query = query.where('`CreatureID`', key.creatureID);
    query = query.where('`Idx`', key.idx);
    return query;
  }
}
