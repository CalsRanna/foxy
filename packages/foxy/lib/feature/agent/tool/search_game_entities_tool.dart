import 'package:foxy_agent/foxy_agent.dart';

typedef ParameterizedSqlQuery = Future<List<Map<String, Object?>>> Function(
  String sql, [
  List<Object?> params,
]);

/// Typed search hit returned by [SearchGameEntitiesTool.searchEntities].
final class GameEntityMatch {
  final String type;
  final String table;
  final int id;
  final String name;
  final String? localizedName;
  final String? subtext;

  const GameEntityMatch({
    required this.type,
    required this.table,
    required this.id,
    required this.name,
    this.localizedName,
    this.subtext,
  });

  /// Localized name when present, falling back to the base English name.
  String get displayName {
    final localized = localizedName;
    if (localized != null && localized.isNotEmpty) return localized;
    if (name.isNotEmpty) return name;
    return '#$id';
  }
}

/// Typed page of entity hits returned by
/// [SearchGameEntitiesTool.searchEntitiesPage].
final class GameEntitySearchPage {
  final List<GameEntityMatch> matches;

  /// Entity types that returned more rows than the requested page limit.
  final Set<String> hasMoreTypes;

  const GameEntitySearchPage({
    required this.matches,
    this.hasMoreTypes = const {},
  });

  bool get hasMore => hasMoreTypes.isNotEmpty;
}

/// Cross-table fuzzy/ID search over named AzerothCore and Foxy DBC entities.
final class SearchGameEntitiesTool extends AgentTool {
  static const defaultLocale = 'zhCN';
  static const defaultLimitPerType = 10;
  static const maxLimitPerType = 30;

  static const coreTypes = ['creature', 'item', 'quest', 'gameobject', 'spell'];

  static const _specs = <_EntitySpec>[
    _EntitySpec(
      type: 'creature',
      table: 'creature_template',
      idColumn: 'entry',
      nameColumn: 'name',
      localeTable: 'creature_template_locale',
      localeIdColumn: 'entry',
      localeNameColumn: 'Name',
    ),
    _EntitySpec(
      type: 'item',
      table: 'item_template',
      idColumn: 'entry',
      nameColumn: 'name',
      localeTable: 'item_template_locale',
      localeIdColumn: 'ID',
      localeNameColumn: 'Name',
    ),
    _EntitySpec(
      type: 'quest',
      table: 'quest_template',
      idColumn: 'ID',
      nameColumn: 'LogTitle',
      localeTable: 'quest_template_locale',
      localeIdColumn: 'ID',
      localeNameColumn: 'Title',
    ),
    _EntitySpec(
      type: 'gameobject',
      table: 'gameobject_template',
      idColumn: 'entry',
      nameColumn: 'name',
      localeTable: 'gameobject_template_locale',
      localeIdColumn: 'entry',
      localeNameColumn: 'name',
    ),
    _EntitySpec(
      type: 'spell',
      table: 'foxy.dbc_spell',
      idColumn: 'ID',
      nameColumn: 'Name_lang_enUS',
      dbcLocalePrefix: 'Name_lang_',
      subtextColumn: 'NameSubtext_lang_enUS',
      dbcSubtextPrefix: 'NameSubtext_lang_',
    ),
    _EntitySpec(
      type: 'achievement',
      table: 'foxy.dbc_achievement',
      idColumn: 'ID',
      nameColumn: 'Title_lang_enUS',
      dbcLocalePrefix: 'Title_lang_',
    ),
    _EntitySpec(
      type: 'area',
      table: 'foxy.dbc_area_table',
      idColumn: 'ID',
      nameColumn: 'AreaName_lang_enUS',
      dbcLocalePrefix: 'AreaName_lang_',
    ),
    _EntitySpec(
      type: 'faction',
      table: 'foxy.dbc_faction',
      idColumn: 'ID',
      nameColumn: 'Name_lang_enUS',
      dbcLocalePrefix: 'Name_lang_',
    ),
    _EntitySpec(
      type: 'item_set',
      table: 'foxy.dbc_item_set',
      idColumn: 'ID',
      nameColumn: 'Name_lang_enUS',
      dbcLocalePrefix: 'Name_lang_',
    ),
    _EntitySpec(
      type: 'skill_line',
      table: 'foxy.dbc_skill_line',
      idColumn: 'ID',
      nameColumn: 'DisplayName_lang_enUS',
      dbcLocalePrefix: 'DisplayName_lang_',
    ),
    _EntitySpec(
      type: 'enchantment',
      table: 'foxy.dbc_spell_item_enchantment',
      idColumn: 'ID',
      nameColumn: 'Name_lang_enUS',
      dbcLocalePrefix: 'Name_lang_',
    ),
    _EntitySpec(
      type: 'game_event',
      table: 'game_event',
      idColumn: 'eventEntry',
      nameColumn: 'description',
    ),
    _EntitySpec(
      type: 'game_tele',
      table: 'game_tele',
      idColumn: 'id',
      nameColumn: 'name',
    ),
  ];

