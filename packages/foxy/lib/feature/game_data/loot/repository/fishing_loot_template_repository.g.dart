// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fishing_loot_template_repository.dart';

final class FishingLootTemplateFilter {
  final int entry;
  final String areaName;
  final String name;

  const FishingLootTemplateFilter({
    this.entry = 0,
    this.areaName = '',
    this.name = '',
  });

  factory FishingLootTemplateFilter.fromJson(Map<String, dynamic> json) {
    return FishingLootTemplateFilter(
      entry: (json['entry'] as num?)?.toInt() ?? 0,
      areaName: json['areaName']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  FishingLootTemplateFilter copyWith({
    int? entry,
    String? areaName,
    String? name,
  }) {
    return FishingLootTemplateFilter(
      entry: entry ?? this.entry,
      areaName: areaName ?? this.areaName,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() {
    return {'entry': entry, 'areaName': areaName, 'name': name};
  }
}

mixin _FishingLootTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'fishing_loot_template';

  Future<FishingLootTemplateKey> copyFishingLootTemplate(
    FishingLootTemplateKey key,
  ) async {
    final source = await getFishingLootTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('fishing_loot_template record not found');
    }
    final blank = await createFishingLootTemplate();
    final copied = source.copyWith(entry: blank.entry, item: blank.item);
    await storeFishingLootTemplate(copied);
    return FishingLootTemplateKey.fromEntity(copied);
  }

  Future<int> countFishingLootTemplates({
    FishingLootTemplateFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<FishingLootTemplateEntity> createFishingLootTemplate() async {
    return FishingLootTemplateEntity(
      entry: await nextMaxPlusOne(_table, '`Entry`'),
      item: await nextMaxPlusOne(_table, '`Item`'),
    );
  }

  Future<void> destroyFishingLootTemplate(FishingLootTemplateKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('fishing_loot_template record not found');
    }
  }

  Future<FishingLootTemplateEntity?> getFishingLootTemplate(
    FishingLootTemplateKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return FishingLootTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefFishingLootTemplateEntity>> getBriefFishingLootTemplates({
    int page = 1,
    FishingLootTemplateFilter? filter,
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
        .map((e) => BriefFishingLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<FishingLootTemplateEntity>> getFishingLootTemplates() async {
    var builder = laconic.table(_table).orderBy('`Entry`').orderBy('`Item`');
    final results = await builder.get();
    return results
        .map((e) => FishingLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeFishingLootTemplate(
    FishingLootTemplateEntity fishingLootTemplate,
  ) async {
    await _beforeStore(fishingLootTemplate);
    final json = prepareWriteJson(fishingLootTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          FishingLootTemplateKey.fromEntity(fishingLootTemplate),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = fishingLootTemplate.copyWith(
        item: await nextMaxPlusOne(
          _table,
          '`Item`',
          where: {'`Entry`': fishingLootTemplate.entry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(FishingLootTemplateKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in fishing_loot_template');
        }
        rethrow;
      }
    }
  }

  Future<void> updateFishingLootTemplate(
    FishingLootTemplateKey originalKey,
    FishingLootTemplateEntity fishingLootTemplate,
  ) async {
    await _beforeUpdate(originalKey, fishingLootTemplate);
    final values = fishingLootTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          FishingLootTemplateKey.fromEntity(fishingLootTemplate),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in fishing_loot_template');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('fishing_loot_template record not found');
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    FishingLootTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('`lt`.`Entry`', filter.entry);
    }
    if (filter.areaName.isNotEmpty) {
      builder = builder.where(
        '`at`.`AreaName_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.areaName)}%',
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

  Future<void> _beforeDestroy(FishingLootTemplateKey key) async {}

  Future<void> _beforeStore(
    FishingLootTemplateEntity fishingLootTemplate,
  ) async {}

  Future<void> _beforeUpdate(
    FishingLootTemplateKey originalKey,
    FishingLootTemplateEntity fishingLootTemplate,
  ) async {}

  Map<String, Object?> activityKey(FishingLootTemplateKey key) => {
    'Entry': key.entry,
    'Item': key.item,
  };

  QueryBuilder _whereKey(QueryBuilder builder, FishingLootTemplateKey key) {
    var query = builder;
    query = query.where('`Entry`', key.entry);
    query = query.where('`Item`', key.item);
    return query;
  }
}
