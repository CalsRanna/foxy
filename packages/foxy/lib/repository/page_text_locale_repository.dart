import 'package:foxy/entity/page_text_locale_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'page_text_locale_repository.g.dart';

@FoxyRepository()
class PageTextLocaleRepository
    with RepositoryMixin, _PageTextLocaleRepositoryMixin {
  static const primaryKeyColumns = {'ID', 'locale'};

  Future<int> countPageTextLocales({required int id}) {
    return laconic.table(_table).where('ID', id).count();
  }

  Future<PageTextLocaleEntity> createPageTextLocale({
    required int id,
    String locale = 'zhCN',
  }) async {
    return PageTextLocaleEntity(id: id, locale: locale);
  }

  Future<List<BriefPageTextLocaleEntity>> getBriefPageTextLocales({
    required int id,
    int page = 1,
  }) async {
    final results = await laconic
        .table(_table)
        .select(['ID', 'locale', 'Text', 'VerifiedBuild'])
        .where('ID', id)
        .orderBy('locale')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((result) => BriefPageTextLocaleEntity.fromJson(result.toMap()))
        .toList();
  }
}
