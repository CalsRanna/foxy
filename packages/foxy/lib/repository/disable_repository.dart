import 'package:foxy/entity/disable_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'disable_repository.g.dart';

@FoxyRepository(autoIncrementKey: 'entry', autoIncrementScope: ['sourceType'])
@FoxyFilter.text('sourceType')
@FoxyFilter.text('entry')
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
    if (filter.sourceType.isNotEmpty) {
      builder = builder.where(
        'sourceType',
        int.tryParse(filter.sourceType) ?? 0,
      );
    }
    if (filter.entry.isNotEmpty) {
      builder = builder.where('entry', int.tryParse(filter.entry) ?? 0);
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
