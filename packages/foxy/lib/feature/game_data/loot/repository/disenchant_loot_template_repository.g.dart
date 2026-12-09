// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disenchant_loot_template_repository.dart';

final class DisenchantLootTemplateFilter {
  final String entry;
  final String name;

  const DisenchantLootTemplateFilter({this.entry = '', this.name = ''});

  factory DisenchantLootTemplateFilter.fromJson(Map<String, dynamic> json) {
    return DisenchantLootTemplateFilter(
      entry: json['entry']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  DisenchantLootTemplateFilter copyWith({String? entry, String? name}) {
    return DisenchantLootTemplateFilter(
      entry: entry ?? this.entry,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() {
    return {'entry': entry, 'name': name};
  }
}

mixin _DisenchantLootTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'disenchant_loot_template';

  Future<DisenchantLootTemplateKey> copyDisenchantLootTemplate(
    DisenchantLootTemplateKey key,
  ) async {
    final source = await getDisenchantLootTemplate(key);
    if (source == null) {
      throw RecordNotFoundException(
        'disenchant_loot_template record not found',
      );
    }
    final blank = await createDisenchantLootTemplate();
    final copied = source.copyWith(entry: blank.entry, item: blank.item);
    await storeDisenchantLootTemplate(copied);
    return DisenchantLootTemplateKey.fromEntity(copied);
  }

  Future<int> countDisenchantLootTemplates({
    DisenchantLootTemplateFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<DisenchantLootTemplateEntity> createDisenchantLootTemplate() async {
    return DisenchantLootTemplateEntity(
      entry: await nextMaxPlusOne(_table, '`Entry`'),
      item: await nextMaxPlusOne(_table, '`Item`'),
    );
  }

  Future<void> destroyDisenchantLootTemplate(
    DisenchantLootTemplateKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'disenchant_loot_template record not found',
      );
    }
  }

  Future<DisenchantLootTemplateEntity?> getDisenchantLootTemplate(
    DisenchantLootTemplateKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DisenchantLootTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefDisenchantLootTemplateEntity>>
  getBriefDisenchantLootTemplates({
    int page = 1,
    DisenchantLootTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`Entry`',
      '`Item`',
      '`Reference`',
      '`Chance`',
      '`QuestRequired`',
      '`GroupId`',
      '`MinCount`',
      '`MaxCount`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`Entry`').orderBy('`Item`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefDisenchantLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<DisenchantLootTemplateEntity>>
  getDisenchantLootTemplates() async {
    var builder = laconic.table(_table).orderBy('`Entry`').orderBy('`Item`');
    final results = await builder.get();
    return results
        .map((e) => DisenchantLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeDisenchantLootTemplate(
    DisenchantLootTemplateEntity disenchantLootTemplate,
  ) async {
    await _beforeStore(disenchantLootTemplate);
    final json = prepareWriteJson(disenchantLootTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          DisenchantLootTemplateKey.fromEntity(disenchantLootTemplate),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = disenchantLootTemplate.copyWith(
        item: await nextMaxPlusOne(
          _table,
          '`Item`',
          where: {'`Entry`': disenchantLootTemplate.entry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(DisenchantLootTemplateKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in disenchant_loot_template',
          );
        }
        rethrow;
      }
    }
  }

  Future<void> updateDisenchantLootTemplate(
    DisenchantLootTemplateKey originalKey,
    DisenchantLootTemplateEntity disenchantLootTemplate,
  ) async {
    await _beforeUpdate(originalKey, disenchantLootTemplate);
    final values = disenchantLootTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          DisenchantLootTemplateKey.fromEntity(disenchantLootTemplate),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in disenchant_loot_template',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'disenchant_loot_template record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    DisenchantLootTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry.isNotEmpty) {
      builder = builder.where(
        '`Entry`',
        '%${ParseUtil.escapeLike(filter.entry)}%',
        comparator: 'like',
      );
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`it`.`name`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(DisenchantLootTemplateKey key) async {}

  Future<void> _beforeStore(
    DisenchantLootTemplateEntity disenchantLootTemplate,
  ) async {}

  Future<void> _beforeUpdate(
    DisenchantLootTemplateKey originalKey,
    DisenchantLootTemplateEntity disenchantLootTemplate,
  ) async {}

  Map<String, Object?> activityKey(DisenchantLootTemplateKey key) => {
    'Entry': key.entry,
    'Item': key.item,
  };

  QueryBuilder _whereKey(QueryBuilder builder, DisenchantLootTemplateKey key) {
    var query = builder;
    query = query.where('`Entry`', key.entry);
    query = query.where('`Item`', key.item);
    return query;
  }
}
