import 'package:foxy/entity/gossip_menu_option_entity.dart';
import 'package:foxy/entity/gossip_menu_option_locale_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'gossip_menu_option_locale_repository.g.dart';

@FoxyRepository()
class GossipMenuOptionLocaleRepository
    with RepositoryMixin, _GossipMenuOptionLocaleRepositoryMixin {
  static const primaryKeyColumns = {'MenuID', 'OptionID', 'Locale'};

  Future<void> copyGossipMenuOptionLocales(
    GossipMenuOptionKey sourceKey,
    GossipMenuOptionKey targetKey,
  ) async {
    final locales = await getGossipMenuOptionLocalesForOption(sourceKey);
    for (final locale in locales) {
      await storeGossipMenuOptionLocale(
        locale.copyWith(menuId: targetKey.menuId, optionId: targetKey.optionId),
      );
    }
  }

  Future<int> countGossipMenuOptionLocales({required int menuId}) {
    return laconic.table(_table).where('MenuID', menuId).count();
  }

  Future<GossipMenuOptionLocaleEntity> createGossipMenuOptionLocale({
    required int menuId,
    required int optionId,
    String locale = 'zhCN',
  }) async {
    return GossipMenuOptionLocaleEntity(
      menuId: menuId,
      optionId: optionId,
      locale: locale,
    );
  }

  Future<List<BriefGossipMenuOptionLocaleEntity>>
  getBriefGossipMenuOptionLocales({required int menuId, int page = 1}) async {
    final results = await laconic
        .table(_table)
        .select(['MenuID', 'OptionID', 'Locale', 'OptionText'])
        .where('MenuID', menuId)
        .orderBy('MenuID')
        .orderBy('OptionID')
        .orderBy('Locale')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map(
          (result) =>
              BriefGossipMenuOptionLocaleEntity.fromJson(result.toMap()),
        )
        .toList();
  }

  Future<List<GossipMenuOptionLocaleEntity>>
  getGossipMenuOptionLocaleEntities() async {
    final results = await laconic.table(_table).get();
    return results
        .map((result) => GossipMenuOptionLocaleEntity.fromJson(result.toMap()))
        .toList();
  }

  Future<List<GossipMenuOptionLocaleEntity>> getGossipMenuOptionLocales(
    int menuId,
  ) async {
    final results = await laconic.table(_table).where('MenuID', menuId).get();
    return results
        .map((result) => GossipMenuOptionLocaleEntity.fromJson(result.toMap()))
        .toList();
  }

  Future<List<GossipMenuOptionLocaleEntity>>
  getGossipMenuOptionLocalesForOption(GossipMenuOptionKey key) async {
    final results = await laconic
        .table(_table)
        .where('MenuID', key.menuId)
        .where('OptionID', key.optionId)
        .get();
    return results
        .map((result) => GossipMenuOptionLocaleEntity.fromJson(result.toMap()))
        .toList();
  }
}
