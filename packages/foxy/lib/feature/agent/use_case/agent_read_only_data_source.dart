import 'package:collection/collection.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/feature/agent/semantics/character_agent_field_semantics.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:laconic/laconic.dart';

/// Read-only data access for the built-in agent tools.
///
/// The catalog is built from `information_schema` for the world, characters,
/// auth and `foxy` schemas. Queries run through [querySql] only.
class AgentReadOnlyDataSource implements ReadOnlyDataSource {
  static const _foxySchema = 'foxy';
  static const _defaultCharactersDatabase = 'acore_characters';
  static const _defaultAuthDatabase = 'acore_auth';

  static const _authAccountColumns = {
    'id',
    'username',
    'email',
    'reg_mail',
    'joindate',
    'last_ip',
    'last_attempt_ip',
    'failed_logins',
    'locked',
    'lock_country',
    'last_login',
    'online',
    'expansion',
    'flags',
    'mutetime',
    'mutereason',
    'muteby',
    'locale',
    'os',
    'recruiter',
    'totaltime',
  };

  /// Credential-like columns hidden from the catalog wherever they appear in
  /// the auth schema.
  ///
  /// `account` is allow-listed by name (it predates the other auth tables),
  /// but its sibling rows — `battlenet_accounts`, `secret_digest`, and any
  /// table an AzerothCore fork adds — are not. Hiding these names globally
  /// avoids leaking password hashes, salts and session keys there too,
  /// without over-restricting harmless tables such as `realmlist` or
  /// `rbac_*`.
  static const _authCredentialColumns = {
    'salt',
    'verifier',
    'session_key',
    'totp_secret',
    'secret',
    'password',
    'pass_hash',
  };

  final ConfigUtil _configUtil;
  final Laconic? _laconic;

  AgentReadOnlyDataSource(this._configUtil, {this._laconic});

  Laconic get _database => _laconic ?? Database.instance.laconic;

  /// Loads the current table catalog for a new agent run.
  Future<TableCatalog> getCatalog() async {
    final config = await _configUtil.load();
    final worldDatabase = _databaseName(config['database']);
    if (worldDatabase == null) {
      throw const DatabaseNotConnectedException(
        'world database name is not configured',
      );
    }
    final charactersDatabase =
        _databaseName(config['characters_database']) ??
        _defaultCharactersDatabase;
    final authDatabase =
        _databaseName(config['auth_database']) ?? _defaultAuthDatabase;
    final rows = await _database.select(
      '''
select c.TABLE_SCHEMA, c.TABLE_NAME, c.COLUMN_NAME, c.DATA_TYPE,
       c.COLUMN_KEY, c.COLUMN_COMMENT, t.TABLE_TYPE
from information_schema.columns c
join information_schema.tables t
  on c.TABLE_SCHEMA = t.TABLE_SCHEMA and c.TABLE_NAME = t.TABLE_NAME
 and binary c.TABLE_SCHEMA = binary t.TABLE_SCHEMA
 and binary c.TABLE_NAME = binary t.TABLE_NAME
where c.TABLE_SCHEMA in (?, ?, ?, ?)
order by c.TABLE_SCHEMA, c.TABLE_NAME, c.ORDINAL_POSITION
''',
      [worldDatabase, Database.foxySchema, charactersDatabase, authDatabase],
    );
    return buildCatalog(
      rows.map((row) => row.toMap()).toList(),
      worldDatabase: worldDatabase,
      charactersDatabase: charactersDatabase,
      authDatabase: authDatabase,
      semantics: GameDataFieldSemantics.values,
    );
  }

  /// Runs a parameterized read-only SELECT for app-owned agent tools.
  Future<List<Map<String, Object?>>> queryParameterized(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    final rows = await _database.select(sql, params);
    return rows.map((row) => row.toMap()).toList();
  }

  @override
  Future<List<Map<String, Object?>>> querySql(ReadOnlySql sql) async {
    final rows = await _database.select(sql.statement);
    return rows.map((row) => row.toMap()).toList();
  }

  @override
  Future<Map<String, Object?>> serverTime() async {
    final rows = await _database.select('''
select CAST(CURRENT_TIMESTAMP(6) AS CHAR) as `localTime`,
       DATE_FORMAT(UTC_TIMESTAMP(6), '%Y-%m-%dT%H:%i:%s.%fZ') as `utcTime`,
       @@session.time_zone as `sessionTimeZone`,
       @@system_time_zone as `systemTimeZone`,
       TIMESTAMPDIFF(SECOND, UTC_TIMESTAMP(6), CURRENT_TIMESTAMP(6)) as `utcOffsetSeconds`,
       UNIX_TIMESTAMP() as `unixTimestamp`
''');
    return rows.single.toMap();
  }

