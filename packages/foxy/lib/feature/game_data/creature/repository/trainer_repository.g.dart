// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_repository.dart';

final class TrainerFilter {
  final int id;
  final String greeting;

  const TrainerFilter({this.id = 0, this.greeting = ''});

  factory TrainerFilter.fromJson(Map<String, dynamic> json) {
    return TrainerFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      greeting: json['greeting']?.toString() ?? '',
    );
  }

  TrainerFilter copyWith({int? id, String? greeting}) {
    return TrainerFilter(
      id: id ?? this.id,
      greeting: greeting ?? this.greeting,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'greeting': greeting};
  }
}

mixin _TrainerRepositoryMixin on RepositoryMixin {
  String get _table => 'trainer';

  Future<int> copyTrainer(int key) async {
    final source = await getTrainer(key);
    if (source == null) {
      throw RecordNotFoundException('trainer record not found');
    }
    final blank = await createTrainer();
    final copied = source.copyWith(id: blank.id);
    return storeTrainer(copied);
  }

  Future<int> countTrainers({TrainerFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<TrainerEntity> createTrainer() async {
    return TrainerEntity(id: await nextMaxPlusOne(_table, '`Id`'));
  }

  Future<void> destroyTrainer(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('trainer record not found');
    }
  }

  Future<TrainerEntity?> getTrainer(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return TrainerEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefTrainerEntity>> getBriefTrainers({
    int page = 1,
    TrainerFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`Id`',
      '`Type`',
      '`Requirement`',
      '`Greeting`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`Id`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefTrainerEntity.fromJson(e.toMap())).toList();
  }

  Future<List<TrainerEntity>> getTrainers() async {
    var builder = laconic.table(_table).orderBy('`Id`');
    final results = await builder.get();
    return results.map((e) => TrainerEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeTrainer(TrainerEntity trainer) async {
    _validatePrimaryKey(trainer);
    await _beforeStore(trainer);
    final json = prepareWriteJson(trainer.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(trainer.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = trainer.copyWith(
        id: await nextMaxPlusOne(_table, '`Id`'),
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
          throw DuplicateKeyException('duplicate key in trainer');
        }
        rethrow;
      }
    }
    return trainer.id;
  }

  Future<void> updateTrainer(int originalKey, TrainerEntity trainer) async {
    _validatePrimaryKey(trainer);
    await _beforeUpdate(originalKey, trainer);
    final values = trainer.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(trainer.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in trainer');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('trainer record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, TrainerFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`Id`', filter.id);
    }
    if (filter.greeting.isNotEmpty) {
      builder = builder.where(
        '`Greeting`',
        '%${ParseUtil.escapeLike(filter.greeting)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(TrainerEntity trainer) async {}

  Future<void> _beforeUpdate(int originalKey, TrainerEntity trainer) async {}

  void _validatePrimaryKey(TrainerEntity trainer) {
    if (trainer.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'Id': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`Id`', key);
  }
}
