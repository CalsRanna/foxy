import 'package:foxy_i18n/foxy_i18n.dart';

// Generated from FoxyListModule, detail pages, views and entity declarations.
// Consumed by FindFoxyFeatureTool to map RouterMenu entries to their physical
// primary tables, list filter placeholders, and detail sub-tabs.
part 'foxy_feature_catalog.g.dart';

/// Generated static metadata for one data module registered on [RouterMenu].
final class FoxyFeatureModule {
  final String primaryTable;
  final String? localeTable;
  final List<FoxyMessage> filters;
  final List<FoxyFeatureTab> tabs;

  const FoxyFeatureModule({
    required this.primaryTable,
    this.localeTable,
    this.filters = const [],
    this.tabs = const [],
  });
}

/// Generated static metadata for one secondary tab inside a module detail page.
final class FoxyFeatureTab {
  final FoxyMessage label;
  final String? table;
  final String? localeTable;
  final FoxyFeatureTabKind kind;

  const FoxyFeatureTab({
    required this.label,
    this.table,
    this.localeTable,
    required this.kind,
  });
}

/// Whether a detail sub-tab edits a linked record form or a linked table.
enum FoxyFeatureTabKind { form, table }
