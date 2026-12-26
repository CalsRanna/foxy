import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'smart_script_repository.g.dart';

@FoxyRepository(
  listQuery: true,
  autoIncrementKey: 'id',
  autoIncrementScope: ['entryOrGuid', 'sourceType'],
)
@FoxyFilter.integer('entryOrGuid')
@FoxyFilter.integer('sourceType', defaultValue: -1)
@FoxyFilter.text('comment')
class SmartScriptRepository with RepositoryMixin, _SmartScriptRepositoryMixin {
  static const primaryKeyColumns = {'entryorguid', 'source_type', 'id', 'link'};

  @override
  Future<SmartScriptKey> copySmartScript(SmartScriptKey key) async {
    final script = await getSmartScript(key);
    if (script == null) {
      throw RecordNotFoundException('record not found');
    }
    final nextId = await nextMaxPlusOne(
      _table,
      'id',
      where: {
        'entryorguid': script.entryOrGuid,
        'source_type': script.sourceType,
      },
    );
    final candidate = script.copyWith(id: nextId);
    await storeSmartScript(candidate);
    return SmartScriptKey.fromEntity(candidate);
  }

  @override
  Future<SmartScriptEntity> createSmartScript({
    int entryOrGuid = 0,
    int sourceType = 0,
  }) async {
    var nextId = await nextMaxPlusOne(
      _table,
      'id',
      where: {'entryorguid': entryOrGuid, 'source_type': sourceType},
    );
    return SmartScriptEntity(
      entryOrGuid: entryOrGuid,
      sourceType: sourceType,
      id: nextId,
    );
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, SmartScriptFilter? filter) {
    if (filter == null) return builder;
    if (filter.entryOrGuid != 0) {
      builder = builder.where('entryorguid', filter.entryOrGuid);
    }
    if (filter.sourceType != -1) {
      builder = builder.where('source_type', filter.sourceType);
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.where(
        'comment',
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
