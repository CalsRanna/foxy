import 'package:auto_route/auto_route.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/app/router/route_resolver.routes.g.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_menu.dart';

/// Result of resolving a physical table (and optional key values) to a Foxy
/// route and menu.
final class ResolvedRoute {
  /// Target AutoRoute route (either a detail page or a list page).
  final PageRouteInfo route;

  /// Sidebar/More menu owning [route].
  final RouterMenu menu;

  /// Normalized physical table name that was resolved.
  final String table;

  /// Human-readable Chinese label for [table].
  final String tableLabel;

  /// Whether [route] opens a record detail page rather than a module list page.
  final bool isDetailRoute;

  /// Whether [route] targets the owning parent entity's detail page (for
  /// sub-tables and `*_locale` tables without standalone detail routes).
  final bool isParentFallback;

  const ResolvedRoute({
    required this.route,
    required this.menu,
    required this.table,
    required this.tableLabel,
    this.isDetailRoute = true,
    this.isParentFallback = false,
  });
}

/// Maps physical World/DBC table names and primary-key values to Foxy detail
/// routes and menus for Where Used navigation, integrity fixes, and agent links.
///
/// Primary and sub-table registrations are auto-generated into
/// `RouteRegistry` from Foxy's entities, repositories, and pages.
final class RouteResolver {
  /// Non-tab mirror tables that share a primary key with an edited table.
  static const _mirrorFallbacks = <String, GeneratedSingleParentFallbackSpec>{
    'foxy.dbc_item': GeneratedSingleParentFallbackSpec(
      parentTable: 'item_template',
      parentColumn: 'ID',
    ),
  };

