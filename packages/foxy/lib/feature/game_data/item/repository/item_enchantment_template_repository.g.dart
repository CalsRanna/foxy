// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_enchantment_template_repository.dart';

final class ItemEnchantmentTemplateFilter {
  final String entry;
  final String ench;

  const ItemEnchantmentTemplateFilter({this.entry = '', this.ench = ''});

  factory ItemEnchantmentTemplateFilter.fromJson(Map<String, dynamic> json) {
    return ItemEnchantmentTemplateFilter(
      entry: json['entry']?.toString() ?? '',
      ench: json['ench']?.toString() ?? '',
    );
  }

  ItemEnchantmentTemplateFilter copyWith({String? entry, String? ench}) {
    return ItemEnchantmentTemplateFilter(
      entry: entry ?? this.entry,
      ench: ench ?? this.ench,
    );
  }

  Map<String, dynamic> toJson() {
    return {'entry': entry, 'ench': ench};
  }
}

mixin _ItemEnchantmentTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'item_enchantment_template';

  Future<ItemEnchantmentTemplateKey> copyItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey key,
  ) async {
    final source = await getItemEnchantmentTemplate(key);
    if (source == null) {
      throw RecordNotFoundException(
        'item_enchantment_template record not found',
      );
    }
    final blank = await createItemEnchantmentTemplate();
    final copied = source.copyWith(entry: blank.entry, ench: blank.ench);
    await storeItemEnchantmentTemplate(copied);
    return ItemEnchantmentTemplateKey.fromEntity(copied);
  }

  Future<int> countItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ItemEnchantmentTemplateEntity> createItemEnchantmentTemplate() async {
    return ItemEnchantmentTemplateEntity(
      entry: await nextMaxPlusOne(_table, '`entry`'),
      ench: await nextMaxPlusOne(_table, '`ench`'),
    );
  }

  Future<void> destroyItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'item_enchantment_template record not found',
      );
    }
  }

  Future<ItemEnchantmentTemplateEntity?> getItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemEnchantmentTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentTemplates({
    int page = 1,
    ItemEnchantmentTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`entry`',
      '`ench`',
      '`chance`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`entry`').orderBy('`ench`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefItemEnchantmentTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ItemEnchantmentTemplateEntity>>
  getItemEnchantmentTemplates() async {
    var builder = laconic.table(_table).orderBy('`entry`').orderBy('`ench`');
    final results = await builder.get();
    return results
        .map((e) => ItemEnchantmentTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeItemEnchantmentTemplate(
    ItemEnchantmentTemplateEntity itemEnchantmentTemplate,
  ) async {
    await _beforeStore(itemEnchantmentTemplate);
    final json = prepareWriteJson(itemEnchantmentTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          ItemEnchantmentTemplateKey.fromEntity(itemEnchantmentTemplate),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in item_enchantment_template');
    }
  }

  Future<void> updateItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey originalKey,
    ItemEnchantmentTemplateEntity itemEnchantmentTemplate,
  ) async {
    await _beforeUpdate(originalKey, itemEnchantmentTemplate);
    final values = itemEnchantmentTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          ItemEnchantmentTemplateKey.fromEntity(itemEnchantmentTemplate),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in item_enchantment_template',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'item_enchantment_template record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemEnchantmentTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry.isNotEmpty) {
      builder = builder.where(
        '`entry`',
        '%${ParseUtil.escapeLike(filter.entry)}%',
        comparator: 'like',
      );
    }
    if (filter.ench.isNotEmpty) {
      builder = builder.where(
        '`ench`',
        '%${ParseUtil.escapeLike(filter.ench)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(ItemEnchantmentTemplateKey key) async {}

  Future<void> _beforeStore(
    ItemEnchantmentTemplateEntity itemEnchantmentTemplate,
  ) async {}

  Future<void> _beforeUpdate(
    ItemEnchantmentTemplateKey originalKey,
    ItemEnchantmentTemplateEntity itemEnchantmentTemplate,
  ) async {}

  Map<String, Object?> activityKey(ItemEnchantmentTemplateKey key) => {
    'entry': key.entry,
    'ench': key.ench,
  };

  QueryBuilder _whereKey(QueryBuilder builder, ItemEnchantmentTemplateKey key) {
    var query = builder;
    query = query.where('`entry`', key.entry);
    query = query.where('`ench`', key.ench);
    return query;
  }
}