  static final _specByType = {for (final spec in _specs) spec.type: spec};
  static final _allTypes = [for (final spec in _specs) spec.type];

  final TableCatalog catalog;
  final ParameterizedSqlQuery query;

  const SearchGameEntitiesTool({required this.catalog, required this.query});

  @override
  String get description =>
      'Search named game entities across core tables by exact integer ID or '
      'fuzzy name (matches both English base names and localized names such as '
      'zhCN). Defaults to the 5 core types (creature, item, quest, gameobject, '
      'spell). Pass types=["all"] or specific types to include extended named '
      'tables (achievement, area, faction, item_set, skill_line, enchantment, '
      'game_event, game_tele). Returns exact table names, IDs and names so you '
      'can follow up with query_sql or find_foxy_feature without guessing '
      'tables.';

  @override
  Map<String, Object?> get inputSchema => {
    'type': 'object',
    'properties': {
      'query': {
        'type': 'string',
        'description':
            'Entity name keyword (Chinese or English) or an integer ID. Pure '
            'integers match primary keys first and fall back to name search if '
            'no ID matches.',
      },
      'types': {
        'type': 'array',
        'items': {
          'type': 'string',
          'enum': ['all', ..._allTypes],
        },
        'description':
            'Optional entity types to search. Omit for the 5 core types; pass '
            '["all"] to search every named entity table.',
      },
      'locale': {
        'type': 'string',
        'description': 'Localization code to match and return (default zhCN).',
      },
      'limit': {
        'type': 'integer',
        'minimum': 1,
        'maximum': maxLimitPerType,
        'description':
            'Maximum rows returned per entity type (default '
            '$defaultLimitPerType, max $maxLimitPerType).',
      },
    },
    'required': ['query'],
    'additionalProperties': false,
  };

  @override
  String get name => 'search_game_entities';

  @override
  Future<Object?> call(Map<String, Object?> arguments) async {
    final rawQuery = arguments['query'];
    if (rawQuery is! String || rawQuery.trim().isEmpty) {
      return 'Provide a non-empty "query" with a name keyword or integer ID.';
    }
    final needle = rawQuery.trim();

    final rawLocale = arguments['locale'];
    if (rawLocale != null &&
        (rawLocale is! String || rawLocale.trim().isEmpty)) {
      return '"locale" must be a non-empty string such as "zhCN".';
    }
    final locale = (rawLocale as String?)?.trim() ?? defaultLocale;

    final rawLimit = arguments['limit'];
    var limit = defaultLimitPerType;
    if (rawLimit != null) {
      if (rawLimit is! num ||
          !rawLimit.isFinite ||
          rawLimit != rawLimit.truncateToDouble() ||
          rawLimit < 1 ||
          rawLimit > maxLimitPerType) {
        return '"limit" must be an integer between 1 and $maxLimitPerType.';
      }
      limit = rawLimit.toInt();
    }

    final resolvedTypes = _resolveTypes(arguments['types']);
    if (resolvedTypes.error != null) return resolvedTypes.error!;

    final targets = <_ResolvedTarget>[];
    final skipped = <Map<String, Object?>>[];
    for (final type in resolvedTypes.types!) {
      final spec = _specByType[type]!;
      final target = _resolveTarget(spec, locale);
      if (target == null) {
        skipped.add({'type': spec.type, 'table': spec.table});
      } else {
        targets.add(target);
      }
    }

    final parsedId = int.tryParse(needle);
    var matchMode = parsedId != null ? 'id' : 'name';
    var matches = <Map<String, Object?>>[];

    if (parsedId != null) {
      for (final target in targets) {
        final group = await _searchById(target, parsedId, locale);
        if (group != null) matches.add(group);
      }
      if (matches.isEmpty) {
        matchMode = 'name_fallback';
        matches = await _searchByName(targets, needle, locale, limit);
      }
    } else {
      matches = await _searchByName(targets, needle, locale, limit);
    }

    return {
      'query': needle,
      'locale': locale,
      'matchMode': matchMode,
      'searchedTypes': [for (final target in targets) target.spec.type],
      'matches': matches,
      if (skipped.isNotEmpty) 'skipped': skipped,
    };
  }

