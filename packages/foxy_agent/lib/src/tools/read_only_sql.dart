import 'package:foxy_agent/src/tools/table_catalog.dart';

/// A single MySQL SELECT validated against the agent's table and column catalog.
final class ReadOnlySql {
  static const defaultRows = 50;
  static const maxRows = 200;
  static const maxCtes = 5;
  static const maxSubqueryDepth = 2;

  final String statement;
  final int rowLimit;

  factory ReadOnlySql.parse(String sql, TableCatalog catalog) {
    if (sql.isEmpty || sql.length > 12000) {
      throw const FormatException('SQL must contain 1 to 12000 characters.');
    }
    return _SelectParser(sql, catalog).parse();
  }

  const ReadOnlySql._(this.statement, this.rowLimit);
}

final class _QueryScope {
  final tables = <String, TableInfo>{};
  final columns = <({String? qualifier, String name})>[];
  final aliases = <String>{};
}

final class _SelectParser {
  // Use the subset whose token boundaries do not depend on MySQL's SQL mode.
  static final _lexeme = RegExp(
    r"([ \t\r\n]+)|([a-zA-Z_][a-zA-Z_0-9]*)|(`(?:``|[^`\\\x00])*`)|"
    r"('(?:''|[^'\\\x00])*')|([0-9]+(?:\.[0-9]+)?)|"
    r'(<=>|<=|>=|<>|!=|[(),.;+*/%<>=&|^-])',
  );
  static final _integer = RegExp(r'^[0-9]+$');
  static const _functions = {
    'ABS',
    'AVG',
    'CEIL',
    'CHAR_LENGTH',
    'COALESCE',
    'CONCAT',
    'CONCAT_WS',
    'COUNT',
    'DATE',
    'DATE_FORMAT',
    'DATEDIFF',
    'DAY',
    'FLOOR',
    'FROM_UNIXTIME',
    'GROUP_CONCAT',
    'IF',
    'IFNULL',
    'INSTR',
    'JSON_CONTAINS',
    'JSON_EXTRACT',
    'JSON_LENGTH',
    'JSON_TYPE',
    'JSON_UNQUOTE',
    'JSON_VALID',
    'LEFT',
    'LENGTH',
    'LOCATE',
    'LOWER',
    'MAX',
    'MIN',
    'MONTH',
    'NULLIF',
    'REPLACE',
    'RIGHT',
    'ROUND',
    'SUBSTRING',
    'SUM',
    'TRIM',
    'UNIX_TIMESTAMP',
    'UPPER',
    'YEAR',
  };
  static const _literalWords = {'NULL', 'TRUE', 'FALSE'};
  static const _tableBoundaries = {
    'JOIN',
    'INNER',
    'LEFT',
    'RIGHT',
    'ON',
    'WHERE',
    'GROUP',
    'HAVING',
    'ORDER',
    'LIMIT',
    'UNION',
  };
  static const _orderBoundaries = {',', ';', ')', 'ASC', 'DESC', 'LIMIT'};
  static const _precedence = {
    'OR': 1,
    'AND': 2,
    '=': 3,
    '!=': 3,
    '<>': 3,
    '<=>': 3,
    '<': 3,
    '<=': 3,
    '>': 3,
    '>=': 3,
    'IS': 3,
    'IN': 3,
    'LIKE': 3,
    'BETWEEN': 3,
    '|': 4,
    '&': 5,
    '+': 6,
    '-': 6,
    '*': 7,
    '/': 7,
    '%': 7,
    '^': 8,
  };

  final String _sql;
  final TableCatalog _catalog;
  final List<_Token> _tokens;
  final _ctes = <String, TableInfo>{};
  var _scope = _QueryScope();
  var _index = 0;
  var _depth = 0;
  var _subqueryDepth = 0;

  _SelectParser(this._sql, this._catalog) : _tokens = _tokenize(_sql);

  _Token get _current => _tokens[_index];

