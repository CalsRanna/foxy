import 'package:foxy_agent/src/agent_tool.dart';
import 'package:foxy_agent/src/tools/read_only_data_source.dart';
import 'package:foxy_agent/src/tools/read_only_sql.dart';
import 'package:foxy_agent/src/tools/table_catalog.dart';

final class QuerySqlTool extends AgentTool {
  final TableCatalog catalog;
  final ReadOnlyDataSource dataSource;

  const QuerySqlTool(this.catalog, this.dataSource);

  @override
  String get description =>
      'Run one read-only MySQL SELECT on catalog base tables with explicit columns. Use '
      'this for joins, filtering or ordering by related columns, or '
      'aggregation in one query. Use exact table names from list_tables '
      '(including any schema prefix) and columns from describe_table. '
      'Qualify columns in joins and use AS for result aliases. Supports '
      'non-recursive WITH CTEs (MySQL 8+), derived tables in FROM/JOIN with '
      'aliases, non-correlated [NOT] IN (SELECT ...) subqueries, JOIN ... ON, '
      'WHERE, CASE, IF, GROUP BY, HAVING, UNION [ALL], ORDER BY, LIMIT, '
      'GROUP_CONCAT, FROM_UNIXTIME, DATE_FORMAT and JSON_* functions. '
      'COUNT(*) is allowed; wildcard projections, recursive CTEs, scalar or '
      'correlated subqueries, and SQL comments are unsupported. Defaults to '
      '${ReadOnlySql.defaultRows} rows. An explicit LIMIT can request up to '
      '${ReadOnlySql.maxRows} rows per page; truncated is true whenever more '
      'rows exist beyond the page.';

  @override
  Map<String, Object?> get inputSchema => const {
    'type': 'object',
    'properties': {
      'sql': {
        'type': 'string',
        'description': 'One MySQL SELECT statement with no SQL comments.',
      },
    },
    'required': ['sql'],
    'additionalProperties': false,
  };

  @override
  String get name => 'query_sql';

  @override
  Future<Object?> call(Map<String, Object?> arguments) async {
    final sql = arguments['sql'];
    if (sql is! String) {
      return 'Provide "sql" as one MySQL SELECT statement.';
    }
    final ReadOnlySql query;
    try {
      query = ReadOnlySql.parse(sql, catalog);
    } on FormatException catch (error) {
      return 'SQL rejected: ${error.message}';
    }

    final rows = await dataSource.querySql(query);
    final truncated = rows.length > query.rowLimit;
    return {
      'rows': truncated ? rows.take(query.rowLimit).toList() : rows,
      'truncated': truncated,
    };
  }
}
