import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';

void main() {
  group('GlobalEntitySearchUseCase', () {
    test('enforces minimum query threshold rules', () {
      expect(GlobalEntitySearchUseCase.shouldSearch(''), isFalse);
      expect(GlobalEntitySearchUseCase.shouldSearch('   '), isFalse);
      expect(GlobalEntitySearchUseCase.shouldSearch('0'), isFalse);
      expect(GlobalEntitySearchUseCase.shouldSearch('-5'), isFalse);
      expect(GlobalEntitySearchUseCase.shouldSearch('1'), isTrue);
      expect(GlobalEntitySearchUseCase.shouldSearch('19019'), isTrue);
      expect(GlobalEntitySearchUseCase.shouldSearch('a'), isFalse);
      expect(GlobalEntitySearchUseCase.shouldSearch('fi'), isTrue);
      expect(GlobalEntitySearchUseCase.shouldSearch('火'), isTrue);
    });

    test(
      'searches all four entity types by ID without LIKE fallback',
      () async {
        final queries = <String>[];
        final useCase = GlobalEntitySearchUseCase.custom(
          loadCatalog: () async => _fullCatalog,
          query: (sql, [params = const []]) async {
            queries.add(sql);
            if (sql.contains('`item_template`')) {
              return [
                {'id': 19019, 'name': 'Thunderfury', 'localizedName': '雷霆之怒'},
              ];
            }
            if (sql.contains('`foxy`.`dbc_spell`')) {
              return [
                {'id': 19019, 'name': 'Test Spell', 'localizedName': '测试法术'},
              ];
            }
            return const [];
          },
        );

        final hits = (await useCase.searchPage('19019')).matches;

        expect(queries, hasLength(4));
        expect(queries.every((sql) => !sql.contains('LIKE')), isTrue);
        expect(hits, hasLength(2));
        expect(hits[0].type, 'item');
        expect(hits[0].table, 'item_template');
        expect(hits[0].id, 19019);
        expect(hits[0].displayName, '雷霆之怒');
        expect(hits[1].type, 'spell');
        expect(hits[1].table, 'foxy.dbc_spell');
        expect(hits[1].displayName, '测试法术');
      },
    );

    test('an unknown ID never triggers a name search in Quick Jump', () async {
      final queries = <String>[];
      final useCase = GlobalEntitySearchUseCase.custom(
        loadCatalog: () async => _fullCatalog,
        query: (sql, [params = const []]) async {
          queries.add(sql);
          return const [];
        },
      );

      final page = await useCase.searchPage('999999');
      expect(page.matches, isEmpty);
      expect(queries, isNotEmpty);
      expect(queries.any((sql) => sql.contains('LIKE')), isFalse);
    });

    test(
      'uses locale-only filtering for non-ASCII keywords and skips missing DBC',
      () async {
        final executed = <({String sql, List<Object?> params})>[];
        final useCase = GlobalEntitySearchUseCase.custom(
          loadCatalog: () async => _catalogWithoutSpell,
          query: (sql, [params = const []]) async {
            executed.add((sql: sql, params: params));
            if (sql.contains('`item_template_locale`')) {
              return [
                {'id': 19019, 'name': 'Thunderfury', 'localizedName': '雷霆之怒'},
              ];
            }
            return const [];
          },
        );

        final hits = (await useCase.searchPage('雷霆')).matches;

        expect(executed, hasLength(3));
        expect(
          executed.every(
            (entry) =>
                entry.sql.contains('INNER JOIN') &&
                !entry.sql.contains(' OR ') &&
                entry.sql.contains('LIMIT 21'),
          ),
          isTrue,
        );
        expect(executed.first.params, ['zhCN', '%雷霆%', '雷霆', '雷霆%']);
        expect(hits, hasLength(1));
        expect(hits.single.id, 19019);
      },
    );

    test('ranks exact spell matches ahead of partial item matches and includes spell subtext', () async {
      final useCase = GlobalEntitySearchUseCase.custom(
        loadCatalog: () async => _fullCatalog,
        query: (sql, [params = const []]) async {
          if (sql.contains('`item_template_locale`')) {
            return [
              {
                'id': 42739,
                'name': 'Glyph of Fireball',
                'localizedName': '火球术雕文',
              },
              {
                'id': 17682,
                'name': 'Book of Fireball',
                'localizedName': '秘典：火球术',
              },
            ];
          }
          if (sql.contains('`foxy`.`dbc_spell`')) {
            return [
              {
                'id': 133,
                'name': 'Fireball',
                'localizedName': '火球术',
                'subtext': 'Rank 1',
                'localizedSubtext': '等级 1',
              },
            ];
          }
          return const [];
        },
      );

      final hits = (await useCase.searchPage('火球术')).matches;

      expect(hits, hasLength(3));
      expect(hits[0].type, 'spell');
      expect(hits[0].id, 133);
      expect(hits[0].displayName, '火球术');
      expect(hits[0].subtext, '等级 1');
      expect(hits[1].displayName, '火球术雕文');
      expect(hits[2].displayName, '秘典：火球术');
    });

    test('searches both base and localized names for ASCII queries', () async {
      final executed = <({String sql, List<Object?> params})>[];
      final useCase = GlobalEntitySearchUseCase.custom(
        loadCatalog: () async => _fullCatalog,
        query: (sql, [params = const []]) async {
          executed.add((sql: sql, params: params));
          if (sql.contains('`foxy`.`dbc_spell`')) {
            return [
              {'id': 133, 'name': 'Fireball', 'localizedName': '火球术'},
            ];
          }
          return const [];
        },
      );

      final hits = (await useCase.searchPage('Fireball')).matches;

      expect(executed, hasLength(4));
      final spellQuery = executed.firstWhere(
        (entry) => entry.sql.contains('`foxy`.`dbc_spell`'),
      );
      expect(
        spellQuery.sql,
        contains('`Name_lang_enUS` LIKE ? OR t.`Name_lang_zhCN` LIKE ?'),
      );
      expect(spellQuery.params, [
        '%Fireball%',
        '%Fireball%',
        'Fireball',
        'Fireball',
        'Fireball%',
        'Fireball%',
      ]);
      expect(hits.single.id, 133);
      expect(hits.single.displayName, '火球术');
    });

    test('caches TableCatalog across searches and reloads after resetCache or failure', () async {
      var loads = 0;
      var failNext = true;
      final useCase = GlobalEntitySearchUseCase.custom(
        loadCatalog: () async {
          loads++;
          if (failNext) {
            failNext = false;
            throw StateError('not connected');
          }
          return _fullCatalog;
        },
        query: (sql, [params = const []]) async => const [],
      );

      await expectLater(useCase.searchPage('133'), throwsA(isA<StateError>()));
      expect(loads, 1);

      await useCase.searchPage('133');
      await useCase.searchPage('134');
      expect(loads, 2);

      useCase.resetCache();
      await useCase.searchPage('135');
      expect(loads, 3);
    });

    test(
      'reports hasMoreTypes and supports offset pagination in searchPage',
      () async {
        final executed = <String>[];
        final useCase = GlobalEntitySearchUseCase.custom(
          loadCatalog: () async => _fullCatalog,
          query: (sql, [params = const []]) async {
            executed.add(sql);
            if (sql.contains('`foxy`.`dbc_spell`')) {
              if (sql.contains('OFFSET 2')) {
                return [
                  {'id': 145, 'name': 'Fireball', 'localizedName': '火球术'},
                ];
              }
              return [
                {'id': 133, 'name': 'Fireball', 'localizedName': '火球术'},
                {'id': 143, 'name': 'Fireball', 'localizedName': '火球术'},
                {'id': 145, 'name': 'Fireball', 'localizedName': '火球术'},
              ];
            }
            return const [];
          },
        );

        final firstPage = await useCase.searchPage('火球术', limitPerType: 2);
        expect(firstPage.matches.map((m) => m.id), [133, 143]);
        expect(firstPage.hasMoreTypes, {'spell'});

        final secondPage = await useCase.searchPage(
          '火球术',
          types: const ['spell'],
          limitPerType: 2,
          offsetByType: const {'spell': 2},
        );
        expect(secondPage.matches.map((m) => m.id), [145]);
        expect(secondPage.hasMoreTypes, isEmpty);
        expect(executed.last, contains('LIMIT 3 OFFSET 2'));
      },
    );
  });
}

final _catalogWithoutSpell = TableCatalog([
  _table('item_template', ['entry', 'name']),
  _table('item_template_locale', ['ID', 'locale', 'Name']),
  _table('creature_template', ['entry', 'name']),
  _table('creature_template_locale', ['entry', 'locale', 'Name']),
  _table('quest_template', ['ID', 'LogTitle']),
  _table('quest_template_locale', ['ID', 'locale', 'Title']),
]);

final _fullCatalog = TableCatalog([
  ..._catalogWithoutSpell.tables,
  _table('dbc_spell', [
    'ID',
    'Name_lang_enUS',
    'Name_lang_zhCN',
    'NameSubtext_lang_enUS',
    'NameSubtext_lang_zhCN',
  ], database: 'foxy'),
]);

TableInfo _table(String name, List<String> columns, {String database = ''}) {
  return TableInfo(
    database: database,
    name: name,
    columns: [for (final column in columns) ColumnInfo(name: column)],
  );
}
