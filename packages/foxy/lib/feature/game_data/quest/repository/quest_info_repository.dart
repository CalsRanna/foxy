import 'package:foxy/feature/game_data/quest/entity/quest_info_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_info_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'InfoName_lang_zhCN')
class QuestInfoRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _QuestInfoRepositoryMixin {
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
    if (id > 65535) {
      throw IdExhaustedException(
        'quest info ID exceeds the QuestInfoID referenceable range',
      );
    }
    return id;
  }
}
