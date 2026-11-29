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
