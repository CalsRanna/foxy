import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'gossip_menu_option_repository.g.dart';

@FoxyRepository(linkKey: ['menuId'], autoIncrementKey: 'optionId')
class GossipMenuOptionRepository
    with RepositoryMixin, _GossipMenuOptionRepositoryMixin {
  static const maxOptionId = 31;
  static const _localeTable = 'gossip_menu_option_locale';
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
    return storeGossipMenuOption(candidate);
  }

  Future<int> countAllGossipMenuOptions({
    int? menuId,
    String optionText = '',
    int? actionMenuId,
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
  Future<GossipMenuOptionEntity> createGossipMenuOption(int menuId) async {
    final nextOptionId = await _getNextOptionId(menuId);
    return GossipMenuOptionEntity(menuId: menuId, optionId: nextOptionId);
  }

  Future<List<BriefGossipMenuOptionEntity>> getAllBriefGossipMenuOptions({
    int? menuId,
    String optionText = '',
    int? actionMenuId,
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
    required int? menuId,
    required String optionText,
    required int? actionMenuId,
  }) {
    if (menuId != null) {
      builder = builder.where('gmo.MenuID', menuId);
    }
    if (actionMenuId != null) {
      builder = builder.where('gmo.ActionMenuID', actionMenuId);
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

  @override
  Future<void> _beforeStore(GossipMenuOptionEntity gossipMenuOption) async {
    _validateOptionId(gossipMenuOption.optionId);
  }

  @override
  Future<void> _beforeUpdate(
    GossipMenuOptionKey originalKey,
    GossipMenuOptionEntity gossipMenuOption,
  ) async {
    _validateOptionId(gossipMenuOption.optionId);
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
    for (var optionId = 0; optionId <= maxOptionId; optionId++) {
      if (!used.contains(optionId)) return optionId;
    }
    throw ValidationException('a gossip menu supports at most 32 options');
  }

  static void _validateOptionId(int optionId) {
    if (optionId < 0 || optionId > maxOptionId) {
      throw const ValidationException(
        'gossip_menu_option.optionId must be between 0 and 31',
      );
    }
  }
}