  /// Searches the requested entity [types] concurrently and returns typed
  /// matches for interactive UI pickers such as Quick Jump.
  Future<List<GameEntityMatch>> searchEntities(
    String rawQuery, {
    List<String> types = coreTypes,
    String locale = defaultLocale,
    int limitPerType = 20,
    bool fallbackToNameOnIdMiss = false,
  }) async {
    final page = await searchEntitiesPage(
      rawQuery,
      types: types,
      locale: locale,
      limitPerType: limitPerType,
      fallbackToNameOnIdMiss: fallbackToNameOnIdMiss,
    );
    return page.matches;
  }

  /// Searches the requested entity [types] concurrently and returns typed
  /// matches together with per-type truncation flags for "load more" paging.
  ///
  /// Pure positive integers perform primary-key lookups without falling back
  /// to full-table name scans by default. Non-ASCII name queries filter
  /// directly on localized columns when available to avoid scanning base
  /// English columns unnecessarily.
  Future<GameEntitySearchPage> searchEntitiesPage(
    String rawQuery, {
    List<String> types = coreTypes,
    String locale = defaultLocale,
    int limitPerType = 20,
    Map<String, int> offsetByType = const {},
    bool fallbackToNameOnIdMiss = false,
  }) async {
    final needle = rawQuery.trim();
    if (needle.isEmpty) return const GameEntitySearchPage(matches: []);
    final effectiveLimit = limitPerType.clamp(1, maxLimitPerType);

    final resolvedTypes = _resolveTypes(types);
    if (resolvedTypes.error != null || resolvedTypes.types == null) {
      return const GameEntitySearchPage(matches: []);
    }

    final targets = <_ResolvedTarget>[];
    for (final type in resolvedTypes.types!) {
      final spec = _specByType[type];
      if (spec == null) continue;
      final target = _resolveTarget(spec, locale);
      if (target != null) targets.add(target);
    }
    if (targets.isEmpty) return const GameEntitySearchPage(matches: []);

    final parsedId = int.tryParse(needle);
    if (parsedId != null) {
      if (parsedId <= 0) return const GameEntitySearchPage(matches: []);
      final perTarget = await Future.wait([
        for (final target in targets)
          _searchTargetById(target, parsedId, locale),
      ]);
      final idMatches = <GameEntityMatch>[
        for (final match in perTarget) ?match,
      ];
      if (idMatches.isNotEmpty || !fallbackToNameOnIdMiss) {
        return GameEntitySearchPage(matches: idMatches);
      }
    }

    final pattern = _likePattern(needle);
    final prefixPattern = _prefixLikePattern(needle);
    final preferLocaleOnly = _containsNonAscii(needle);
    final perTarget = await Future.wait([
      for (final target in targets)
        _searchTargetByName(
          target,
          needle: needle,
          pattern: pattern,
          prefixPattern: prefixPattern,
          locale: locale,
          limit: effectiveLimit,
          offset: (offsetByType[target.spec.type] ?? 0).clamp(0, 1000000),
          preferLocaleOnly: preferLocaleOnly,
        ),
    ]);
    final typeOrder = {
      for (var i = 0; i < targets.length; i++) targets[i].spec.type: i,
    };
    final combined = <GameEntityMatch>[];
    final hasMoreTypes = <String>{};
    for (final page in perTarget) {
      combined.addAll(page.matches);
      if (page.hasMore) hasMoreTypes.add(page.type);
    }
    final lowerNeedle = needle.toLowerCase();
    combined.sort((a, b) {
      final rankCmp = _relevanceRank(
        a,
        lowerNeedle,
      ).compareTo(_relevanceRank(b, lowerNeedle));
      if (rankCmp != 0) return rankCmp;
      final typeCmp = (typeOrder[a.type] ?? 0).compareTo(
        typeOrder[b.type] ?? 0,
      );
      if (typeCmp != 0) return typeCmp;
      return a.id.compareTo(b.id);
    });
    return GameEntitySearchPage(matches: combined, hasMoreTypes: hasMoreTypes);
  }

