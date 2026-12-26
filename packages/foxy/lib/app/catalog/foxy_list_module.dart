import 'package:foxy/app/router/router_menu.dart';

/// Declares the menu, primary entity and ordered filter labels shared by
/// a list page and the catalog and route generators.
final class FoxyListModule<T extends Record> {
  final RouterMenu menu;
  final Type entity;
  final T filters;

  const FoxyListModule({
    required this.menu,
    required this.entity,
    required this.filters,
  });
}