  /// Secondary parent fallbacks for dual-parent join tables when the generated
  /// primary parent column is absent from the provided key map.
  static const _secondaryParentFallbacks =
      <String, GeneratedSingleParentFallbackSpec>{
        'creature_questender': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'id',
        ),
        'creature_queststarter': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'id',
        ),
        'gameobject_questender': GeneratedSingleParentFallbackSpec(
          parentTable: 'gameobject_template',
          parentColumn: 'id',
        ),
        'gameobject_queststarter': GeneratedSingleParentFallbackSpec(
          parentTable: 'gameobject_template',
          parentColumn: 'id',
        ),
        'pool_pool': GeneratedSingleParentFallbackSpec(
          parentTable: 'pool_template',
          parentColumn: 'pool_id',
        ),
        'spell_ranks': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'spell_id',
        ),
      };

  static final _menusByLowerName = <String, RouterMenu>{
    for (final menu in RouterMenu.values) menu.name.toLowerCase(): menu,
  };

  static final _settingSectionsByLowerName = <String, SettingSection>{
    for (final section in SettingSection.values)
      section.name.toLowerCase(): section,
  };

  const RouteResolver();

  /// Extracts primary-key column values for a detail route from its AutoRoute
  /// [routeArgs] or formatted [recordKey] (e.g. `#19019`, `#21:31`).
  Map<String, Object?> extractRecordKeys(
    String routeName, {
    Object? routeArgs,
    String? recordKey,
  }) {
    if (routeArgs is SmartScriptDetailRouteArgs &&
        routeArgs.scriptKey != null) {
      final key = routeArgs.scriptKey!;
      return {
        'entryorguid': key.entryOrGuid,
        'source_type': key.sourceType,
        'id': key.id,
        'link': key.link,
      };
    }
    if (routeArgs is ConditionDetailRouteArgs &&
        routeArgs.conditionKey != null) {
      final key = routeArgs.conditionKey!;
      return {
        'SourceTypeOrReferenceId': key.sourceTypeOrReferenceId,
        'SourceGroup': key.sourceGroup,
        'SourceEntry': key.sourceEntry,
        'SourceId': key.sourceId,
        'ElseGroup': key.elseGroup,
        'ConditionTypeOrReference': key.conditionTypeOrReference,
        'ConditionTarget': key.conditionTarget,
        'ConditionValue1': key.conditionValue1,
        'ConditionValue2': key.conditionValue2,
        'ConditionValue3': key.conditionValue3,
      };
    }

    final target = targetForRouteName(routeName);
    if (target == null || target.keyColumns.isEmpty) return const {};

    final segments = _parseKeySegments(recordKey);
    if (segments.isEmpty) return const {};
    if (segments.length == target.keyColumns.length) {
      return {
        for (var i = 0; i < target.keyColumns.length; i++)
          target.keyColumns[i]: segments[i],
      };
    }
    if (routeName == SmartScriptDetailRoute.name && segments.length >= 2) {
      return {'entryorguid': segments[0], 'id': segments[1]};
    }
    if (routeName == ConditionDetailRoute.name && segments.length >= 2) {
      return {
        'SourceTypeOrReferenceId': segments[0],
        'SourceEntry': segments[1],
      };
    }
    return {target.keyColumns.first: segments.first};
  }

  /// Extracts the leading integer identifier from a formatted detail-page
  /// [recordKey] (e.g. `#19019` → `19019`, `#21:31` → `21`).
  int? parsePrimaryId(String? recordKey) {
    if (recordKey == null) return null;
    final trimmed = recordKey.trim();
    if (trimmed.isEmpty) return null;
    final withoutHash = trimmed.startsWith('#')
        ? trimmed.substring(1)
        : trimmed;
    final firstSegment = withoutHash.split(':').first.trim();
    return int.tryParse(firstSegment);
  }

  /// Resolves a single integer primary key [id] for [table] to a detail route.
  ///
  /// Works for single-key tables, `*_locale` tables whose base table is
  /// single-key, and sub-tables mapped to a single-key parent. Returns `null`
  /// for composite-key tables that require multiple key columns.
  ResolvedRoute? resolveById(String table, int id) {
    final normalized = ReferenceGraph.normalizeTableName(table);
    final singleSpec = RouteRegistry.singleKeySpecs[normalized];
    if (singleSpec != null) {
      return ResolvedRoute(
        route: singleSpec.buildRoute(id),
        menu: singleSpec.menu,
        table: normalized,
        tableLabel: tableDisplayName(normalized, fallbackMenu: singleSpec.menu),
      );
    }

    if (normalized.endsWith('_locale')) {
      final base = _stripLocaleSuffix(normalized);
      final resolved = resolveById(base, id);
      if (resolved == null) return null;
      return ResolvedRoute(
        route: resolved.route,
        menu: resolved.menu,
        table: normalized,
        tableLabel: tableDisplayName(normalized, fallbackMenu: resolved.menu),
        isParentFallback: true,
      );
    }

    final parentSpec = _singleParentSpecFor(normalized);
    if (parentSpec != null) {
      final parentId = _isSignedColumn(normalized, parentSpec.parentColumn)
          ? id.abs()
          : id;
      final parentResolved = resolveById(parentSpec.parentTable, parentId);
      if (parentResolved == null) return null;
      return ResolvedRoute(
        route: parentResolved.route,
        menu: parentResolved.menu,
        table: normalized,
        tableLabel: tableDisplayName(
          normalized,
          fallbackMenu: parentResolved.menu,
        ),
        isParentFallback: true,
      );
    }

    return null;
  }

  /// Resolves [table] and its row [keyValues] (case-insensitive column names)
  /// to a concrete detail route.
  ///
  /// Sub-tables and `*_locale` tables without standalone detail pages resolve
  /// to their owning parent entity's detail page with
  /// [ResolvedRoute.isParentFallback] set to `true`.
  ResolvedRoute? resolveDetail(String table, Map<String, Object?> keyValues) {
    final normalized = ReferenceGraph.normalizeTableName(table);
    final lowered = _lowercaseIntValues(keyValues);

    final singleSpec = RouteRegistry.singleKeySpecs[normalized];
    if (singleSpec != null) {
      final id = lowered[singleSpec.keyColumn.toLowerCase()];
      if (id == null) return null;
      return ResolvedRoute(
        route: singleSpec.buildRoute(id),
        menu: singleSpec.menu,
        table: normalized,
        tableLabel: tableDisplayName(normalized, fallbackMenu: singleSpec.menu),
      );
    }

    final compositeSpec = RouteRegistry.compositeKeySpecs[normalized];
    if (compositeSpec != null) {
      final route = compositeSpec.buildRoute(lowered);
      if (route == null) return null;
      return ResolvedRoute(
        route: route,
        menu: compositeSpec.menu,
        table: normalized,
        tableLabel: tableDisplayName(
          normalized,
          fallbackMenu: compositeSpec.menu,
        ),
      );
    }

    if (normalized.endsWith('_locale')) {
      final base = _stripLocaleSuffix(normalized);
      final baseValues = _normalizeLocaleValues(normalized, keyValues);
      final baseResolved = resolveDetail(base, baseValues);
      if (baseResolved == null) return null;
      return ResolvedRoute(
        route: baseResolved.route,
        menu: baseResolved.menu,
        table: normalized,
        tableLabel: tableDisplayName(
          normalized,
          fallbackMenu: baseResolved.menu,
        ),
        isParentFallback: true,
      );
    }

    final parentSpec = _singleParentSpecFor(normalized);
    if (parentSpec != null) {
      final primary = _resolveFromParentSpec(normalized, parentSpec, lowered);
      if (primary != null) return primary;
    }

    final secondarySpec = _secondaryParentFallbacks[normalized];
    if (secondarySpec != null) {
      final secondary = _resolveFromParentSpec(
        normalized,
        secondarySpec,
        lowered,
      );
      if (secondary != null) return secondary;
    }

    final compositeParent = RouteRegistry.compositeParentFallbacks[normalized];
    if (compositeParent != null) {
      final parentResolved = resolveDetail(
        compositeParent.parentTable,
        keyValues,
      );
      if (parentResolved == null) return null;
      return ResolvedRoute(
        route: parentResolved.route,
        menu: parentResolved.menu,
        table: normalized,
        tableLabel: tableDisplayName(
          normalized,
          fallbackMenu: parentResolved.menu,
        ),
        isParentFallback: true,
      );
    }

    return null;
  }

  /// Resolves an internal `foxy://` link into a concrete Foxy route.
  ///
  /// Supported forms:
  /// - Single-key detail: `foxy://item_template/19019`, `foxy://foxy.dbc_spell/116`
  /// - Composite-key detail: `foxy://smart_scripts?entryorguid=10184&source_type=0&id=0&link=0`
  ///   or colon-separated segments `foxy://gossip_menu/100:200`
  /// - Module/list page: `foxy://item_template`, `foxy://menu/itemTemplate`
  /// - Settings section: `foxy://setting`, `foxy://setting/data`
  ///
  /// Returns `null` for non-`foxy://` URLs or unrecognized targets.
  ResolvedRoute? resolveLink(String rawUrl) {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || uri.scheme.toLowerCase() != 'foxy') return null;

    var host = Uri.decodeComponent(uri.host).trim();
    var segments = [
      for (final segment in uri.pathSegments)
        if (segment.trim().isNotEmpty) Uri.decodeComponent(segment).trim(),
    ];
    if (segments.isEmpty && uri.fragment.trim().isNotEmpty) {
      segments = [Uri.decodeComponent(uri.fragment).trim()];
    }
    if (host.isEmpty && segments.isNotEmpty) {
      host = segments.first;
      segments = segments.sublist(1);
    }
    if (host.isEmpty) return null;

    final lowerHost = host.toLowerCase();
    if (lowerHost == 'setting' || lowerHost == 'settings') {
      if (segments.isEmpty) {
        return ResolvedRoute(
          route: SettingRoute(),
          menu: RouterMenu.setting,
          table: 'setting',
          tableLabel: RouterMenu.setting.label,
          isDetailRoute: false,
        );
      }
      final section = _settingSectionsByLowerName[segments.first.toLowerCase()];
      if (section == null) return null;
      return ResolvedRoute(
        route: SettingRoute(initialSection: section),
        menu: RouterMenu.setting,
        table: 'setting',
        tableLabel: section.label,
        isDetailRoute: false,
      );
    }

    if (lowerHost == 'menu') {
      return segments.length == 1 ? resolveList(segments.first) : null;
    }

    if ((lowerHost == 'entity' ||
            lowerHost == 'table' ||
            lowerHost == 'detail') &&
        segments.isNotEmpty) {
      host = segments.first;
      segments = segments.sublist(1);
    }

    if (uri.queryParameters.isNotEmpty) {
      final resolved = resolveDetail(host, uri.queryParameters);
      if (resolved != null) return resolved;
    }

    if (segments.length == 1) {
      final rawKey = segments.first;
      final singleId = _parseRawInt(rawKey);
      if (singleId != null) {
        return resolveById(host, singleId);
      }
      final keyColumns = routeKeyColumns(host);
      final parsedSegments = _parseKeySegments(rawKey);
      if (keyColumns.isNotEmpty && parsedSegments.length == keyColumns.length) {
        return resolveDetail(host, {
          for (var i = 0; i < keyColumns.length; i++)
            keyColumns[i]: parsedSegments[i],
        });
      }
      return null;
    }

    if (segments.isEmpty) {
      return resolveList(host);
    }

    return null;
  }

  /// Resolves a physical table name or [RouterMenu.name] to its module list
  /// route (`isDetailRoute: false`).
  ResolvedRoute? resolveList(String tableOrMenuName) {
    final menu = resolveMenu(tableOrMenuName);
    if (menu == null) return null;
    final normalized = ReferenceGraph.normalizeTableName(tableOrMenuName);
    return ResolvedRoute(
      route: menu.route,
      menu: menu,
      table: normalized,
      tableLabel: tableDisplayName(normalized, fallbackMenu: menu),
      isDetailRoute: false,
    );
  }

  /// Resolves a [RouterMenu] by either its enum [RouterMenu.name] or a physical
  /// table name (including sub-tables and `*_locale` tables).
  RouterMenu? resolveMenu(String tableOrMenuName) {
    final trimmed = tableOrMenuName.trim();
    if (trimmed.isEmpty) return null;

    final byMenuName = _menusByLowerName[trimmed.toLowerCase()];
    if (byMenuName != null) return byMenuName;

    final normalized = ReferenceGraph.normalizeTableName(trimmed);
    final singleSpec = RouteRegistry.singleKeySpecs[normalized];
    if (singleSpec != null) return singleSpec.menu;

    final compositeSpec = RouteRegistry.compositeKeySpecs[normalized];
    if (compositeSpec != null) return compositeSpec.menu;

    if (normalized.endsWith('_locale')) {
      return resolveMenu(_stripLocaleSuffix(normalized));
    }

    final parentSpec = _singleParentSpecFor(normalized);
    if (parentSpec != null) return resolveMenu(parentSpec.parentTable);

    final compositeParent = RouteRegistry.compositeParentFallbacks[normalized];
    if (compositeParent != null) return compositeParent.menu;

    return RouteRegistry.listOnlyParentMenus[normalized];
  }

  /// Returns the physical columns required by [resolveDetail] for [table].
  ///
  /// Returns an empty list when [table] cannot resolve to a detail route.
  List<String> routeKeyColumns(String table) {
    final normalized = ReferenceGraph.normalizeTableName(table);

    final singleSpec = RouteRegistry.singleKeySpecs[normalized];
    if (singleSpec != null) return [singleSpec.keyColumn];

    final compositeSpec = RouteRegistry.compositeKeySpecs[normalized];
    if (compositeSpec != null) return compositeSpec.keyColumns;

    if (normalized.endsWith('_locale')) {
      if (normalized == 'item_template_locale') return const ['ID'];
      return routeKeyColumns(_stripLocaleSuffix(normalized));
    }

    final parentSpec = _singleParentSpecFor(normalized);
    if (parentSpec != null) {
      final secondary = _secondaryParentFallbacks[normalized];
      return [
        parentSpec.parentColumn,
        if (secondary != null) secondary.parentColumn,
      ];
    }

    final compositeParent = RouteRegistry.compositeParentFallbacks[normalized];
    if (compositeParent != null) return compositeParent.keyColumns;

    return const [];
  }

  /// Whether [table] can be resolved to a detail route (either standalone or
  /// via its owning parent entity).
  bool supportsDetailRoute(String table) => routeKeyColumns(table).isNotEmpty;

  /// Returns the Chinese display label for [table], falling back to
  /// [fallbackMenu]'s title or the normalized table name.
  String tableDisplayName(String table, {RouterMenu? fallbackMenu}) {
    final normalized = ReferenceGraph.normalizeTableName(table);
    return TableDisplayNames.of(normalized) ??
        fallbackMenu?.title ??
        resolveMenu(normalized)?.title ??
        normalized;
  }

  /// Resolves a detail route's AutoRoute [routeName] to its owning physical
  /// table and primary key columns from generated [RouteRegistry].
  GeneratedRouteTarget? targetForRouteName(String routeName) =>
      RouteRegistry.routeTargetsByRouteName[routeName];

  ResolvedRoute? _resolveFromParentSpec(
    String table,
    GeneratedSingleParentFallbackSpec spec,
    Map<String, int> lowered,
  ) {
    final rawId = lowered[spec.parentColumn.toLowerCase()];
    if (rawId == null) return null;
    final id = _isSignedColumn(table, spec.parentColumn) ? rawId.abs() : rawId;
    final resolved = resolveById(spec.parentTable, id);
    if (resolved == null) return null;
    return ResolvedRoute(
      route: resolved.route,
      menu: resolved.menu,
      table: table,
      tableLabel: tableDisplayName(table, fallbackMenu: resolved.menu),
      isParentFallback: true,
    );
  }

  static int? _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number when number == number.toInt() => number.toInt(),
    final String text => int.tryParse(text.trim()),
    _ => null,
  };

  static bool _isSignedColumn(String normalizedTable, String column) =>
      ReferenceGraph.defaultMatchModeOverrides[(
        normalizedTable,
        column.toLowerCase(),
      )] ==
      ReferenceMatchMode.signed;

  static Map<String, int> _lowercaseIntValues(Map<String, Object?> input) {
    final result = <String, int>{};
    for (final entry in input.entries) {
      final parsed = _asInt(entry.value);
      if (parsed != null) {
        result[entry.key.toLowerCase()] = parsed;
      }
    }
    return result;
  }

  static Map<String, Object?> _normalizeLocaleValues(
    String localeTable,
    Map<String, Object?> input,
  ) {
    // `item_template_locale` keys on `ID` instead of `item_template.entry`.
    if (localeTable != 'item_template_locale') return input;
    final hasEntry = input.keys.any((key) => key.toLowerCase() == 'entry');
    if (hasEntry) return input;
    for (final entry in input.entries) {
      if (entry.key.toLowerCase() == 'id') {
        return {...input, 'entry': entry.value};
      }
    }
    return input;
  }

  static List<int> _parseKeySegments(String? recordKey) {
    if (recordKey == null) return const [];
    final trimmed = recordKey.trim();
    if (trimmed.isEmpty) return const [];
    final withoutHash = trimmed.startsWith('#')
        ? trimmed.substring(1)
        : trimmed;
    final parts = withoutHash.split(':');
    final parsed = <int>[];
    for (final part in parts) {
      final value = int.tryParse(part.trim());
      if (value == null) return const [];
      parsed.add(value);
    }
    return parsed;
  }

  static int? _parseRawInt(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    final withoutHash = trimmed.startsWith('#')
        ? trimmed.substring(1)
        : trimmed;
    return int.tryParse(withoutHash.trim());
  }

  static GeneratedSingleParentFallbackSpec? _singleParentSpecFor(
    String normalizedTable,
  ) =>
      RouteRegistry.singleParentFallbacks[normalizedTable] ??
      _mirrorFallbacks[normalizedTable];

  static String _stripLocaleSuffix(String table) =>
      table.substring(0, table.length - '_locale'.length);
}
