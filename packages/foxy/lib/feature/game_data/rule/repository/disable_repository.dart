import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'disable_repository.g.dart';

@FoxyRepository(
  listQuery: true,
  autoIncrementKey: 'entry',
  autoIncrementScope: ['sourceType'],
)
@FoxyFilter.integer('sourceType', defaultValue: -1)
@FoxyFilter.integer('entry')
@FoxyFilter.text('comment')
class DisableRepository with RepositoryMixin, _DisableRepositoryMixin {
  static const primaryKeyColumns = {'sourceType', 'entry'};

  @override
  Future<DisableKey> copyDisable(DisableKey key) async {
    final source = await getDisable(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final nextEntry = await nextMaxPlusOne(
      _table,
      'entry',
      where: {'sourceType': source.sourceType},
    );
    final candidate = source.copyWith(entry: nextEntry);
    await storeDisable(candidate);
    return DisableKey.fromEntity(candidate);
  }

  @override
  Future<DisableEntity> createDisable() async {
    return const DisableEntity();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, DisableFilter? filter) {
    if (filter == null) return builder;
    if (filter.sourceType != -1) {
      builder = builder.where('sourceType', filter.sourceType);
    }
    if (filter.entry != 0) {
      builder = builder.where('entry', filter.entry);
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.whereAny(
        ['comment', 'params_0', 'params_1'],
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