  _ResolvedTarget? _resolveTarget(_EntitySpec spec, String locale) {
    final table = catalog.find(spec.table);
    if (table == null || !table.isBaseTable) return null;
    final idColumn = table.findColumn(spec.idColumn)?.name;
    final nameColumn = table.findColumn(spec.nameColumn)?.name;
    if (idColumn == null || nameColumn == null) return null;

    if (spec.dbcLocalePrefix != null) {
      final localizedColumn = table
          .findColumn('${spec.dbcLocalePrefix}$locale')
          ?.name;
      final subtextColumn = spec.subtextColumn == null
          ? null
          : table.findColumn(spec.subtextColumn!)?.name;
      final dbcLocalizedSubtextColumn = spec.dbcSubtextPrefix == null
          ? null
          : table.findColumn('${spec.dbcSubtextPrefix}$locale')?.name;
      return _ResolvedTarget(
        spec: spec,
        table: table,
        idColumn: idColumn,
        nameColumn: nameColumn,
        dbcLocalizedColumn: localizedColumn == nameColumn
            ? null
            : localizedColumn,
        subtextColumn: subtextColumn,
        dbcLocalizedSubtextColumn: dbcLocalizedSubtextColumn == subtextColumn
            ? null
            : dbcLocalizedSubtextColumn,
      );
    }

    if (spec.localeTable != null) {
      final localeTable = catalog.find(spec.localeTable!);
      if (localeTable != null && localeTable.isBaseTable) {
        final localeIdColumn = localeTable
            .findColumn(spec.localeIdColumn!)
            ?.name;
        final localeCodeColumn = localeTable.findColumn('locale')?.name;
        final localeNameColumn = localeTable
            .findColumn(spec.localeNameColumn!)
            ?.name;
        if (localeIdColumn != null &&
            localeCodeColumn != null &&
            localeNameColumn != null) {
          return _ResolvedTarget(
            spec: spec,
            table: table,
            idColumn: idColumn,
            nameColumn: nameColumn,
            localeTable: localeTable,
            localeIdColumn: localeIdColumn,
            localeCodeColumn: localeCodeColumn,
            localeNameColumn: localeNameColumn,
          );
        }
      }
    }

    return _ResolvedTarget(
      spec: spec,
      table: table,
      idColumn: idColumn,
      nameColumn: nameColumn,
    );
  }

  ({List<String>? types, String? error}) _resolveTypes(Object? rawTypes) {
    if (rawTypes == null) return (types: coreTypes, error: null);
    if (rawTypes is! List || rawTypes.isEmpty) {
      return (
        types: null,
        error: '"types" must be a non-empty array of entity type names.',
      );
    }
    final selected = <String>[];
    final seen = <String>{};
    for (final entry in rawTypes) {
      if (entry is! String) {
        return (types: null, error: 'Each item in "types" must be a string.');
      }
      final key = entry.trim().toLowerCase();
      if (key == 'all') {
        return (types: _allTypes, error: null);
      }
      if (!_specByType.containsKey(key)) {
        return (
          types: null,
          error:
              'Unknown entity type "$entry". Allowed types: '
              'all, ${_allTypes.join(', ')}.',
        );
      }
      if (seen.add(key)) selected.add(key);
    }
    return (types: selected, error: null);
  }

