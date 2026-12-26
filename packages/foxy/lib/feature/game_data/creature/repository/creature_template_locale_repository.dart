import 'package:foxy/feature/game_data/creature/entity/creature_template_locale_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_template_locale_repository.g.dart';

@FoxyRepository(retryOnDuplicate: false)
class CreatureTemplateLocaleRepository
    with RepositoryMixin, _CreatureTemplateLocaleRepositoryMixin {
  static const primaryKeyColumns = {'entry', 'locale'};

  Future<int> countCreatureTemplateLocales({required int entry}) {
    return laconic.table(_table).where('entry', entry).count();
  }

  Future<CreatureTemplateLocaleEntity> createCreatureTemplateLocale({
    required int entry,
    String locale = 'zhCN',
  }) async {
    return CreatureTemplateLocaleEntity(entry: entry, locale: locale);
  }

  Future<List<BriefCreatureTemplateLocaleEntity>>
  getBriefCreatureTemplateLocales({required int entry, int page = 1}) async {
    final results = await laconic
        .table(_table)
        .select(['entry', 'locale', 'Name', 'Title'])
        .where('entry', entry)
        .orderBy('locale')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((row) => BriefCreatureTemplateLocaleEntity.fromJson(row.toMap()))
        .toList();
  }
}
