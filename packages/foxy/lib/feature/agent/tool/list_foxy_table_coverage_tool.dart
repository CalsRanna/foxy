import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/tool/find_foxy_feature_tool.dart';
import 'package:foxy_agent/foxy_agent.dart';

/// Reports which database tables in the active [TableCatalog] have Foxy GUI
/// edit entries (primary module pages, detail sub-tabs, and inline locale
/// editors) and which tables currently have no GUI entry.
final class ListFoxyTableCoverageTool extends AgentTool {
  static const _validStatuses = {'all', 'covered', 'uncovered'};

  final List<FeatureEntity> _modules;
  final TableCatalog _catalog;

  const ListFoxyTableCoverageTool({
    required this._modules,
    required this._catalog,
  });

  @override
  String get description =>
      'Report Foxy GUI table coverage against the connected database catalog. '
      'Returns exact covered/uncovered counts, each covered table\'s module '
      'and sub-tab entry paths, and uncovered table names. Use this instead '
      'of querying foxy.features or foxy.activity_log for coverage questions.';

  @override
  Map<String, Object?> get inputSchema => const {
    'type': 'object',
    'properties': {
      'database': {
        'type': 'string',
        'description':
            'Schema scope: "world" (default, AzerothCore world tables), '
            '"foxy" (foxy.* tables), "all", or a database name from '
            'list_tables.',
      },
      'status': {
        'type': 'string',
        'enum': ['all', 'covered', 'uncovered'],
        'description':
            'Which detail list to include: "all" (default), "covered", or '
            '"uncovered". Counts are always returned.',
      },
      'include_locale': {
        'type': 'boolean',
        'description':
            'Whether inline *_locale editor dialogs count as covered entries. '
            'Defaults to true.',
      },
    },
    'additionalProperties': false,
  };

  @override
  String get name => 'list_foxy_table_coverage';

  @override
  Future<Object?> call(Map<String, Object?> arguments) async {
    final rawDatabase = arguments['database'];
    if (rawDatabase != null && rawDatabase is! String) {
      return '"database" must be a string such as "world", "foxy", or "all".';
    }
    final database = rawDatabase is String && rawDatabase.trim().isNotEmpty
        ? rawDatabase.trim().toLowerCase()
        : 'world';

    final rawStatus = arguments['status'];
    if (rawStatus != null &&
        (rawStatus is! String || !_validStatuses.contains(rawStatus))) {
      return '"status" must be one of "all", "covered", or "uncovered".';
    }
    final status = rawStatus is String ? rawStatus : 'all';

    final rawIncludeLocale = arguments['include_locale'];
    if (rawIncludeLocale != null && rawIncludeLocale is! bool) {
      return '"include_locale" must be a boolean.';
    }
    final includeLocale = rawIncludeLocale is bool ? rawIncludeLocale : true;

    final entriesByTable = _buildTableEntries(
      _modules,
      includeLocale: includeLocale,
    );
    final scopedTables =
        _catalog.tables
            .where(
              (table) => table.isBaseTable && _matchesScope(table, database),
            )
            .toList()
          ..sort((a, b) => a.qualifiedName.compareTo(b.qualifiedName));

    final covered = <Map<String, Object?>>[
      for (final table in scopedTables)
        if (entriesByTable[table.qualifiedName.toLowerCase()]
            case final entries?)
          {
            'table': table.qualifiedName,
            'entries': entries.map((entry) => entry.toJson()).toList(),
          },
    ];
    final uncovered = <String>[
      for (final table in scopedTables)
        if (!entriesByTable.containsKey(table.qualifiedName.toLowerCase()))
          table.qualifiedName,
    ];

    return {
      'database': database,
      'includeLocale': includeLocale,
      'total': scopedTables.length,
      'coveredCount': covered.length,
      'uncoveredCount': uncovered.length,
      if (status != 'uncovered') 'covered': covered,
      if (status != 'covered') 'uncovered': uncovered,
    };
  }

  static Map<String, List<_TableCoverageEntry>> _buildTableEntries(
    List<FeatureEntity> modules, {
    required bool includeLocale,
  }) {
    final modulesByMenu = {
      for (final module in modules) module.routerMenu: module,
    };
    final fixedMenus = RouterMenu.sidebarMenus(const []);
    final pairs = <(String, _TableCoverageEntry)>[
      for (final menu in RouterMenu.values)
        if (!fixedMenus.contains(menu))
          if (modulesByMenu[menu.name] case final module?)
            if (FoxyFeatureCatalog.modules[menu.name] case final catalog?)
              ..._moduleTableEntries(
                menu,
                module,
                catalog,
                includeLocale: includeLocale,
              ),
    ];

    final grouped = <String, List<_TableCoverageEntry>>{};
    for (final (table, entry) in pairs) {
      (grouped[table.toLowerCase()] ??= []).add(entry);
    }
    return grouped;
  }

  static bool _matchesScope(TableInfo table, String database) =>
      switch (database) {
        'all' => true,
        'world' => table.database.isEmpty,
        _ => table.database.toLowerCase() == database,
      };

  static List<(String, _TableCoverageEntry)> _moduleTableEntries(
    RouterMenu menu,
    FeatureEntity module,
    FoxyFeatureModule catalog, {
    required bool includeLocale,
  }) {
    final path = [
      if (!module.isPinned) ...[RouterMenu.more.label, module.name],
      menu.label,
    ];
    return [
      (
        catalog.primaryTable,
        _TableCoverageEntry(menu: menu.name, kind: 'primary', path: path),
      ),
      if (includeLocale && catalog.localeTable != null)
        (
          catalog.localeTable!,
          _TableCoverageEntry(
            menu: menu.name,
            kind: 'locale',
            path: [...path, menu.detailLabel, '本地化'],
          ),
        ),
      for (final tab in catalog.tabs) ...[
        for (final table in FindFoxyFeatureTool.tabTables(menu, tab))
          (
            table,
            _TableCoverageEntry(
              menu: menu.name,
              kind: tab.kind == FoxyFeatureTabKind.table
                  ? 'tab_table'
                  : 'tab_form',
              tab: tab.label,
              path: [...path, menu.detailLabel, tab.label],
            ),
          ),
        if (includeLocale && tab.localeTable != null)
          (
            tab.localeTable!,
            _TableCoverageEntry(
              menu: menu.name,
              kind: 'locale',
              tab: tab.label,
              path: [...path, menu.detailLabel, tab.label, '本地化'],
            ),
          ),
      ],
    ];
  }
}

final class _TableCoverageEntry {
  final String menu;
  final String kind;
  final String? tab;
  final List<String> path;

  const _TableCoverageEntry({
    required this.menu,
    required this.kind,
    this.tab,
    required this.path,
  });

  Map<String, Object?> toJson() => {
    'menu': menu,
    'kind': kind,
    if (tab != null) 'tab': tab,
    'path': path,
  };
}
