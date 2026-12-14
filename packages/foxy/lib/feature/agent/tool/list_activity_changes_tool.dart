import 'package:collection/collection.dart';
import 'package:foxy/feature/agent/tool/search_game_entities_tool.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';

/// Reads `foxy.activity_log` and flattens its `details` JSON into
/// `table / key / column / before / after` changes.
final class ListActivityChangesTool extends AgentTool {
  static const defaultLimit = 20;
  static const maxLimit = 50;
  static const _tableName = 'foxy.activity_log';
  static const _actionTypes = {'create', 'update', 'delete', 'copy'};
  static const _equality = DeepCollectionEquality();

  final TableCatalog catalog;
  final ParameterizedSqlQuery query;

  const ListActivityChangesTool({required this.catalog, required this.query});

  @override
  String get description =>
      'Read recent Foxy operation logs from foxy.activity_log and flatten the '
      'nested details JSON into structured table/key/column/before/after '
      'changes. Prefer this tool over manually querying foxy.activity_log.details '
      'with JSON functions. In list queries, delete rows return only keys and '
      'snapshot field counts; pass logId or includeBeforeRow=true to inspect '
      'the full beforeRow snapshot of a deleted record.';

  @override
  Map<String, Object?> get inputSchema => const {
    'type': 'object',
    'properties': {
      'logId': {
        'type': 'integer',
        'minimum': 1,
        'description':
            'Optional activity_log.id for fetching one specific log entry '
            '(defaults includeBeforeRow to true).',
      },
      'module': {
        'type': 'string',
        'description':
            'Optional activity_log.module filter, e.g. creature_template or '
            'dbc_spell.',
      },
      'table': {
        'type': 'string',
        'description':
            'Optional physical table name to match inside activity_log '
            'changes, e.g. creature_template or npc_vendor.',
      },
      'actionType': {
        'type': 'string',
        'enum': ['create', 'update', 'delete', 'copy'],
        'description': 'Optional operation kind filter.',
      },
      'entityName': {
        'type': 'string',
        'description': 'Optional substring matched against entity_name.',
      },
      'since': {
        'type': 'string',
        'description':
            'Optional inclusive lower bound for created_at (MySQL datetime '
            'string, e.g. 2026-12-01 00:00:00).',
      },
      'until': {
        'type': 'string',
        'description':
            'Optional exclusive upper bound for created_at (MySQL datetime '
            'string).',
      },
      'includeBeforeRow': {
        'type': 'boolean',
        'description':
            'When true, expands full before_row snapshots for delete entries. '
            'Defaults to true when logId is provided, false otherwise.',
      },
      'limit': {
        'type': 'integer',
        'minimum': 1,
        'maximum': maxLimit,
        'description':
            'Maximum log entries to return (default $defaultLimit, max '
            '$maxLimit).',
      },
    },
    'additionalProperties': false,
  };

  @override
  String get name => 'list_activity_changes';