  ReadOnlySql parse() {
    final firstTokenStart = _tokens.first.start;
    if (_take('WITH')) {
      _parseWithClause();
    }

    final main = _parseQuery(isTopLevel: true);
    _take(';');
    if (_current.kind != _TokenKind.end) {
      _fail('Only one SELECT with the supported clauses is allowed.');
    }

    final prefix = _sql.substring(firstTokenStart, main.select.end);
    final body = _sql.substring(main.select.end, main.limitStart).trim();
    final limit = main.offset == null
        ? 'LIMIT ${main.rowLimit + 1}'
        : 'LIMIT ${main.rowLimit + 1} OFFSET ${main.offset}';
    return ReadOnlySql._(
      '$prefix /*+ MAX_EXECUTION_TIME(5000) */ $body $limit',
      main.rowLimit,
    );
  }

  void _checkColumns() {
    for (final column in _scope.columns) {
      final qualifier = column.qualifier;
      final name = column.name;
      if (qualifier == null && _scope.tables.length != 1) {
        _fail('Qualify column "$name" with its table alias in a JOIN.');
      }
      final table = qualifier == null
          ? _scope.tables.values.single
          : _scope.tables[qualifier];
      if (table == null ||
          !table.columns.any(
            (column) => column.name.toLowerCase() == name.toLowerCase(),
          )) {
        final qualified = qualifier == null ? name : '$qualifier.$name';
        _fail('Column is outside the catalog: $qualified.');
      }
    }
  }

  void _columnOrFunction() {
    final token = _current;
    final name = _identifier();
    if (_current.syntax == '(') {
      if (!_functions.contains(token.syntax) || token.end != _current.start) {
        _fail('Unsupported function or spacing: $name.');
      }
      _index++;
      if (token.syntax == 'COUNT' && _take('*')) {
        // COUNT(*) takes no expression arguments.
      } else if (token.syntax == 'UNIX_TIMESTAMP' && _current.syntax == ')') {
        // UNIX_TIMESTAMP() accepts zero arguments.
      } else if (token.syntax == 'GROUP_CONCAT') {
        _take('DISTINCT');
        _expressions();
        if (_take('ORDER')) {
          _expect('BY');
          do {
            _expression();
            if (!_take('ASC')) _take('DESC');
          } while (_take(','));
        }
        if (_take('SEPARATOR')) {
          if (_current.kind != _TokenKind.string) {
            _fail('Expected a string literal after SEPARATOR.');
          }
          _index++;
        }
      } else {
        if ({'COUNT', 'SUM', 'AVG'}.contains(token.syntax)) _take('DISTINCT');
        _expressions();
      }
      _expect(')');
    } else if (_take('.')) {
      _scope.columns.add((qualifier: name, name: _identifier()));
    } else {
      _scope.columns.add((qualifier: null, name: name));
    }
  }

  _Token _expect(String syntax) {
    final token = _current;
    if (!_take(syntax)) _fail('Expected $syntax.');
    return token;
  }

  void _expression([int minimum = 1]) {
    if (++_depth > 48) _fail('SQL expressions are nested too deeply.');
    try {
      _operand();
      while (true) {
        final negated = _current.syntax == 'NOT';
        final operator = negated ? _tokens[_index + 1].syntax : _current.syntax;
        final precedence = _precedence[operator] ?? 0;
        if (precedence < minimum ||
            (negated && !{'IN', 'LIKE', 'BETWEEN'}.contains(operator))) {
          return;
        }
        _index += negated ? 2 : 1;
        switch (operator) {
          case 'IS':
            _take('NOT');
            if (!_literalWords.contains(_current.syntax)) {
              _fail('Expected NULL, TRUE, or FALSE after IS.');
            }
            _index++;
          case 'IN':
            _expect('(');
            if (_current.syntax == 'SELECT') {
              final subquery = _parseSubquery();
              if (subquery.projectionCount != 1) {
                _fail('IN subquery must return exactly one column.');
              }
            } else {
              _expressions();
            }
            _expect(')');
          case 'BETWEEN':
            _expression(precedence + 1);
            _expect('AND');
            _expression(precedence + 1);
          default:
            _expression(precedence + 1);
        }
      }
    } finally {
      _depth--;
    }
  }

