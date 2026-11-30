import 'package:foxy/entity/pool_template_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'pool_template_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('entry')
@FoxyFilter.text('description')
class PoolTemplateRepository
    with RepositoryMixin, _PoolTemplateRepositoryMixin {
  @override
  Future<int> copyPoolTemplate(int key) async {
    final source = await getPoolTemplate(key);
    if (source == null) {
      throw const RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(
      entry: await nextMaxPlusOne(_table, 'entry'),
    );
    await storePoolTemplate(copied);
    return copied.entry;
  }

  @override
  Future<PoolTemplateEntity> createPoolTemplate() async {
    return PoolTemplateEntity(
      entry: await nextMaxPlusOne(_table, 'entry'),
      maxLimit: 1,
    );
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, PoolTemplateFilter? filter) {
    if (filter == null) return builder;
    if (filter.entry.isNotEmpty) {
      builder = builder.where('entry', int.tryParse(filter.entry) ?? 0);
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        'description',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
