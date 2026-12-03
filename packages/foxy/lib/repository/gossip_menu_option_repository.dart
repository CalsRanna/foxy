import 'package:foxy/entity/gossip_menu_option_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'gossip_menu_option_repository.g.dart';

@FoxyRepository(linkKey: ['menuId'])
class GossipMenuOptionRepository
    with RepositoryMixin, _GossipMenuOptionRepositoryMixin {
  static const _localeTable = 'gossip_menu_option_locale';
  static const primaryKeyColumns = {'MenuID', 'OptionID'};

  @override
  Future<GossipMenuOptionKey> copyGossipMenuOption(
    GossipMenuOptionKey key,
  ) async {
    final original = await getGossipMenuOption(key);
    if (original == null) {
      throw RecordNotFoundException('record not found');
    }
    final blank = await createGossipMenuOption(original.menuId);
    final candidate = original.copyWith(optionId: blank.optionId);
    await storeGossipMenuOption(candidate);
    return GossipMenuOptionKey.fromEntity(candidate);
  }

  Future<int> countAllGossipMenuOptions({
    String menuId = '',
    String optionText = '',
    String actionMenuId = '',
  }) async {
    var builder = laconic.table('$_table as gmo');
    if (optionText.isNotEmpty && localeEnabled) {
      builder = builder.leftJoin(
        '$_localeTable as gmol',
        (join) => join
            .on('gmo.MenuID', 'gmol.MenuID')
            .on('gmo.OptionID', 'gmol.OptionID')
            .where('gmol.Locale', 'zhCN'),
      );
    }
    builder = _applyGlobalFilter(
      builder,
      menuId: menuId,
      optionText: optionText,
      actionMenuId: actionMenuId,
    );
    return builder.count();
  }

  @override
  Future<int> countGossipMenuOptions(int menuId) {
    return laconic.table(_table).where('MenuID', menuId).count();
  }

  @override
  Future<GossipMenuOptionEntity> createGossipMenuOption(int menuId) async {
    final nextOptionId = await _getNextOptionId(menuId);
    return GossipMenuOptionEntity(menuId: menuId, optionId: nextOptionId);
  }

  Future<List<BriefGossipMenuOptionEntity>> getAllBriefGossipMenuOptions({
    String menuId = '',
    String optionText = '',
    String actionMenuId = '',
    int page = 1,
  }) async {
    final fields = <String>[
      'gmo.MenuID',
      'gmo.OptionID',
      'gmo.OptionIcon',
      'gmo.OptionText',
      'gmo.OptionType',
      'gmo.OptionNpcFlag',
      'gmo.ActionMenuID',
      if (localeEnabled) 'gmol.OptionText as localeOptionText',
    ];
    var builder = laconic.table('$_table as gmo').select(fields);
    if (localeEnabled) {
      builder = builder.leftJoin(
        '$_localeTable as gmol',
        (join) => join
            .on('gmo.MenuID', 'gmol.MenuID')
            .on('gmo.OptionID', 'gmol.OptionID')
            .where('gmol.Locale', 'zhCN'),
      );
    }
    builder = _applyGlobalFilter(
      builder,
      menuId: menuId,
      optionText: optionText,
      actionMenuId: actionMenuId,
    );
    final results = await builder
        .orderBy('gmo.MenuID')
        .orderBy('gmo.OptionID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((result) => BriefGossipMenuOptionEntity.fromJson(result.toMap()))
        .toList();
  }

  @override
  Future<List<BriefGossipMenuOptionEntity>> getBriefGossipMenuOptions(
    int menuId, {
    int page = 1,
  }) async {
    final fields = <String>[
      'gmo.MenuID',
      'gmo.OptionID',
      'gmo.OptionIcon',
      'gmo.OptionText',
      'gmo.OptionType',
      'gmo.OptionNpcFlag',
      'gmo.ActionMenuID',
      if (localeEnabled) 'gmol.OptionText as localeOptionText',
    ];
    var builder = laconic.table('$_table as gmo').select(fields);
    if (localeEnabled) {
      builder = builder.leftJoin(
        '$_localeTable as gmol',
        (join) => join
            .on('gmo.MenuID', 'gmol.MenuID')
            .on('gmo.OptionID', 'gmol.OptionID')
            .where('gmol.Locale', 'zhCN'),
      );
    }
    final results = await builder
        .where('gmo.MenuID', menuId)
        .orderBy('gmo.MenuID')
        .orderBy('gmo.OptionID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((result) => BriefGossipMenuOptionEntity.fromJson(result.toMap()))
        .toList();
  }

  Future<List<GossipMenuOptionEntity>> getGossipMenuOptions() async {
    final results = await laconic.table(_table).get();
    return results
        .map((row) => GossipMenuOptionEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyGlobalFilter(
    QueryBuilder builder, {
    required String menuId,
    required String optionText,
    required String actionMenuId,
  }) {
    if (menuId.isNotEmpty) {
      builder = builder.where('gmo.MenuID', int.tryParse(menuId) ?? 0);
    }
    if (actionMenuId.isNotEmpty) {
      builder = builder.where(
        'gmo.ActionMenuID',
        int.tryParse(actionMenuId) ?? 0,
      );
    }
    if (optionText.isNotEmpty) {
      final escaped = ParseUtil.escapeLike(optionText);
      if (localeEnabled) {
        builder = builder.whereAny(
          ['gmo.OptionText', 'gmol.OptionText'],
          '%$escaped%',
          comparator: 'like',
        );
      } else {
        builder = builder.where(
          'gmo.OptionText',
          '%$escaped%',
          comparator: 'like',
        );
      }
    }
    return builder;
  }

  Future<int> _getNextOptionId(int menuId) async {
    final rows = await laconic
        .table(_table)
        .select(['OptionID'])
        .where('MenuID', menuId)
        .get();
    final used = rows
        .map((row) => (row.toMap()['OptionID'] as num).toInt())
        .toSet();
    for (var optionId = 0; optionId < 32; optionId++) {
      if (!used.contains(optionId)) return optionId;
    }
    throw ValidationException('a gossip menu supports at most 32 options');
  }
}
