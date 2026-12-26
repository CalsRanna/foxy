import 'package:foxy/feature/game_data/quest/entity/quest_template_locale_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_template_locale_repository.g.dart';

@FoxyRepository(retryOnDuplicate: false)
class QuestTemplateLocaleRepository
    with RepositoryMixin, _QuestTemplateLocaleRepositoryMixin {
  static const primaryKeyColumns = {'ID', 'locale'};

  Future<int> countQuestTemplateLocales({required int id}) async {
    return laconic.table(_table).where('ID', id).count();
  }

  Future<QuestTemplateLocaleEntity> createQuestTemplateLocale({
    required int id,
    String locale = 'zhCN',
  }) async {
    return QuestTemplateLocaleEntity(id: id, locale: locale);
  }

  Future<List<BriefQuestTemplateLocaleEntity>> getBriefQuestTemplateLocales({
    required int id,
    int page = 1,
  }) async {
    final offset = (page - 1) * kPageSize;
    final results = await laconic
        .table(_table)
        .select(['ID', 'locale', 'Title'])
        .where('ID', id)
        .orderBy('locale')
        .limit(kPageSize)
        .offset(offset)
        .get();
    return results
        .map((e) => BriefQuestTemplateLocaleEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<QuestTemplateLocaleEntity>>
  getQuestTemplateLocaleEntities() async {
    final results = await laconic.table(_table).get();
    return results
        .map((e) => QuestTemplateLocaleEntity.fromJson(e.toMap()))
        .toList();
  }
}
