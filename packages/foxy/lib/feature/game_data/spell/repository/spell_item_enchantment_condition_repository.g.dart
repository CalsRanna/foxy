// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_item_enchantment_condition_repository.dart';

final class SpellItemEnchantmentConditionFilter {
  final int id;

  const SpellItemEnchantmentConditionFilter({this.id = 0});

  factory SpellItemEnchantmentConditionFilter.fromJson(
    Map<String, dynamic> json,
  ) {
    return SpellItemEnchantmentConditionFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
    );
  }

  SpellItemEnchantmentConditionFilter copyWith({int? id}) {
    return SpellItemEnchantmentConditionFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _SpellItemEnchantmentConditionRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_spell_item_enchantment_condition';

  Future<void> destroySpellItemEnchantmentCondition(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_spell_item_enchantment_condition record not found',
      );
    }
  }

  Future<SpellItemEnchantmentConditionEntity?> getSpellItemEnchantmentCondition(
    int key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellItemEnchantmentConditionEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSpellItemEnchantmentCondition(
    SpellItemEnchantmentConditionEntity spellItemEnchantmentCondition,
  ) async {
    _validatePrimaryKey(spellItemEnchantmentCondition);
    await _beforeStore(spellItemEnchantmentCondition);
    final json = prepareWriteJson(spellItemEnchantmentCondition.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellItemEnchantmentCondition.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellItemEnchantmentCondition.copyWith(
        id: await nextMaxPlusOne(_table, '`ID`'),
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
          throw DuplicateKeyException(
            'duplicate key in foxy.dbc_spell_item_enchantment_condition',
          );
        }
        rethrow;
      }
    }
    return spellItemEnchantmentCondition.id;
  }

  Future<void> updateSpellItemEnchantmentCondition(
    int originalKey,
    SpellItemEnchantmentConditionEntity spellItemEnchantmentCondition,
  ) async {
    _validatePrimaryKey(spellItemEnchantmentCondition);
    await _beforeUpdate(originalKey, spellItemEnchantmentCondition);
    final values = spellItemEnchantmentCondition.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellItemEnchantmentCondition.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_spell_item_enchantment_condition',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_spell_item_enchantment_condition record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    SpellItemEnchantmentConditionEntity spellItemEnchantmentCondition,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellItemEnchantmentConditionEntity spellItemEnchantmentCondition,
  ) async {}

  void _validatePrimaryKey(
    SpellItemEnchantmentConditionEntity spellItemEnchantmentCondition,
  ) {
    if (spellItemEnchantmentCondition.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