  /// Builds the agent catalog from `information_schema.columns` rows.
  ///
  /// World tables stay unqualified. Other tables retain their schema name.
  /// Auth credentials are omitted from the catalog.
  static TableCatalog buildCatalog(
    List<Map<String, Object?>> rows, {
    required String worldDatabase,
    String charactersDatabase = _defaultCharactersDatabase,
    String authDatabase = _defaultAuthDatabase,
    Map<String, Map<String, ColumnSemantics>> semantics = const {},
  }) {
    final authSchema = authDatabase.toLowerCase();
    final parsed = rows.map(_parseColumn).whereType<_CatalogColumn>().where((
      row,
    ) {
      if (row.schema.toLowerCase() != authSchema) return true;
      final table = row.table.toLowerCase();
      final column = row.column.name.toLowerCase();
      if (table == 'secret_digest') return false;
      if (_authCredentialColumns.contains(column)) return false;
      if (table == 'account') return _authAccountColumns.contains(column);
      return true;
    });
    final grouped = groupBy(
      parsed,
      (column) => '${column.schema}.${column.table}',
    );
    final characterSemantics = CharacterAgentFieldSemantics.forDatabase(
      charactersDatabase,
    );
    final tables = grouped.entries.map((entry) {
      final first = entry.value.first;
      final database = first.schema == worldDatabase ? '' : first.schema;
      final qualified = database.isEmpty
          ? first.table
          : '$database.${first.table}';
      final tableSemantics =
          semantics[qualified] ??
          (database == _foxySchema ? semantics[first.table] : null);
      return TableInfo(
        name: first.table,
        database: database,
        label:
            TableDisplayNames.of(qualified, texts: FoxyTexts.chinese) ??
            (database.isEmpty && first.table.toLowerCase().endsWith('_dbc')
                ? 'DBC 服务端覆写表（通常为空）'
                : ''),
        isBaseTable: first.isBaseTable,
        columns: entry.value
            .map(
              (column) => _withSemantics(
                column.column,
                tableSemantics?[column.column.name] ??
                    characterSemantics[qualified]?[column.column.name],
              ),
            )
            .toList(),
      );
    }).toList();
    return TableCatalog(tables);
  }

  static String? _databaseName(Object? value) =>
      value is String && value.isNotEmpty ? value : null;

  static String _logicalType(String dataType) {
    final type = dataType.toLowerCase();
    if (type.contains('int')) return 'int';
    if (type.contains('decimal') ||
        type.contains('numeric') ||
        type.contains('float') ||
        type.contains('double')) {
      return 'decimal';
    }
    return switch (type) {
      'bit' => 'bool',
      'date' || 'datetime' || 'timestamp' || 'time' || 'year' => type,
      _ => 'text',
    };
  }

  static _CatalogColumn? _parseColumn(Map<String, Object?> row) {
    final schema = _rowString(row, 'TABLE_SCHEMA');
    final tableName = _rowString(row, 'TABLE_NAME');
    final columnName = _rowString(row, 'COLUMN_NAME');
    if (schema.isEmpty || tableName.isEmpty || columnName.isEmpty) return null;
    return _CatalogColumn(
      schema: schema == Database.foxySchema ? _foxySchema : schema,
      table: tableName,
      isBaseTable: _rowString(row, 'TABLE_TYPE') == 'BASE TABLE',
      column: ColumnInfo(
        name: columnName,
        label: _rowString(row, 'COLUMN_COMMENT'),
        type: _logicalType(_rowString(row, 'DATA_TYPE')),
        primaryKey: _rowString(row, 'COLUMN_KEY') == 'PRI',
      ),
    );
  }

  static String _rowString(Map<String, Object?> row, String key) {
    final value = row.entries
        .firstWhereOrNull(
          (entry) => entry.key.toUpperCase() == key.toUpperCase(),
        )
        ?.value;
    return value is String ? value : '';
  }

  static ColumnInfo _withSemantics(
    ColumnInfo column,
    ColumnSemantics? semantics,
  ) {
    if (semantics == null) return column;
    return ColumnInfo(
      name: column.name,
      label: column.label,
      type: column.type,
      primaryKey: column.primaryKey,
      semantics: semantics,
    );
  }
}

final class _CatalogColumn {
  final String schema;

  final String table;

  final bool isBaseTable;

  final ColumnInfo column;

  const _CatalogColumn({
    required this.schema,
    required this.table,
    required this.isBaseTable,
    required this.column,
  });
}
