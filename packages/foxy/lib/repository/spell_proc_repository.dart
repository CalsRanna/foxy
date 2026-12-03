import 'package:foxy/entity/spell_proc_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'spell_proc_repository.g.dart';

@FoxyRepository()
class SpellProcRepository with RepositoryMixin, _SpellProcRepositoryMixin {
  Future<SpellProcEntity> createSpellProc([int? spellId]) async {
    return SpellProcEntity(
      spellId: spellId ?? await nextMaxPlusOne(_table, 'SpellId'),
    );
  }

  @override
  Future<SpellProcEntity?> getSpellProc(int key) async {
    if (key == 0) return null;
    if (key < 0) {
      final results = await _whereKey(
        laconic.table(_table),
        key,
      ).limit(1).get();
      if (results.isEmpty) return null;
      return SpellProcEntity.fromJson(results.first.toMap());
    }

    final direct = await laconic.table(_table).whereIn('`SpellId`', [
      key,
      -key,
    ]).get();
    if (direct.isNotEmpty) {
      final entities = direct
          .map((row) => SpellProcEntity.fromJson(row.toMap()))
          .toList();
      for (final entity in entities) {
        if (entity.spellId == key) return entity;
      }
      return entities.first;
    }

    final firstSpellId = await _getFirstSpellId(key);
    if (firstSpellId == null || firstSpellId == key) return null;
    final rankResults = await _whereKey(
      laconic.table(_table),
      -firstSpellId,
    ).limit(1).get();
    if (rankResults.isEmpty) return null;
    return SpellProcEntity.fromJson(rankResults.first.toMap());
  }

  @override
  Future<int> storeSpellProc(SpellProcEntity spellProc) async {
    if (spellProc.spellId == 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(spellProc);
    final json = prepareWriteJson(spellProc.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellProc.spellId),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in spell_proc');
      }
      rethrow;
    }
    return spellProc.spellId;
  }

  @override
  Future<void> _beforeUpdate(int originalKey, SpellProcEntity spellProc) async {
    if (spellProc.spellId == 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before update',
      );
    }
  }

  Future<int?> _getFirstSpellId(int spellId) async {
    final results = await laconic
        .table('spell_ranks')
        .select(['first_spell_id'])
        .where('spell_id', spellId)
        .limit(1)
        .get();
    if (results.isEmpty) return null;
    final value = results.first.toMap()['first_spell_id'];
    if (value is int) return value == 0 ? null : value;
    if (value is num) return value.toInt() == 0 ? null : value.toInt();
    final parsed = int.tryParse('$value');
    return parsed == 0 ? null : parsed;
  }
}
