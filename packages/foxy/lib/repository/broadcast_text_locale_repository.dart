import 'package:foxy/entity/broadcast_text_locale_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'broadcast_text_locale_repository.g.dart';

@FoxyRepository()
class BroadcastTextLocaleRepository
    with RepositoryMixin, _BroadcastTextLocaleRepositoryMixin {
  static const primaryKeyColumns = {'ID', 'locale'};

  Future<int> countBroadcastTextLocales({required int id}) {
    return laconic.table(_table).where('ID', id).count();
  }

  Future<BroadcastTextLocaleEntity> createBroadcastTextLocale({
    required int id,
    String locale = 'zhCN',
  }) async {
    return BroadcastTextLocaleEntity(id: id, locale: locale);
  }

  Future<List<BriefBroadcastTextLocaleEntity>> getBriefBroadcastTextLocales({
    required int id,
    int page = 1,
  }) async {
    final results = await laconic
        .table(_table)
        .select(['ID', 'locale', 'MaleText', 'FemaleText', 'VerifiedBuild'])
        .where('ID', id)
        .orderBy('locale')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map(
          (result) => BriefBroadcastTextLocaleEntity.fromJson(result.toMap()),
        )
        .toList();
  }
}
