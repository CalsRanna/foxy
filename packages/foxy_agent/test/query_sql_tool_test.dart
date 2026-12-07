import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_agent/src/tools/query_sql_tool.dart';
import 'package:test/test.dart';

void main() {
  group('query_sql', () {
    late _SqlSource source;
    late QuerySqlTool tool;

    setUp(() {
      source = _SqlSource();
      tool = QuerySqlTool(_catalog, source);
    });

    test('validates a join, conditions, grouping and a result alias', () async {
      const sql = '''SELECT v.entry, COUNT(DISTINCT i.entry) AS item_count,
       SUM(CASE WHEN i.BuyPrice > 0 THEN i.BuyPrice ELSE 0 END) AS cost
FROM npc_vendor v
LEFT JOIN item_template AS i ON v.item = i.entry
WHERE v.entry IN (10, 20) AND i.name LIKE 'O''Brien%'
GROUP BY v.entry HAVING COUNT(*) >= 1
ORDER BY item_count DESC LIMIT 10 OFFSET 2''';
      source.rows = [
        {'entry': 10, 'item_count': 2, 'cost': '3.50'},
      ];

      expect(await tool.call({'sql': '  $sql;\n'}), {
        'rows': source.rows,
        'truncated': false,
      });
      expect(
        source.executed.single,
        sql
            .replaceFirst('SELECT', 'SELECT /*+ MAX_EXECUTION_TIME(5000) */')
            .replaceFirst('LIMIT 10 OFFSET 2', 'LIMIT 11 OFFSET 2'),
      );
    });

    test('limits the SQL and reports when more rows exist', () async {
      source.rows = List.generate(51, (index) => {'entry': index});

      expect(
        await tool.call({
          'sql': 'SELECT entry FROM item_template ORDER BY entry',
        }),
        {'rows': hasLength(50), 'truncated': true},
      );
      expect(source.executed.single, endsWith('ORDER BY entry LIMIT 51'));
    });

    test('returns up to 200 rows and detects truncation with explicit LIMIT and OFFSET', () async {
      const select = 'SELECT entry FROM item_template ORDER BY entry';
      const clauses = ['LIMIT 200 OFFSET 250', 'LIMIT 250, 200'];

      source.rows = List.generate(200, (index) => {'entry': index + 250});
      for (final clause in clauses) {
        expect(await tool.call({'sql': '$select $clause'}), {
          'rows': source.rows,
          'truncated': false,
        });
        expect(
          source.executed.last,
          endsWith('ORDER BY entry LIMIT 201 OFFSET 250'),
        );
      }

      source.rows = List.generate(201, (index) => {'entry': index + 250});
      for (final clause in clauses) {
        expect(await tool.call({'sql': '$select $clause'}), {
          'rows': hasLength(200),
          'truncated': true,
        });
        expect(
          source.executed.last,
          endsWith('ORDER BY entry LIMIT 201 OFFSET 250'),
        );
      }

      source.rows = [
        {'entry': 1},
      ];
      expect(await tool.call({'sql': '$select LIMIT 0'}), {
        'rows': isEmpty,
        'truncated': true,
      });
      expect(source.executed.last, endsWith('ORDER BY entry LIMIT 1'));
    });

    test(
      'supports time, JSON, string, IF and GROUP_CONCAT functions',
      () async {
        const sql = '''SELECT i.entry,
       IF(i.BuyPrice > 0, LEFT(TRIM(i.name), 10), SUBSTRING(i.name, 1, 5)) AS label,
       CONCAT_WS(':', REPLACE(i.name, 'a', 'b'), RIGHT(i.name, 2)) AS summary,
       INSTR(i.name, 'x') AS pos1,
       LOCATE('x', i.name, 1) AS pos2,
       FROM_UNIXTIME(i.BuyPrice) AS ts,
       DATE_FORMAT(FROM_UNIXTIME(i.BuyPrice), '%Y-%m-%d') AS day_label,
       UNIX_TIMESTAMP() AS now_ts,
       JSON_UNQUOTE(JSON_EXTRACT(i.name, '\$.id')) AS json_id,
       JSON_LENGTH(i.name) AS json_len,
       JSON_TYPE(i.name) AS json_type,
       JSON_VALID(i.name) AS json_valid,
       JSON_CONTAINS(i.name, '1') AS json_has,
       GROUP_CONCAT(DISTINCT v.entry ORDER BY v.entry DESC SEPARATOR ', ') AS vendors
FROM item_template i
LEFT JOIN npc_vendor v ON v.item = i.entry
GROUP BY i.entry, i.name, i.BuyPrice
LIMIT 5''';

        expect(await tool.call({'sql': sql}), {
          'rows': isEmpty,
          'truncated': false,
        });
        expect(source.executed.single, endsWith('LIMIT 6'));
      },
    );

    test('validates columns and separator inside GROUP_CONCAT', () async {
      expect(
        await tool.call({
          'sql': 'SELECT GROUP_CONCAT(password ORDER BY id) FROM acore_auth.account',
        }),
        startsWith('SQL rejected:'),
      );
      expect(
        await tool.call({
          'sql': 'SELECT GROUP_CONCAT(username ORDER BY password) FROM acore_auth.account',
        }),
        startsWith('SQL rejected:'),
      );
      expect(
        await tool.call({
          'sql': 'SELECT GROUP_CONCAT(username SEPARATOR 123) FROM acore_auth.account',
        }),
        startsWith('SQL rejected:'),
      );
      expect(source.executed, isEmpty);
    });

    test(
      'supports UNION and UNION ALL with scoped aliases and ORDER BY',
      () async {
        const sql = '''SELECT 'item' AS source, a.entry
FROM item_template a
WHERE a.BuyPrice > 0
UNION ALL
SELECT 'vendor' AS source, a.entry
FROM npc_vendor a
UNION DISTINCT
SELECT 'account' AS source, a.id AS entry
FROM acore_auth.account a
ORDER BY source ASC, entry DESC
LIMIT 20 OFFSET 5''';
        source.rows = List.generate(
          21,
          (index) => {'source': 'item', 'entry': index},
        );

        expect(await tool.call({'sql': sql}), {
          'rows': hasLength(20),
          'truncated': true,
        });
        expect(
          source.executed.single,
          allOf(
            contains('UNION ALL'),
            contains('ORDER BY source ASC, entry DESC LIMIT 21 OFFSET 5'),
          ),
        );
      },
    );

    test('rejects invalid UNION queries', () async {
      const queries = [
        'SELECT entry FROM item_template UNION SELECT entry, name FROM item_template',
        'SELECT entry FROM item_template UNION ALL SELECT id FROM acore_auth.secret_digest',
        'SELECT entry FROM item_template UNION ALL SELECT password FROM acore_auth.account',
        'SELECT entry FROM item_template UNION ALL SELECT entry FROM npc_vendor ORDER BY BuyPrice',
        'SELECT a.entry FROM item_template a UNION ALL SELECT a.entry FROM npc_vendor a ORDER BY a.entry',
        'SELECT entry FROM item_template LIMIT 5 UNION ALL SELECT entry FROM npc_vendor',
      ];

      for (final sql in queries) {
        expect(
          await tool.call({'sql': sql}),
          startsWith('SQL rejected:'),
          reason: sql,
        );
      }
      expect(source.executed, isEmpty);
    });

    test('rejects an explicit page size over 200 before executing', () async {
      for (final clause in ['LIMIT 201', 'LIMIT 250, 201']) {
        expect(
          await tool.call({'sql': 'SELECT entry FROM item_template $clause'}),
          'SQL rejected: LIMIT must be at most 200.',
        );
      }
      expect(source.executed, isEmpty);
    });

    test('accepts a qualified table and quotes names literally', () async {
      expect(
        await tool.call({
          'sql': 'SELECT `a`.`username` FROM `acore_auth`.`account` AS `a` LIMIT 1',
        }),
        {'rows': isEmpty, 'truncated': false},
      );
      expect(source.executed.single, contains('`acore_auth`.`account`'));
    });

    test('requires distinct names for joined result columns', () async {
      const from = 'FROM npc_vendor v JOIN item_template i ON v.item = i.entry';
      expect(
        await tool.call({'sql': 'SELECT v.entry, i.entry $from'}),
        contains('Give the columns different AS aliases'),
      );
      expect(source.executed, isEmpty);

      expect(
        await tool.call({'sql': 'SELECT v.entry, i.entry AS item_entry $from'}),
        {'rows': isEmpty, 'truncated': false},
      );
      expect(source.executed, hasLength(1));
    });

    test('rejects noncatalog tables, columns and unqualified joins', () async {
      const queries = [
        'SELECT id FROM account',
        'SELECT id FROM acore_auth.secret_digest',
        'SELECT id FROM other_db.account',
        'SELECT password FROM acore_auth.account',
        'SELECT a.id FROM acore_auth.account a WHERE a.password IS NULL',
        'SELECT a.id FROM acore_auth.account a ORDER BY a.password',
        'SELECT a.id FROM acore_auth.account a GROUP BY a.password',
        'SELECT COUNT(*) FROM acore_auth.account HAVING MIN(password) > 0',
        'SELECT a.id AS password FROM acore_auth.account a GROUP BY password',
        'SELECT a.id FROM acore_auth.account a JOIN item_template i ON a.password = i.name',
        'SELECT entry FROM npc_vendor v JOIN item_template i ON v.item = i.entry',
      ];

      for (final sql in queries) {
        expect(
          await tool.call({'sql': sql}),
          startsWith('SQL rejected:'),
          reason: sql,
        );
      }
      expect(source.executed, isEmpty);
    });

    test('rejects SQL outside the single SELECT grammar', () async {
      const queries = [
        '',
        'UPDATE item_template SET BuyPrice = 1',
        'SELECT entry FROM item_template; SELECT entry FROM npc_vendor',
        'SELECT entry FROM item_template FOR UPDATE',
        'SELECT * FROM acore_auth.account',
        'SELECT a.* FROM acore_auth.account a',
        'SELECT entry FROM item_template LIMIT -1',
        'SELECT entry FROM item_template ORDER BY',
        'SELECT (SELECT entry FROM item_template) FROM npc_vendor',
        'SELECT entry FROM item_template /* comment */',
        'SELECT entry-- 1\nFROM item_template',
        'SELECT UNKNOWN_FUNCTION(entry) FROM item_template',
        'SELECT COUNT (*) FROM item_template',
        'SELECT "name" FROM item_template',
        r"SELECT name FROM item_template WHERE name = 'a\b'",
      ];

      for (final sql in queries) {
        expect(
          await tool.call({'sql': sql}),
          startsWith('SQL rejected:'),
          reason: sql,
        );
      }
      expect(source.executed, isEmpty);
    });

    test('supports non-recursive CTEs including chained references and column lists', () async {
      const sql = '''WITH vendor_counts AS (
  SELECT entry AS vendor_id, COUNT(*) AS item_count
  FROM npc_vendor
  GROUP BY entry
),
top_vendors (vid, cnt) AS (
  SELECT vendor_id, item_count
  FROM vendor_counts
  WHERE item_count >= 2
  ORDER BY item_count DESC
  LIMIT 10
)
SELECT t.vid, t.cnt, i.name
FROM top_vendors t
JOIN npc_vendor v ON v.entry = t.vid
JOIN item_template i ON i.entry = v.item
ORDER BY t.cnt DESC
LIMIT 5''';

      expect(await tool.call({'sql': sql}), {
        'rows': isEmpty,
        'truncated': false,
      });
      expect(
        source.executed.single,
        allOf(
          startsWith('WITH vendor_counts AS ('),
          contains(')\nSELECT /*+ MAX_EXECUTION_TIME(5000) */ t.vid'),
          endsWith('ORDER BY t.cnt DESC LIMIT 6'),
        ),
      );
    });

    test('supports derived tables in FROM and JOIN', () async {
      const sql = '''SELECT i.entry, i.name, vc.vendor_count
FROM item_template i
JOIN (
  SELECT item, COUNT(*) AS vendor_count
  FROM npc_vendor
  GROUP BY item
) AS vc ON vc.item = i.entry
WHERE vc.vendor_count > 1
ORDER BY vc.vendor_count DESC
LIMIT 10''';

      expect(await tool.call({'sql': sql}), {
        'rows': isEmpty,
        'truncated': false,
      });
      expect(
        source.executed.single,
        allOf(
          startsWith('SELECT /*+ MAX_EXECUTION_TIME(5000) */ i.entry'),
          contains('JOIN ('),
          endsWith('ORDER BY vc.vendor_count DESC LIMIT 11'),
        ),
      );
    });

    test('supports non-correlated IN and NOT IN subqueries', () async {
      const sql = '''SELECT entry, name
FROM item_template
WHERE entry IN (
  SELECT item FROM npc_vendor WHERE entry = 10
) AND entry NOT IN (
  SELECT item FROM npc_vendor WHERE entry = 20
)
ORDER BY entry
LIMIT 5''';

      expect(await tool.call({'sql': sql}), {
        'rows': isEmpty,
        'truncated': false,
      });
      expect(source.executed.single, endsWith('ORDER BY entry LIMIT 6'));
    });

    test('rejects invalid CTEs, derived tables and subqueries', () async {
      const queries = [
        // Recursive CTE
        'WITH RECURSIVE r AS (SELECT entry FROM item_template) SELECT entry FROM r',
        // Duplicate CTE name
        'WITH a AS (SELECT entry FROM item_template), A AS (SELECT entry FROM npc_vendor) SELECT entry FROM a',
        // Missing alias in CTE expression
        'WITH a AS (SELECT COUNT(*) FROM item_template) SELECT entry FROM a',
        // Mismatched CTE column list count
        'WITH a (x, y) AS (SELECT entry FROM item_template) SELECT x FROM a',
        // CTE accessing non-catalog column
        'WITH a AS (SELECT password FROM acore_auth.account) SELECT password FROM a',
        // Query accessing non-existent column on CTE
        'WITH a AS (SELECT entry FROM item_template) SELECT name FROM a',
        // Forward reference to later CTE
        'WITH a AS (SELECT entry FROM b), b AS (SELECT entry FROM item_template) SELECT entry FROM a',
        // Too many CTEs (> 5)
        'WITH c1 AS (SELECT entry FROM item_template), c2 AS (SELECT entry FROM item_template), c3 AS (SELECT entry FROM item_template), c4 AS (SELECT entry FROM item_template), c5 AS (SELECT entry FROM item_template), c6 AS (SELECT entry FROM item_template) SELECT entry FROM c6',
        // Derived table missing alias
        'SELECT entry FROM (SELECT entry FROM item_template)',
        // Derived table missing column alias on expression
        'SELECT entry FROM (SELECT COUNT(*) FROM item_template) t',
        // Derived table accessing non-catalog column
        'SELECT t.password FROM (SELECT password FROM acore_auth.account) t',
        // IN subquery returning multiple columns
        'SELECT entry FROM item_template WHERE entry IN (SELECT entry, item FROM npc_vendor)',
        // Correlated IN subquery referencing outer table alias
        'SELECT i.entry FROM item_template i WHERE i.entry IN (SELECT v.item FROM npc_vendor v WHERE v.entry = i.BuyPrice)',
        // Subquery nested deeper than maxSubqueryDepth (2)
        'SELECT entry FROM (SELECT entry FROM (SELECT entry FROM (SELECT entry FROM item_template) t3) t2) t1',
      ];

      for (final sql in queries) {
        expect(
          await tool.call({'sql': sql}),
          startsWith('SQL rejected:'),
          reason: sql,
        );
      }
      expect(source.executed, isEmpty);
    });
  });
}

const _catalog = TableCatalog([
  TableInfo(
    name: 'npc_vendor',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'item'),
    ],
  ),
  TableInfo(
    name: 'item_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
      ColumnInfo(name: 'BuyPrice'),
    ],
  ),
  TableInfo(
    name: 'account',
    database: 'acore_auth',
    columns: [
      ColumnInfo(name: 'id'),
      ColumnInfo(name: 'username'),
    ],
  ),
]);

final class _SqlSource implements ReadOnlyDataSource {
  final executed = <String>[];
  List<Map<String, Object?>> rows = [];

  @override
  Future<List<Map<String, Object?>>> querySql(ReadOnlySql sql) async {
    executed.add(sql.statement);
    return rows;
  }

  @override
  Future<Map<String, Object?>> serverTime() async => const {};
}
