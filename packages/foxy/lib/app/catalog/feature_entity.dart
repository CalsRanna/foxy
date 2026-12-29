import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// A registered module with this database's display and navigation preferences.
class FeatureEntity {
  final RouterMenu menu;
  final String? _overrideName;
  final String? _overrideDescription;
  final bool isPinned;
  final bool isFavorite;
  final int? sortOrder;

  FeatureEntity({
    required this.menu,
    String? name,
    String? description,
    this.isPinned = false,
    this.isFavorite = false,
    this.sortOrder,
  }) : _overrideName = name,
       _overrideDescription = description;

  factory FeatureEntity.fromPreferences(
    RouterMenu menu,
    Map<String, dynamic> row,
  ) {
    final name = row['name'] as String;
    final description = row['description'] as String;
    return FeatureEntity(
      menu: menu,
      name: name.isEmpty || name == menu.legacyTitle ? null : name,
      description: description.isEmpty || description == menu.legacyDescription
          ? null
          : description,
      isPinned: row['is_pinned'] == 1 || row['is_pinned'] == true,
      isFavorite: row['is_favorite'] == 1 || row['is_favorite'] == true,
      sortOrder: row['sort_order'] == 0 ? null : row['sort_order'] as int?,
    );
  }
  String get category => menu.category;

  String get description =>
      _overrideDescription ?? FoxyTexts.chinese.resolve(menu.description);

  String get name => _overrideName ?? FoxyTexts.chinese.resolve(menu.title);

  FeatureEntity copyWith({bool? isPinned, bool? isFavorite}) {
    return FeatureEntity(
      menu: menu,
      name: _overrideName,
      description: _overrideDescription,
      isPinned: isPinned ?? this.isPinned,
      isFavorite: isFavorite ?? this.isFavorite,
      sortOrder: sortOrder,
    );
  }

  String displayDescription(FoxyTexts texts) =>
      _overrideDescription ?? texts.resolve(menu.description);

  String displayName(FoxyTexts texts) =>
      _overrideName ?? texts.resolve(menu.title);
}
