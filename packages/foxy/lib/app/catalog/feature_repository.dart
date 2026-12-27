import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_core/foxy_core.dart';

class FeatureRepository with RepositoryMixin {
  static const _table = 'foxy.features';

  Future<List<FeatureEntity>> getFeatures() async {
    final rows = await laconic.table(_table).select([
      'router_menu',
      'name',
      'description',
      'is_pinned',
      'is_favorite',
      'sort_order',
    ]).get();
    final preferences = {
      for (final row in rows) row['router_menu']: row.toMap(),
    };
    final features = [
      for (final menu in RouterMenu.modules)
        if (preferences[menu.name] case final row?)
          FeatureEntity.fromPreferences(menu, row)
        else
          FeatureEntity(menu: menu),
    ];
    // Unordered modules stay in registration order, including after first pin.
    return features..sort((a, b) {
      if (a.sortOrder == b.sortOrder) {
        return a.menu.index.compareTo(b.menu.index);
      }
      if (a.sortOrder == null) return 1;
      if (b.sortOrder == null) return -1;
      return a.sortOrder!.compareTo(b.sortOrder!);
    });
  }

  Future<void> updateFavorite(RouterMenu menu, bool favorite) =>
      _savePreference(menu, 'is_favorite', favorite);

  Future<void> updatePinned(RouterMenu menu, bool pinned) =>
      _savePreference(menu, 'is_pinned', pinned);

  Future<void> _savePreference(
    RouterMenu menu,
    String field,
    bool value,
  ) async {
    // Required legacy text columns stay empty for new preferences.
    final flag = value ? 1 : 0;
    await laconic
        .table(_table)
        .upsert(
          [
            {
              'router_menu': menu.name,
              'name': '',
              'description': '',
              'icon': '',
              field: flag,
            },
          ],
          uniqueBy: const ['router_menu'],
          update: [field],
        );
  }
}