  @override
  Future<Object?> call(Map<String, Object?> arguments) async {
    final table = catalog.find(_tableName);
    if (table == null || !table.isBaseTable) {
      return 'Table "$_tableName" is not available in the current database '
          'catalog.';
    }

    final logIdResult = _optionalPositiveInt(arguments['logId'], 'logId');
    if (logIdResult.error != null) return logIdResult.error!;
    final logId = logIdResult.value;

    final limitResult = _optionalPositiveInt(
      arguments['limit'],
      'limit',
      max: maxLimit,
    );
    if (limitResult.error != null) return limitResult.error!;
    final limit = limitResult.value ?? defaultLimit;

    final module = _optionalTrimmedString(arguments['module'], 'module');
    if (module.error != null) return module.error!;

    final targetTable = _optionalTrimmedString(arguments['table'], 'table');
    if (targetTable.error != null) return targetTable.error!;

    final actionType = _optionalTrimmedString(
      arguments['actionType'],
      'actionType',
    );
    if (actionType.error != null) return actionType.error!;
    if (actionType.value != null && !_actionTypes.contains(actionType.value)) {
      return '"actionType" must be one of: create, update, delete, copy.';
    }

    final entityName = _optionalTrimmedString(
      arguments['entityName'],
      'entityName',
    );
    if (entityName.error != null) return entityName.error!;

    final since = _optionalTrimmedString(arguments['since'], 'since');
    if (since.error != null) return since.error!;

    final until = _optionalTrimmedString(arguments['until'], 'until');
    if (until.error != null) return until.error!;

    final rawIncludeBeforeRow = arguments['includeBeforeRow'];
    if (rawIncludeBeforeRow != null && rawIncludeBeforeRow is! bool) {
      return '"includeBeforeRow" must be a boolean.';
    }
    final includeBeforeRow = (rawIncludeBeforeRow as bool?) ?? (logId != null);

    final hasDetailsColumn = table.findColumn('details') != null;
    final where = <String>[
      if (table.findColumn('world_database') != null)
        '`world_database` = DATABASE()',
    ];
    final params = <Object?>[];

    if (logId != null) {
      where.add('`id` = ?');
      params.add(logId);
    }
    if (module.value != null) {
      where.add('`module` = ?');
      params.add(module.value);
    }
    if (actionType.value != null) {
      where.add('`action_type` = ?');
      params.add(actionType.value);
    }
    if (entityName.value != null) {
      where.add('`entity_name` LIKE ?');
      params.add(_likePattern(entityName.value!));
    }
    if (since.value != null) {
      where.add('`created_at` >= ?');
      params.add(since.value);
    }
    if (until.value != null) {
      where.add('`created_at` < ?');
      params.add(until.value);
    }
    if (targetTable.value != null) {
      final bare = _stripSchema(targetTable.value!);
      if (hasDetailsColumn) {
        where.add('(`module` = ? OR `details` LIKE ?)');
        params.add(bare);
        params.add(_likePattern(bare));
      } else {
        where.add('`module` = ?');
        params.add(bare);
      }
    }

    final whereClause = where.isEmpty ? '' : ' WHERE ${where.join(' AND ')}';
    final selectDetails = hasDetailsColumn ? ', `details`' : '';
    final fetchLimit = targetTable.value == null
        ? limit + 1
        : (limit * 3).clamp(limit + 1, 150);
    final sql =
        'SELECT /*+ MAX_EXECUTION_TIME(5000) */ '
        '`id`, `module`, `action_type`, `entity_name`, `created_at`$selectDetails '
        'FROM `foxy`.`activity_log`'
        '$whereClause '
        'ORDER BY `created_at` DESC, `id` DESC '
        'LIMIT $fetchLimit';

    final rows = await query(sql, params);
    final entries = <Map<String, Object?>>[];
    var truncated = false;

    for (final row in rows) {
      final formatted = _formatLogRow(
        row,
        tableFilter: targetTable.value,
        includeBeforeRow: includeBeforeRow,
      );
      if (formatted == null) continue;
      if (entries.length == limit) {
        truncated = true;
        break;
      }
      entries.add(formatted);
    }

    return {'entries': entries, 'truncated': truncated};
  }

