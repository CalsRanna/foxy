import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy_agent/foxy_agent.dart';

typedef ParameterizedRecordQuery = Future<List<Map<String, Object?>>> Function(
  String sql, [
  List<Object?> params,
]);

/// Loads a compact key-field summary for an [AgentRecordContext] via read-only
/// parameterized SQL so Lorekeeper immediately sees the record's core fields.
final class LoadRecordContextSummaryUseCase {
  static const defaultMaxFields = 12;
  static final _dbcLocaleSuffix = RegExp(r'_lang_([a-zA-Z0-9]+)$');
  static const _preferredDbcLocales = {'zhCN', 'enUS'};

  static const _priorityColumns = <String>{
    'name',
    'subname',
    'title',
    'logtitle',
    'questdescription',
    'description',
    'comment',
    'class',
    'subclass',
    'quality',
    'itemlevel',
    'requiredlevel',
    'inventorytype',
    'minlevel',
    'maxlevel',
    'faction',
    'npcflag',
    'rank',
    'type',
    'flags',
    'questlevel',
    'rewardxpdifficulty',
    'event_type',
    'action_type',
    'target_type',
    'conditiontypeorreference',
    'conditionvalue1',
    'effect1',
    'effectbasepoints1',
    'name_lang_zhcn',
    'name_lang_enus',
    'title_lang_zhcn',
    'title_lang_enus',
    'areaname_lang_zhcn',
    'areaname_lang_enus',
  };

  final Future<TableCatalog> Function() getCatalog;
  final ParameterizedRecordQuery query;
  final int maxFields;

  LoadRecordContextSummaryUseCase({
    required AgentReadOnlyDataSource dataSource,
    this.maxFields = defaultMaxFields,
  }) : getCatalog = dataSource.getCatalog,
       query = dataSource.queryParameterized;

  LoadRecordContextSummaryUseCase.custom({
    required this.getCatalog,
    required this.query,
    this.maxFields = defaultMaxFields,
  });

  /// Fetches up to [maxFields] informative non-empty field values for
  /// [context]. Returns an empty map when the table or row cannot be queried.
  Future<Map<String, String>> execute(AgentRecordContext context) async {
    if (context.keyValues.isEmpty) return const {};
    final catalog = await getCatalog();
    final table = catalog.find(context.table);
    if (table == null || !table.isBaseTable) return const {};

    final whereClauses = <String>[];
    final params = <Object?>[];
    final keyColumnNames = <String>{};
    for (final entry in context.keyValues.entries) {
      final column = table.findColumn(entry.key);
      if (column == null || entry.value == null) return const {};
      whereClauses.add('${_quoteId(column.name)} = ?');
      params.add(entry.value);
      keyColumnNames.add(column.name.toLowerCase());
    }
    // A partial composite key could select a different row under LIMIT 1.
    if (table.primaryKey.any(
      (column) => !keyColumnNames.contains(column.name.toLowerCase()),
    )) {
      return const {};
    }

    final tableRef = _quoteTable(table);
    final sql =
        'SELECT /*+ MAX_EXECUTION_TIME(3000) */ * '
        'FROM $tableRef '
        'WHERE ${whereClauses.join(' AND ')} '
        'LIMIT 1';
    final rows = await query(sql, params);
    if (rows.isEmpty) return const {};

    return summarizeRow(
      rows.first,
      table: table,
      excludeColumns: keyColumnNames,
      maxFields: maxFields,
    );
  }

  /// Selects the most informative non-empty columns from [row].
  static Map<String, String> summarizeRow(
    Map<String, Object?> row, {
    required TableInfo table,
    Set<String> excludeColumns = const {},
    int maxFields = defaultMaxFields,
  }) {
    final prioritized = <(int, String, String)>[];
    var index = 0;
    for (final entry in row.entries) {
      final columnName = entry.key;
      final lower = columnName.toLowerCase();
      if (excludeColumns.contains(lower)) continue;
      if (_isSkippedDbcLocaleColumn(columnName)) continue;

      final formatted = _formatValue(entry.value);
      if (formatted == null) continue;

      final columnInfo = table.findColumn(columnName);
      final priority = _priorityColumns.contains(lower)
          ? 0
          : columnInfo?.semantics != null
          ? 1
          : 2;
      prioritized.add((priority * 10000 + index, columnName, formatted));
      index++;
    }
    prioritized.sort((a, b) => a.$1.compareTo(b.$1));

    final result = <String, String>{};
    for (final item in prioritized.take(maxFields)) {
      result[item.$2] = item.$3;
    }
    return result;
  }

  static String? _formatValue(Object? value) {
    if (value == null) return null;
    if (value is num) {
      if (value == 0) return null;
      return value.toString();
    }
    if (value is bool) return value ? 'true' : null;
    if (value is DateTime) return value.toIso8601String();
    final text = value.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
    if (text.isEmpty || text == '0') return null;
    return text;
  }

  static bool _isSkippedDbcLocaleColumn(String columnName) {
    final match = _dbcLocaleSuffix.firstMatch(columnName);
    if (match == null) return false;
    final locale = match.group(1);
    return locale != null && !_preferredDbcLocales.contains(locale);
  }

  static String _quoteId(String identifier) =>
      '`${identifier.replaceAll('`', '``')}`';

  static String _quoteTable(TableInfo table) => table.database.isEmpty
      ? _quoteId(table.name)
      : '${_quoteId(table.database)}.${_quoteId(table.name)}';
}