  Future<Map<String, Object?>?> _searchById(
    _ResolvedTarget target,
    int id,
    String locale,
  ) async {
    final tableRef = _quoteTable(target.table);
    final idCol = _quoteId(target.idColumn);
    final nameCol = _quoteId(target.nameColumn);

    final String sql;
    final List<Object?> params;
    if (target.localeTable != null) {
      final locRef = _quoteTable(target.localeTable!);
      final locId = _quoteId(target.localeIdColumn!);
      final locCode = _quoteId(target.localeCodeColumn!);
      final locName = _quoteId(target.localeNameColumn!);
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name`, l.$locName AS `localizedName` '
          'FROM $tableRef t '
          'LEFT JOIN $locRef l ON l.$locId = t.$idCol AND l.$locCode = ? '
          'WHERE t.$idCol = ? '
          'LIMIT 1';
      params = [locale, id];
    } else if (target.dbcLocalizedColumn != null) {
      final locCol = _quoteId(target.dbcLocalizedColumn!);
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name`, t.$locCol AS `localizedName` '
          'FROM $tableRef t '
          'WHERE t.$idCol = ? '
          'LIMIT 1';
      params = [id];
    } else {
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name` '
          'FROM $tableRef t '
          'WHERE t.$idCol = ? '
          'LIMIT 1';
      params = [id];
    }

    final rows = await query(sql, params);
    if (rows.isEmpty) return null;
    return {
      'type': target.spec.type,
      'table': target.table.qualifiedName,
      'items': [_formatItem(rows.first)],
      'truncated': false,
    };
  }

  Future<List<Map<String, Object?>>> _searchByName(
    List<_ResolvedTarget> targets,
    String needle,
    String locale,
    int limit,
  ) async {
    final pattern = _likePattern(needle);
    final matches = <Map<String, Object?>>[];
    for (final target in targets) {
      final tableRef = _quoteTable(target.table);
      final idCol = _quoteId(target.idColumn);
      final nameCol = _quoteId(target.nameColumn);
      final fetchLimit = limit + 1;

      final String sql;
      final List<Object?> params;
      if (target.localeTable != null) {
        final locRef = _quoteTable(target.localeTable!);
        final locId = _quoteId(target.localeIdColumn!);
        final locCode = _quoteId(target.localeCodeColumn!);
        final locName = _quoteId(target.localeNameColumn!);
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name`, l.$locName AS `localizedName` '
            'FROM $tableRef t '
            'LEFT JOIN $locRef l ON l.$locId = t.$idCol AND l.$locCode = ? '
            'WHERE t.$nameCol LIKE ? OR l.$locName LIKE ? '
            'ORDER BY t.$idCol ASC '
            'LIMIT $fetchLimit';
        params = [locale, pattern, pattern];
      } else if (target.dbcLocalizedColumn != null) {
        final locCol = _quoteId(target.dbcLocalizedColumn!);
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name`, t.$locCol AS `localizedName` '
            'FROM $tableRef t '
            'WHERE t.$nameCol LIKE ? OR t.$locCol LIKE ? '
            'ORDER BY t.$idCol ASC '
            'LIMIT $fetchLimit';
        params = [pattern, pattern];
      } else {
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name` '
            'FROM $tableRef t '
            'WHERE t.$nameCol LIKE ? '
            'ORDER BY t.$idCol ASC '
            'LIMIT $fetchLimit';
        params = [pattern];
      }

      final rows = await query(sql, params);
      if (rows.isEmpty) continue;
      final truncated = rows.length > limit;
      final visible = truncated ? rows.take(limit) : rows;
      matches.add({
        'type': target.spec.type,
        'table': target.table.qualifiedName,
        'items': [for (final row in visible) _formatItem(row)],
        'truncated': truncated,
      });
    }
    return matches;
  }

  Future<GameEntityMatch?> _searchTargetById(
    _ResolvedTarget target,
    int id,
    String locale,
  ) async {
    final tableRef = _quoteTable(target.table);
    final idCol = _quoteId(target.idColumn);
    final nameCol = _quoteId(target.nameColumn);
    final subtextSelect = _subtextSelectClause(target);

    final String sql;
    final List<Object?> params;
    if (target.localeTable != null) {
      final locRef = _quoteTable(target.localeTable!);
      final locId = _quoteId(target.localeIdColumn!);
      final locCode = _quoteId(target.localeCodeColumn!);
      final locName = _quoteId(target.localeNameColumn!);
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name`, '
          'l.$locName AS `localizedName`$subtextSelect '
          'FROM $tableRef t '
          'LEFT JOIN $locRef l ON l.$locId = t.$idCol AND l.$locCode = ? '
          'WHERE t.$idCol = ? '
          'LIMIT 1';
      params = [locale, id];
    } else if (target.dbcLocalizedColumn != null) {
      final locCol = _quoteId(target.dbcLocalizedColumn!);
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name`, '
          't.$locCol AS `localizedName`$subtextSelect '
          'FROM $tableRef t '
          'WHERE t.$idCol = ? '
          'LIMIT 1';
      params = [id];
    } else {
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name`$subtextSelect '
          'FROM $tableRef t '
          'WHERE t.$idCol = ? '
          'LIMIT 1';
      params = [id];
    }

    final rows = await query(sql, params);
    if (rows.isEmpty) return null;
    return _toEntityMatch(target, rows.first);
  }

  Future<({String type, List<GameEntityMatch> matches, bool hasMore})>
  _searchTargetByName(
    _ResolvedTarget target, {
    required String needle,
    required String pattern,
    required String prefixPattern,
    required String locale,
    required int limit,
    required int offset,
    required bool preferLocaleOnly,
  }) async {
    final tableRef = _quoteTable(target.table);
    final idCol = _quoteId(target.idColumn);
    final nameCol = _quoteId(target.nameColumn);
    final subtextSelect = _subtextSelectClause(target);
    final fetchLimit = limit + 1;
    final offsetClause = offset > 0 ? ' OFFSET $offset' : '';

    final String sql;
    final List<Object?> params;
    if (target.localeTable != null) {
      final locRef = _quoteTable(target.localeTable!);
      final locId = _quoteId(target.localeIdColumn!);
      final locCode = _quoteId(target.localeCodeColumn!);
      final locName = _quoteId(target.localeNameColumn!);
      if (preferLocaleOnly) {
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name`, '
            'l.$locName AS `localizedName`$subtextSelect '
            'FROM $locRef l '
            'INNER JOIN $tableRef t ON t.$idCol = l.$locId '
            'WHERE l.$locCode = ? AND l.$locName LIKE ? '
            'ORDER BY (l.$locName = ?) DESC, (l.$locName LIKE ?) DESC, '
            't.$idCol ASC '
            'LIMIT $fetchLimit$offsetClause';
        params = [locale, pattern, needle, prefixPattern];
      } else {
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name`, '
            'l.$locName AS `localizedName`$subtextSelect '
            'FROM $tableRef t '
            'LEFT JOIN $locRef l ON l.$locId = t.$idCol AND l.$locCode = ? '
            'WHERE t.$nameCol LIKE ? OR l.$locName LIKE ? '
            'ORDER BY (t.$nameCol = ? OR l.$locName = ?) DESC, '
            '(t.$nameCol LIKE ? OR l.$locName LIKE ?) DESC, '
            't.$idCol ASC '
            'LIMIT $fetchLimit$offsetClause';
        params = [
          locale,
          pattern,
          pattern,
          needle,
          needle,
          prefixPattern,
          prefixPattern,
        ];
      }
    } else if (target.dbcLocalizedColumn != null) {
      final locCol = _quoteId(target.dbcLocalizedColumn!);
      if (preferLocaleOnly) {
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name`, '
            't.$locCol AS `localizedName`$subtextSelect '
            'FROM $tableRef t '
            'WHERE t.$locCol LIKE ? '
            'ORDER BY (t.$locCol = ?) DESC, (t.$locCol LIKE ?) DESC, '
            't.$idCol ASC '
            'LIMIT $fetchLimit$offsetClause';
        params = [pattern, needle, prefixPattern];
      } else {
        sql =
            'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
            't.$idCol AS `id`, t.$nameCol AS `name`, '
            't.$locCol AS `localizedName`$subtextSelect '
            'FROM $tableRef t '
            'WHERE t.$nameCol LIKE ? OR t.$locCol LIKE ? '
            'ORDER BY (t.$nameCol = ? OR t.$locCol = ?) DESC, '
            '(t.$nameCol LIKE ? OR t.$locCol LIKE ?) DESC, '
            't.$idCol ASC '
            'LIMIT $fetchLimit$offsetClause';
        params = [
          pattern,
          pattern,
          needle,
          needle,
          prefixPattern,
          prefixPattern,
        ];
      }
    } else {
      sql =
          'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
          't.$idCol AS `id`, t.$nameCol AS `name`$subtextSelect '
          'FROM $tableRef t '
          'WHERE t.$nameCol LIKE ? '
          'ORDER BY (t.$nameCol = ?) DESC, (t.$nameCol LIKE ?) DESC, '
          't.$idCol ASC '
          'LIMIT $fetchLimit$offsetClause';
      params = [pattern, needle, prefixPattern];
    }

    final rows = await query(sql, params);
    final hasMore = rows.length > limit;
    final visibleRows = hasMore ? rows.take(limit) : rows;
    final matches = <GameEntityMatch>[];
    for (final row in visibleRows) {
      final match = _toEntityMatch(target, row);
      if (match != null) matches.add(match);
    }
    return (type: target.spec.type, matches: matches, hasMore: hasMore);
  }

  static bool _containsNonAscii(String value) =>
      value.codeUnits.any((unit) => unit > 0x7f);

  static String _escapeLike(String value) => value
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');

  static Map<String, Object?> _formatItem(Map<String, Object?> row) {
    final localized = row['localizedName'];
    final hasLocalized = localized is String && localized.trim().isNotEmpty;
    return {
      'id': row['id'],
      'name': row['name'],
      if (hasLocalized) 'localizedName': localized,
    };
  }

  static String _likePattern(String value) => '%${_escapeLike(value)}%';

  static String _prefixLikePattern(String value) => '${_escapeLike(value)}%';

  static String _quoteId(String identifier) =>
      '`${identifier.replaceAll('`', '``')}`';

  static String _quoteTable(TableInfo table) => table.database.isEmpty
      ? _quoteId(table.name)
      : '${_quoteId(table.database)}.${_quoteId(table.name)}';

  static int _relevanceRank(GameEntityMatch match, String lowerNeedle) {
    final localized = match.localizedName?.toLowerCase();
    final base = match.name.toLowerCase();
    if (localized == lowerNeedle || base == lowerNeedle) return 0;
    if ((localized != null && localized.startsWith(lowerNeedle)) ||
        base.startsWith(lowerNeedle)) {
      return 1;
    }
    return 2;
  }

  static String _subtextSelectClause(_ResolvedTarget target) {
    final parts = <String>[];
    if (target.subtextColumn != null) {
      parts.add(', t.${_quoteId(target.subtextColumn!)} AS `subtext`');
    }
    if (target.dbcLocalizedSubtextColumn != null) {
      parts.add(
        ', t.${_quoteId(target.dbcLocalizedSubtextColumn!)} AS `localizedSubtext`',
      );
    }
    return parts.join();
  }

  static GameEntityMatch? _toEntityMatch(
    _ResolvedTarget target,
    Map<String, Object?> row,
  ) {
    final rawId = row['id'];
    final id = switch (rawId) {
      final int value => value,
      final num value when value == value.toInt() => value.toInt(),
      final String text => int.tryParse(text.trim()),
      _ => null,
    };
    if (id == null) return null;
    final rawName = row['name'];
    final name = rawName == null ? '' : rawName.toString().trim();
    final rawLocalized = row['localizedName'];
    final localized = rawLocalized is String ? rawLocalized.trim() : '';
    final rawSubtext = row['subtext'];
    final subtext = rawSubtext is String ? rawSubtext.trim() : '';
    final rawLocalizedSubtext = row['localizedSubtext'];
    final localizedSubtext = rawLocalizedSubtext is String
        ? rawLocalizedSubtext.trim()
        : '';
    final effectiveSubtext = localizedSubtext.isNotEmpty
        ? localizedSubtext
        : subtext;
    return GameEntityMatch(
      type: target.spec.type,
      table: target.table.qualifiedName,
      id: id,
      name: name,
      localizedName: localized.isEmpty ? null : localized,
      subtext: effectiveSubtext.isEmpty ? null : effectiveSubtext,
    );
  }
}