  void _expressions() {
    do {
      _expression();
    } while (_take(','));
  }

  Never _fail(String message) => throw FormatException(message);

  String _identifier() {
    final token = _current;
    if (!token.isIdentifier) {
      _fail('Expected an explicit column, table, or alias.');
    }
    _index++;
    return token.identifier;
  }

  bool _isOrderBoundary(_Token token) =>
      token.kind == _TokenKind.end || _orderBoundaries.contains(token.syntax);

  bool _join() {
    if (_take('JOIN')) return true;
    if (_take('LEFT') || _take('RIGHT')) {
      _take('OUTER');
    } else if (!_take('INNER')) {
      return false;
    }
    _expect('JOIN');
    return true;
  }

  int _limitInteger() {
    final token = _current;
    final value =
        token.kind == _TokenKind.number && _integer.hasMatch(token.text)
        ? int.tryParse(token.text)
        : null;
    if (value == null || value < 0) {
      _fail('Expected a non-negative LIMIT or OFFSET integer.');
    }
    _index++;
    return value;
  }

  void _operand() {
    if (_take('NOT')) {
      _expression(3);
    } else if (_take('+') || _take('-')) {
      _expression(9);
    } else if (_take('(')) {
      _expression();
      _expect(')');
    } else if (_take('CASE')) {
      if (_current.syntax != 'WHEN') _expression();
      do {
        _expect('WHEN');
        _expression();
        _expect('THEN');
        _expression();
      } while (_current.syntax == 'WHEN');
      if (_take('ELSE')) _expression();
      _expect('END');
    } else if (_current.kind == _TokenKind.number ||
        _current.kind == _TokenKind.string ||
        _literalWords.contains(_current.syntax)) {
      _index++;
    } else {
      _columnOrFunction();
    }
  }

  ({
    _Token select,
    int projectionCount,
    List<String?> columnNames,
    int limitStart,
    int rowLimit,
    int? offset,
  })
  _parseQuery({required bool isTopLevel}) {
    final first = _selectBranch();
    var isUnion = false;
    while (_take('UNION')) {
      isUnion = true;
      if (!_take('ALL')) _take('DISTINCT');
      final branch = _selectBranch();
      if (branch.projectionCount != first.projectionCount) {
        _fail(
          'Every SELECT in a UNION must return the same number of columns.',
        );
      }
    }

    if (_take('ORDER')) {
      _expect('BY');
      if (isUnion) {
        do {
          if (!_current.isIdentifier ||
              !first.aliases.contains(_current.identifier.toLowerCase()) ||
              !_isOrderBoundary(_tokens[_index + 1])) {
            _fail(
              'UNION ORDER BY must reference an output column or AS alias '
              'from the first SELECT.',
            );
          }
          _index++;
          if (!_take('ASC')) _take('DESC');
        } while (_take(','));
      } else {
        _scope = _QueryScope()
          ..tables.addAll(first.tables)
          ..aliases.addAll(first.aliases);
        do {
          // MySQL gives SELECT aliases precedence for a bare ORDER BY name.
          if (_current.isIdentifier &&
              _scope.aliases.contains(_current.identifier.toLowerCase()) &&
              _isOrderBoundary(_tokens[_index + 1])) {
            _index++;
          } else {
            _expression();
          }
          if (!_take('ASC')) _take('DESC');
        } while (_take(','));
        _checkColumns();
      }
    }

    final limitStart = _current.start;
    var rowLimit = ReadOnlySql.defaultRows;
    int? offset;
    if (_take('LIMIT')) {
      final firstLimit = _limitInteger();
      if (_take(',')) {
        offset = firstLimit;
        rowLimit = _limitInteger();
      } else {
        rowLimit = firstLimit;
        if (_take('OFFSET')) {
          offset = _limitInteger();
        }
      }
      if (isTopLevel && rowLimit > ReadOnlySql.maxRows) {
        _fail('LIMIT must be at most ${ReadOnlySql.maxRows}.');
      }
    }

    return (
      select: first.select,
      projectionCount: first.projectionCount,
      columnNames: first.columnNames,
      limitStart: limitStart,
      rowLimit: rowLimit,
      offset: offset,
    );
  }

