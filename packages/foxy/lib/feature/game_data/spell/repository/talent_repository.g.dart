// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'talent_repository.dart';

final class TalentFilter {
  final int id;
  final String spell;

  const TalentFilter({this.id = 0, this.spell = ''});

  factory TalentFilter.fromJson(Map<String, dynamic> json) {
    return TalentFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      spell: json['spell']?.toString() ?? '',
    );
  }

  TalentFilter copyWith({int? id, String? spell}) {
    return TalentFilter(id: id ?? this.id, spell: spell ?? this.spell);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'spell': spell};
  }
}

mixin _TalentRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_talent';

  Future<int> copyTalent(int key) async {
    final source = await getTalent(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_talent record not found');
    }
    final blank = await createTalent();
    final copied = source.copyWith(id: blank.id);
    return storeTalent(copied);
  }

  Future<int> countTalents({TalentFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<TalentEntity> createTalent() async {
    return TalentEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyTalent(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_talent record not found');
    }
  }

  Future<TalentEntity?> getTalent(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return TalentEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefTalentEntity>> getBriefTalents({
    int page = 1,
    TalentFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`TabID`',
      '`TierID`',
      '`ColumnIndex`',
      '`SpellRank0`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefTalentEntity.fromJson(e.toMap())).toList();
  }

  Future<List<TalentEntity>> getTalents() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => TalentEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeTalent(TalentEntity talent) async {
    _validatePrimaryKey(talent);
    await _beforeStore(talent);
    final json = prepareWriteJson(talent.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(talent.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = talent.copyWith(id: await nextMaxPlusOne(_table, '`ID`'));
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_talent');
        }
        rethrow;
      }
    }
    return talent.id;
  }

  Future<void> updateTalent(int originalKey, TalentEntity talent) async {
    _validatePrimaryKey(talent);
    await _beforeUpdate(originalKey, talent);
    final values = talent.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(talent.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_talent');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_talent record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, TalentFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.spell.isNotEmpty) {
      builder = builder.where(
        '`ds`.`Name_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.spell)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(TalentEntity talent) async {}

  Future<void> _beforeUpdate(int originalKey, TalentEntity talent) async {}

  void _validatePrimaryKey(TalentEntity talent) {
    if (talent.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