final class _EntitySpec {
  final String type;
  final String table;
  final String idColumn;
  final String nameColumn;
  final String? localeTable;
  final String? localeIdColumn;
  final String? localeNameColumn;
  final String? dbcLocalePrefix;
  final String? subtextColumn;
  final String? dbcSubtextPrefix;

  const _EntitySpec({
    required this.type,
    required this.table,
    required this.idColumn,
    required this.nameColumn,
    this.localeTable,
    this.localeIdColumn,
    this.localeNameColumn,
    this.dbcLocalePrefix,
    this.subtextColumn,
    this.dbcSubtextPrefix,
  });
}

final class _ResolvedTarget {
  final _EntitySpec spec;
  final TableInfo table;
  final String idColumn;
  final String nameColumn;
  final TableInfo? localeTable;
  final String? localeIdColumn;
  final String? localeCodeColumn;
  final String? localeNameColumn;
  final String? dbcLocalizedColumn;
  final String? subtextColumn;
  final String? dbcLocalizedSubtextColumn;

  const _ResolvedTarget({
    required this.spec,
    required this.table,
    required this.idColumn,
    required this.nameColumn,
    this.localeTable,
    this.localeIdColumn,
    this.localeCodeColumn,
    this.localeNameColumn,
    this.dbcLocalizedColumn,
    this.subtextColumn,
    this.dbcLocalizedSubtextColumn,
  });
}