  ({int projectionCount, List<String?> columnNames}) _parseSubquery() {
    if (_subqueryDepth >= ReadOnlySql.maxSubqueryDepth) {
      _fail(
        'Subqueries and CTEs can be nested at most '
        '${ReadOnlySql.maxSubqueryDepth} levels deep.',
      );
    }
    final savedScope = _scope;
    _subqueryDepth++;
    try {
      final result = _parseQuery(isTopLevel: false);
      return (
        projectionCount: result.projectionCount,
        columnNames: result.columnNames,
      );
    } finally {
      _subqueryDepth--;
      _scope = savedScope;
    }
  }

  void _parseWithClause() {
    if (_take('RECURSIVE')) {
      _fail('Recursive CTEs are not allowed.');
    }
    do {
      if (_ctes.length >= ReadOnlySql.maxCtes) {
        _fail('At most ${ReadOnlySql.maxCtes} CTEs are allowed.');
      }
      final cteName = _identifier();
      final cteKey = cteName.toLowerCase();
      if (_ctes.containsKey(cteKey)) {
        _fail('Duplicate CTE name: $cteName.');
      }
      List<String>? explicitColumns;
      if (_take('(')) {
        explicitColumns = <String>[];
        final seen = <String>{};
        do {
          final columnName = _identifier();
          if (!seen.add(columnName.toLowerCase())) {
            _fail('Duplicate column name in CTE "$cteName": $columnName.');
          }
          explicitColumns.add(columnName);
        } while (_take(','));
        _expect(')');
      }
      _expect('AS');
      _expect('(');
      final body = _parseSubquery();
      _expect(')');

      final List<String> resolvedColumns;
      if (explicitColumns != null) {
        if (explicitColumns.length != body.projectionCount) {
          _fail(
            'CTE "$cteName" column count does not match its SELECT columns.',
          );
        }
        resolvedColumns = explicitColumns;
      } else {
        if (body.columnNames.any((name) => name == null)) {
          _fail(
            'Give every column in CTE "$cteName" an explicit AS alias '
            'or a CTE column list.',
          );
        }
        resolvedColumns = body.columnNames.cast<String>();
      }

      _ctes[cteKey] = TableInfo(
        name: cteName,
        columns: resolvedColumns.map((name) => ColumnInfo(name: name)).toList(),
      );
    } while (_take(','));
  }

  String? _projection() {
    final start = _index;
    _expression();
    final last = _tokens[_index - 1];
    final plainColumn =
        last.isIdentifier &&
        ((_index == start + 1 && !_literalWords.contains(last.syntax)) ||
            (_index == start + 3 && _tokens[start + 1].syntax == '.'));
    final name = _take('AS')
        ? _identifier()
        : (plainColumn ? last.identifier : null);
    if (name != null && !_scope.aliases.add(name.toLowerCase())) {
      _fail(
        'Duplicate output name: $name. Give the columns different AS aliases.',
      );
    }
    return name;
  }

  ({
    _Token select,
    int projectionCount,
    List<String?> columnNames,
    Set<String> aliases,
    Map<String, TableInfo> tables,
  })
  _selectBranch() {
    _scope = _QueryScope();
    final select = _expect('SELECT');
    _take('DISTINCT');
    final columnNames = <String?>[];
    do {
      columnNames.add(_projection());
    } while (_take(','));

    _expect('FROM');
    _table();
    while (_join()) {
      _table();
      _expect('ON');
      _expression();
    }
    if (_take('WHERE')) _expression();
    if (_take('GROUP')) {
      _expect('BY');
      _expressions();
    }
    if (_take('HAVING')) _expression();
    _checkColumns();
    return (
      select: select,
      projectionCount: columnNames.length,
      columnNames: columnNames,
      aliases: Set.of(_scope.aliases),
      tables: Map.of(_scope.tables),
    );
  }

