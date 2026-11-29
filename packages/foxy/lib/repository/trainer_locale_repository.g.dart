// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_locale_repository.dart';

mixin _TrainerLocaleRepositoryMixin on RepositoryMixin {
  String get _table => 'trainer_locale';

  Future<void> destroyTrainerLocale(TrainerLocaleKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('trainer_locale record not found');
    }
  }

  Future<TrainerLocaleEntity?> getTrainerLocale(TrainerLocaleKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return TrainerLocaleEntity.fromJson(results.first.toMap());
  }

  Future<void> storeTrainerLocale(TrainerLocaleEntity trainerLocale) async {
    await _beforeStore(trainerLocale);
    final json = prepareWriteJson(trainerLocale.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(TrainerLocaleKey.fromEntity(trainerLocale)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = trainerLocale.copyWith(
        id: await nextMaxPlusOne(_table, '`Id`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(TrainerLocaleKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in trainer_locale');
        }
        rethrow;
      }
    }
  }

  Future<void> updateTrainerLocale(
    TrainerLocaleKey originalKey,
    TrainerLocaleEntity trainerLocale,
  ) async {
    await _beforeUpdate(originalKey, trainerLocale);
    final values = trainerLocale.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(TrainerLocaleKey.fromEntity(trainerLocale)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in trainer_locale');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('trainer_locale record not found');
    }
  }

  Future<void> _beforeDestroy(TrainerLocaleKey key) async {}

  Future<void> _beforeStore(TrainerLocaleEntity trainerLocale) async {}

  Future<void> _beforeUpdate(
    TrainerLocaleKey originalKey,
    TrainerLocaleEntity trainerLocale,
  ) async {}

  Map<String, Object?> activityKey(TrainerLocaleKey key) => {
    'Id': key.id,
    'locale': key.locale,
  };

  QueryBuilder _whereKey(QueryBuilder builder, TrainerLocaleKey key) {
    var query = builder;
    query = query.where('`Id`', key.id);
    query = query.where('`locale`', key.locale);
    return query;
  }
}
