import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// A registered module with this database's display and navigation preferences.
class FeatureEntity {
  final RouterMenu menu;
  final bool isPinned;
  final bool isFavorite;
  final int? sortOrder;

  FeatureEntity({
    required this.menu,
    this.isPinned = false,
    this.isFavorite = false,
    this.sortOrder,
  });

  factory FeatureEntity.fromPreferences(
    RouterMenu menu,
    Map<String, dynamic> row,
  ) {
    return FeatureEntity(
      menu: menu,
      isPinned: row['is_pinned'] == 1 || row['is_pinned'] == true,
      isFavorite: row['is_favorite'] == 1 || row['is_favorite'] == true,
      sortOrder: row['sort_order'] == 0 ? null : row['sort_order'] as int?,
    );
  }

  String get category => menu.category;

  FeatureEntity copyWith({bool? isPinned, bool? isFavorite}) {
    return FeatureEntity(
      menu: menu,
      isPinned: isPinned ?? this.isPinned,
      isFavorite: isFavorite ?? this.isFavorite,
      sortOrder: sortOrder,
    );
  }

  String displayDescription(FoxyTexts texts) => texts.resolve(menu.description);

  String displayName(FoxyTexts texts) => texts.resolve(menu.title);
}
