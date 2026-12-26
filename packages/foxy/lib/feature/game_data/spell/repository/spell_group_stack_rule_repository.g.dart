// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_group_stack_rule_repository.dart';

final class SpellGroupStackRuleFilter {
  final int groupId;
  final String description;

  const SpellGroupStackRuleFilter({this.groupId = 0, this.description = ''});

  factory SpellGroupStackRuleFilter.fromJson(Map<String, dynamic> json) {
    return SpellGroupStackRuleFilter(
      groupId: (json['groupId'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
    );
  }

  SpellGroupStackRuleFilter copyWith({int? groupId, String? description}) {
    return SpellGroupStackRuleFilter(
      groupId: groupId ?? this.groupId,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {'groupId': groupId, 'description': description};
  }
}

mixin _SpellGroupStackRuleRepositoryMixin on RepositoryMixin {
  String get _table => 'spell_group_stack_rules';

  Future<int> copySpellGroupStackRule(int key) async {
    final source = await getSpellGroupStackRule(key);
    if (source == null) {
      throw RecordNotFoundException('spell_group_stack_rules record not found');
    }
    final blank = await createSpellGroupStackRule();
    final copied = source.copyWith(groupId: blank.groupId);
    return storeSpellGroupStackRule(copied);
  }

  Future<int> countSpellGroupStackRules({
    SpellGroupStackRuleFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<SpellGroupStackRuleEntity> createSpellGroupStackRule() async {
    return SpellGroupStackRuleEntity(
      groupId: await nextMaxPlusOne(_table, '`group_id`'),
    );
  }

  Future<void> destroySpellGroupStackRule(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('spell_group_stack_rules record not found');
    }
  }

  Future<SpellGroupStackRuleEntity?> getSpellGroupStackRule(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellGroupStackRuleEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefSpellGroupStackRuleEntity>> getBriefSpellGroupStackRules({
    int page = 1,
    SpellGroupStackRuleFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`group_id`',
      '`stack_rule`',
      '`description`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`group_id`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefSpellGroupStackRuleEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<SpellGroupStackRuleEntity>> getSpellGroupStackRules() async {
    var builder = laconic.table(_table).orderBy('`group_id`');
    final results = await builder.get();
    return results
        .map((e) => SpellGroupStackRuleEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeSpellGroupStackRule(
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) async {
    _validatePrimaryKey(spellGroupStackRule);
    await _beforeStore(spellGroupStackRule);
    final json = prepareWriteJson(spellGroupStackRule.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellGroupStackRule.groupId),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellGroupStackRule.copyWith(
        groupId: await nextMaxPlusOne(_table, '`group_id`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.groupId),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.groupId;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in spell_group_stack_rules',
          );
        }
        rethrow;
      }
    }
    return spellGroupStackRule.groupId;
  }

  Future<void> updateSpellGroupStackRule(
    int originalKey,
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) async {
    _validatePrimaryKey(spellGroupStackRule);
    await _beforeUpdate(originalKey, spellGroupStackRule);
    final values = spellGroupStackRule.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellGroupStackRule.groupId),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in spell_group_stack_rules');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('spell_group_stack_rules record not found');
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    SpellGroupStackRuleFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.groupId != 0) {
      builder = builder.where('`group_id`', filter.groupId);
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        '`description`',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) async {}

  void _validatePrimaryKey(SpellGroupStackRuleEntity spellGroupStackRule) {
    if (spellGroupStackRule.groupId <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'group_id': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`group_id`', key);
  }
}
