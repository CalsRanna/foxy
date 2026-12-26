import 'package:foxy/feature/game_data/quest/entity/quest_sort_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_sort_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'SortName_lang_zhCN')
class QuestSortRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _QuestSortRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<int> nextMaxPlusOne(
    String table,
    String column, {
    Map<String, Object?> where = const {},
    int firstValue = 1,
  }) async {
    final id = await super.nextMaxPlusOne(
      table,
      column,
      where: where,
      firstValue: firstValue,
    );
    if (id > 32768) {
      throw IdExhaustedException(
        'quest sort ID exceeds the QuestSortID referenceable range',
      );
    }
    return id;
  }
}
