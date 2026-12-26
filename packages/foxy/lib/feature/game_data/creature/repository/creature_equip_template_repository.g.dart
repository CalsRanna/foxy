// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_equip_template_repository.dart';

mixin _CreatureEquipTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_equip_template';

  Future<CreatureEquipTemplateKey> copyCreatureEquipTemplate(
    CreatureEquipTemplateKey key,
  ) async {
    final source = await getCreatureEquipTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('creature_equip_template record not found');
    }
    final blank = await createCreatureEquipTemplate(source.creatureID);
    final copied = source.copyWith(creatureID: blank.creatureID, id: blank.id);
    return storeCreatureEquipTemplate(copied);
  }

  Future<int> countCreatureEquipTemplates(int creatureID) {
    return laconic.table(_table).where('`CreatureID`', creatureID).count();
  }

  Future<CreatureEquipTemplateEntity> createCreatureEquipTemplate(
    int creatureID,
  ) async {
    return CreatureEquipTemplateEntity(
      creatureID: creatureID,
      id: await nextMaxPlusOne(
        _table,
        '`ID`',
        where: {'`CreatureID`': creatureID},
      ),
    );
  }

  Future<void> destroyCreatureEquipTemplate(
    CreatureEquipTemplateKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_equip_template record not found');
    }
  }

  Future<CreatureEquipTemplateEntity?> getCreatureEquipTemplate(
    CreatureEquipTemplateKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureEquipTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefCreatureEquipTemplateEntity>> getBriefCreatureEquipTemplates(
    int creatureID, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`CreatureID`',
      '`ID`',
      '`ItemID1`',
      '`ItemID2`',
      '`ItemID3`',
      '`VerifiedBuild`',
    ]);
    builder = builder.where('`CreatureID`', creatureID);
    builder = builder.orderBy('`CreatureID`').orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefCreatureEquipTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<CreatureEquipTemplateKey> storeCreatureEquipTemplate(
    CreatureEquipTemplateEntity creatureEquipTemplate,
  ) async {
    await _beforeStore(creatureEquipTemplate);
    final json = prepareWriteJson(creatureEquipTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          CreatureEquipTemplateKey.fromEntity(creatureEquipTemplate),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creatureEquipTemplate.copyWith(
        id: await _nextSequence(creatureEquipTemplate),
      );
      await _beforeStore(retried);
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(CreatureEquipTemplateKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return CreatureEquipTemplateKey.fromEntity(retried);
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in creature_equip_template',
          );
        }
        rethrow;
      }
    }
    return CreatureEquipTemplateKey.fromEntity(creatureEquipTemplate);
  }

  Future<void> updateCreatureEquipTemplate(
    CreatureEquipTemplateKey originalKey,
    CreatureEquipTemplateEntity creatureEquipTemplate,
  ) async {
    await _beforeUpdate(originalKey, creatureEquipTemplate);
    final values = creatureEquipTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          CreatureEquipTemplateKey.fromEntity(creatureEquipTemplate),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_equip_template');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_equip_template record not found');
    }
  }

  Future<void> _beforeDestroy(CreatureEquipTemplateKey key) async {}

  Future<void> _beforeStore(
    CreatureEquipTemplateEntity creatureEquipTemplate,
  ) async {}

  Future<void> _beforeUpdate(
    CreatureEquipTemplateKey originalKey,
    CreatureEquipTemplateEntity creatureEquipTemplate,
  ) async {}

  Future<int> _nextSequence(CreatureEquipTemplateEntity row) async {
    return (await createCreatureEquipTemplate(row.creatureID)).id;
  }

  Map<String, Object?> activityKey(CreatureEquipTemplateKey key) => {
    'CreatureID': key.creatureID,
    'ID': key.id,
  };

  QueryBuilder _whereKey(QueryBuilder builder, CreatureEquipTemplateKey key) {
    var query = builder;
    query = query.where('`CreatureID`', key.creatureID);
    query = query.where('`ID`', key.id);
    return query;
  }
}
