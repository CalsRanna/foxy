import 'package:foxy/feature/game_data/world/entity/instance_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/world_map_query.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'instance_template_repository.g.dart';

@FoxyRepository(listQuery: true, retryOnDuplicate: false)
@FoxyFilter.text('map', column: 'm.MapName_lang_zhCN')
@FoxyFilter.text('script', column: 't.script')
class InstanceTemplateRepository
    with RepositoryMixin, _InstanceTemplateRepositoryMixin {
  @override
  Future<int> copyInstanceTemplate(int key) async {
    throw const CopyNotSupportedException(
      'The map identifies the instance template',
    );
  }

  @override
  Future<int> countInstanceTemplates({InstanceTemplateFilter? filter}) =>
      _filteredQuery(filter).count();

  @override
  Future<InstanceTemplateEntity> createInstanceTemplate() async =>
      const InstanceTemplateEntity();

  @override
  Future<List<BriefInstanceTemplateEntity>> getBriefInstanceTemplates({
    int page = 1,
    InstanceTemplateFilter? filter,
  }) async {
    final rows = await _filteredQuery(filter)
        .select(['t.map', 't.parent', 't.script', 't.allowMount'])
        .withMapName()
        .orderBy('t.map')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefInstanceTemplateEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _filteredQuery(InstanceTemplateFilter? filter) {
    final query = laconic
        .table('$_table as t')
        .withMapFilter('t.map', filter?.map ?? '');
    return _applyFilter(query, filter?.copyWith(map: ''));
  }
}
