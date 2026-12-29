import 'package:auto_route/auto_route.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Navigation node, representing one level in the breadcrumb
class RouterNode {
  /// Associated menu (used by top-level menus)
  final RouterMenu? menu;

  /// A nested detail can belong to a different menu from the highlighted
  /// sidebar item. Keep the owner so its title follows the active edition.
  final RouterMenu? detailMenu;
  final String? _label;

  /// Corresponding auto_route route
  final PageRouteInfo route;

  /// Parent menu (used for sidebar highlighting)
  final RouterMenu? parentMenu;

  const RouterNode({
    this.menu,
    this.detailMenu,
    String? label,
    required this.route,
    this.parentMenu,
  }) : assert(label != null || menu != null || detailMenu != null),
       _label = label;

  String get label => labelFor(FoxyTexts.chinese);

  RouterNode copyWith({
    RouterMenu? menu,
    String? label,
    PageRouteInfo? route,
    RouterMenu? parentMenu,
  }) {
    return RouterNode(
      menu: menu ?? this.menu,
      detailMenu: detailMenu,
      label: label ?? _label,
      route: route ?? this.route,
      parentMenu: parentMenu ?? this.parentMenu,
    );
  }

  String labelFor(FoxyTexts texts) =>
      _label ?? detailMenu?.detailTitle(texts) ?? menu!.listTitle(texts);
}
