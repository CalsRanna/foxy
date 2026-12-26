import 'package:foxy/feature/game_data/reference/entity/lock_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'lock_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
class LockRepository with RepositoryMixin, _LockRepositoryMixin {
  Future<int> countLocks({LockFilter? filter}) async {
    var builder = laconic.table(_table);
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<List<BriefLockEntity>> getBriefLocks({
    int page = 1,
    LockFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table);
    builder = builder.select(['ID', 'Type0', 'Index0', 'Skill0']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('ID');
    builder = builder.limit(kPageSize).offset(offset);
    var results = await builder.get();
    return results.map((e) => BriefLockEntity.fromJson(e.toMap())).toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, LockFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
