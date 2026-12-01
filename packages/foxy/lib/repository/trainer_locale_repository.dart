import 'package:foxy/entity/trainer_locale_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'trainer_locale_repository.g.dart';

@FoxyRepository()
class TrainerLocaleRepository
    with RepositoryMixin, _TrainerLocaleRepositoryMixin {
  static const primaryKeyColumns = {'Id', 'locale'};

  Future<int> countTrainerLocales({required int id}) {
    return laconic.table(_table).where('Id', id).count();
  }

  Future<TrainerLocaleEntity> createTrainerLocale({
    required int id,
    String locale = 'zhCN',
  }) async {
    return TrainerLocaleEntity(id: id, locale: locale);
  }

  Future<List<BriefTrainerLocaleEntity>> getBriefTrainerLocales({
    required int id,
    int page = 1,
  }) async {
    final results = await laconic
        .table(_table)
        .select(['Id', 'locale', 'Greeting_lang', 'VerifiedBuild'])
        .where('Id', id)
        .orderBy('locale')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((result) => BriefTrainerLocaleEntity.fromJson(result.toMap()))
        .toList();
  }
}
