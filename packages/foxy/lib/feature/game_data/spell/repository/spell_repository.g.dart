// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_repository.dart';

final class SpellFilter {
  final String id;
  final String name;

  const SpellFilter({this.id = '', this.name = ''});

  factory SpellFilter.fromJson(Map<String, dynamic> json) {
    return SpellFilter(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  SpellFilter copyWith({String? id, String? name}) {
    return SpellFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _SpellRepositoryMixin on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_spell';

  Future<int> copySpell(int key) async {
    final source = await getSpell(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_spell record not found');
    }
    final blank = await createSpell();
    final copied = source.copyWith(id: blank.id);
    return storeSpell(copied);
  }

  Future<int> countSpells({SpellFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<SpellEntity> createSpell() async {
    return SpellEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroySpell(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell record not found');
    }
  }

  Future<SpellEntity?> getSpell(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefSpellEntity>> getBriefSpells({
    int page = 1,
    SpellFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`ID`']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefSpellEntity.fromJson(e.toMap())).toList();
  }

  Future<List<SpellEntity>> getSpells() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => SpellEntity.fromJson(e.toMap())).toList();
  }

  Future<List<DbcLocaleFieldValue>> getSpellLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeSpell(SpellEntity spell) async {
    if (spell.id <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(spell);
    final json = prepareWriteJson(spell.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spell.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spell.copyWith(id: await nextMaxPlusOne(_table, '`ID`'));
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_spell');
        }
        rethrow;
      }
    }
    return spell.id;
  }

  Future<void> updateSpell(int originalKey, SpellEntity spell) async {
    await _beforeUpdate(originalKey, spell);
    final values = spell.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spell.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_spell');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell record not found');
    }
  }

  Future<void> updateSpellLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(QueryBuilder builder, SpellFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where(
        '`ID`',
        '%${ParseUtil.escapeLike(filter.id)}%',
        comparator: 'like',
      );
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`ds`.`Name_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SpellEntity spell) async {}

  Future<void> _beforeUpdate(int originalKey, SpellEntity spell) async {}

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