  void _table() {
    if (_take('(')) {
      final subquery = _parseSubquery();
      _expect(')');
      if (subquery.columnNames.any((name) => name == null)) {
        _fail('Give every derived table column an explicit AS alias.');
      }
      final hasExplicitAs = _take('AS');
      if (!hasExplicitAs &&
          (!_current.isIdentifier ||
              _tableBoundaries.contains(_current.syntax))) {
        _fail('Derived tables must have an alias.');
      }
      final alias = _identifier();
      if (_scope.tables.containsKey(alias)) {
        _fail('Duplicate table alias: $alias.');
      }
      _scope.tables[alias] = TableInfo(
        name: alias,
        columns: subquery.columnNames
            .cast<String>()
            .map((name) => ColumnInfo(name: name))
            .toList(),
      );
      return;
    }

    var name = _identifier();
    var database = '';
    if (_take('.')) {
      database = name;
      name = _identifier();
    }
    // Unqualified names resolve against visible CTEs before the world schema.
    final TableInfo? table = database.isEmpty
        ? (_ctes[name.toLowerCase()] ??
              _catalog.tables
                  .where(
                    (table) => table.database.isEmpty && table.name == name,
                  )
                  .firstOrNull)
        : _catalog.tables
              .where(
                (table) => table.database == database && table.name == name,
              )
              .firstOrNull;
    if (table == null) {
      final qualified = database.isEmpty ? name : '$database.$name';
      _fail(
        'Table is outside the catalog: $qualified. Use its name from list_tables.',
      );
    }
    final alias =
        _take('AS') ||
            (_current.isIdentifier &&
                !_tableBoundaries.contains(_current.syntax))
        ? _identifier()
        : name;
    if (!table.isBaseTable) {
      _fail('Only catalog base tables are allowed in SQL.');
    }
    if (_scope.tables.containsKey(alias)) {
      _fail('Duplicate table alias: $alias.');
    }
    _scope.tables[alias] = table;
  }

  bool _take(String syntax) {
    if (_current.syntax != syntax) return false;
    _index++;
    return true;
  }

  static List<_Token> _tokenize(String sql) {
    final tokens = <_Token>[];
    var offset = 0;
    while (offset < sql.length) {
      final match = _lexeme.matchAsPrefix(sql, offset);
      if (match == null ||
          sql.startsWith('--', offset) ||
          sql.startsWith('/*', offset)) {
        throw FormatException(
          'Unsupported SQL token at character ${offset + 1}.',
        );
      }
      if (match[1] == null) {
        final kind = switch (match) {
          _ when match[2] != null => _TokenKind.word,
          _ when match[3] != null => _TokenKind.identifier,
          _ when match[4] != null => _TokenKind.string,
          _ when match[5] != null => _TokenKind.number,
          _ => _TokenKind.symbol,
        };
        tokens.add(_Token(kind, match[0]!, offset, match.end));
      }
      offset = match.end;
    }
    return [...tokens, _Token(_TokenKind.end, '', offset, offset)];
  }
}

final class _Token {
  final _TokenKind kind;
  final String text;
  final int start;
  final int end;

  const _Token(this.kind, this.text, this.start, this.end);

  String get identifier => kind == _TokenKind.identifier
      ? text.substring(1, text.length - 1).replaceAll('``', '`')
      : text;

  bool get isIdentifier =>
      kind == _TokenKind.word || kind == _TokenKind.identifier;

  String get syntax => switch (kind) {
    _TokenKind.word => text.toUpperCase(),
    _TokenKind.symbol => text,
    _ => '',
  };
}

enum _TokenKind { word, identifier, string, number, symbol, end }