  Map<String, Object?>? _formatLogRow(
    Map<String, Object?> row, {
    required String? tableFilter,
    required bool includeBeforeRow,
  }) {
    final rawDetails = row['details'];
    final module = row['module'] as String? ?? '';
    final entry = <String, Object?>{
      'logId': row['id'],
      'module': module,
      'actionType': row['action_type'],
      'entityName': row['entity_name'],
      'createdAt': _formatTimestamp(row['created_at']),
    };

    if (rawDetails is! String || rawDetails.trim().isEmpty) {
      if (tableFilter != null && !_tableMatches(module, tableFilter)) {
        return null;
      }
      entry['hasDetails'] = false;
      return entry;
    }

    final ActivityLogDetails details;
    try {
      details = ActivityLogDetails.fromJson(rawDetails);
    } catch (_) {
      if (tableFilter != null && !_tableMatches(module, tableFilter)) {
        return null;
      }
      entry['detailsParseError'] = true;
      return entry;
    }

    final matchedRows = tableFilter == null
        ? details.rows
        : details.rows
              .where((change) => _tableMatches(change.table, tableFilter))
              .toList();
    if (tableFilter != null &&
        matchedRows.isEmpty &&
        !_tableMatches(module, tableFilter)) {
      return null;
    }

    if (details.sourceKey != null) {
      entry['sourceKey'] = details.sourceKey;
    }

    final changes = <Map<String, Object?>>[];
    final rowEvents = <Map<String, Object?>>[];

    for (final rowChange in matchedRows) {
      final beforeKey = rowChange.beforeKey;
      final afterKey = rowChange.afterKey;

      if (rowChange.changes.isNotEmpty) {
        final sameKey = _equality.equals(beforeKey, afterKey);
        for (final field in rowChange.changes.entries) {
          changes.add({
            'table': rowChange.table,
            if (sameKey && afterKey != null)
              'key': afterKey
            else ...{
              'beforeKey': ?beforeKey,
              'afterKey': ?afterKey,
            },
            'column': field.key,
            'before': field.value.before,
            'after': field.value.after,
          });
        }
        continue;
      }

      if (beforeKey == null && afterKey != null) {
        rowEvents.add({
          'table': rowChange.table,
          'kind': 'insert',
          'afterKey': afterKey,
        });
      } else if (beforeKey != null && afterKey == null) {
        final beforeRow = rowChange.beforeRow;
        rowEvents.add({
          'table': rowChange.table,
          'kind': 'delete',
          'beforeKey': beforeKey,
          if (beforeRow != null) 'beforeRowFieldCount': beforeRow.length,
          if (includeBeforeRow && beforeRow != null) 'beforeRow': beforeRow,
        });
      } else if (beforeKey != null && afterKey != null) {
        rowEvents.add({
          'table': rowChange.table,
          'kind': 'key_change',
          'beforeKey': beforeKey,
          'afterKey': afterKey,
        });
      }
    }

    if (changes.isNotEmpty) entry['changes'] = changes;
    if (rowEvents.isNotEmpty) entry['rowEvents'] = rowEvents;
    return entry;
  }

  static Object? _formatTimestamp(Object? value) =>
      value is DateTime ? value.toIso8601String() : value;

  static String _likePattern(String value) {
    final escaped = value
        .replaceAll(r'\', r'\\')
        .replaceAll('%', r'\%')
        .replaceAll('_', r'\_');
    return '%$escaped%';
  }

  static ({int? value, String? error}) _optionalPositiveInt(
    Object? raw,
    String name, {
    int? max,
  }) {
    if (raw == null) return (value: null, error: null);
    if (raw is! num ||
        !raw.isFinite ||
        raw != raw.truncateToDouble() ||
        raw < 1 ||
        (max != null && raw > max)) {
      final bound = max == null ? 'a positive integer' : 'an integer 1..$max';
      return (value: null, error: '"$name" must be $bound.');
    }
    return (value: raw.toInt(), error: null);
  }

  static ({String? value, String? error}) _optionalTrimmedString(
    Object? raw,
    String name,
  ) {
    if (raw == null) return (value: null, error: null);
    if (raw is! String || raw.trim().isEmpty) {
      return (value: null, error: '"$name" must be a non-empty string.');
    }
    return (value: raw.trim(), error: null);
  }

  static String _stripSchema(String name) {
    final dot = name.indexOf('.');
    return dot == -1 ? name : name.substring(dot + 1);
  }

  static bool _tableMatches(String candidate, String filter) {
    final c = candidate.toLowerCase();
    final f = filter.toLowerCase();
    return c == f || _stripSchema(c) == _stripSchema(f);
  }
}
