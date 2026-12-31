@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

import 'integration_mysql.dart';

/// Real-MySQL coverage of the app's own startup path:
/// `Database.instance.connect` → `MigrationRunner.run`
/// (see BootstrapApplicationUseCase).
///
/// Every migration only touches `foxy.*` or `information_schema`, so an empty
/// MySQL is enough — no AzerothCore `world` schema is required.
///
/// Run with `-j 1` because suites for the same build share one schema.
void main() {
  // Only `containsAll` is asserted on purpose: appending a migration must not
  // break this suite, but a migration that silently stops being applied must.
  const knownMigrations = [
    'migration_202604260000',
    'migration_202604260001',
    'migration_202604270000',
    'migration_202604280000',
    'migration_202605010000',
    'migration_202607190000',
    'migration_202608030000',
    'migration_202608090000',
    'migration_202608090001',
    'migration_202608090002',
    'migration_202612140000',
    'migration_202612220000',
    'migration_202612220001',
    'migration_202612220002',
    'migration_202612220003',
  ];

  setUpAll(() async {
    await connectIntegrationDatabase();
    await MigrationRunner(Database.instance.laconic).run();
  });

  tearDownAll(() => Database.instance.close());

  test('The running build owns its schema and preserves logical names in data', () async {
    const nightly = String.fromEnvironment('FOXY_CHANNEL') == 'nightly';
    const schema = nightly ? 'foxy_nightly' : 'foxy';
    final db = Database.instance.laconic;
    final rows = await db.select(
      'select table_name as name from information_schema.tables where table_schema = ?',
      [schema],
    );
    expect(
      rows.map((row) => row['name']),
      containsAll([
        'features',
        'migrations',
        'activity_log',
        'integrity_scans',
        'integrity_issues',
      ]),
    );
    await db.transaction(() async {
      await db.statement(
        'create temporary table $schema.channel_probe (id int, label varchar(64))',
      );
      try {
        await db.table('foxy.channel_probe').insert([
          {'id': 1, 'label': 'foxy.features'},
        ]);
        final row = (await db.select(
          "select p.label, 'foxy.activity_log' as literal_value from `foxy` . `channel_probe` p "
          "left join foxy.features o on o.id = p.id",
        )).single;
        expect(row['label'], 'foxy.features');
        expect(row['literal_value'], 'foxy.activity_log');
      } finally {
        await db.statement('drop temporary table $schema.channel_probe');
      }
    });
  });

  test(
    'Bootstrap creates the foxy database and all tables with utf8mb4',
    () async {
      final schemata = await Database.instance.laconic
          .table('information_schema.schemata')
          .select(['default_collation_name as collation'])
          .where('schema_name', Database.foxySchema)
          .get();
      expect(schemata, hasLength(1), reason: 'MigrationRunner 应已建库 foxy');
      expect(
        schemata.first.toMap()['collation'] as String,
        startsWith('utf8mb4'),
      );

      // The same scan _ensureUtf8mb4 performs: at steady state it must find
      // nothing, otherwise the app would ALTER tables on every startup.
      final legacyTables = await Database.instance.laconic
          .table('information_schema.tables')
          .select(['table_name', 'table_collation'])
          .where('table_schema', Database.foxySchema)
          .whereRaw('table_collation not like ?', ['utf8mb4%'])
          .get();
      expect(legacyTables, isEmpty, reason: '不应残留非 utf8mb4 表');
    },
  );

  test(
    'foxy.migrations retains historical versions without duplicates',
    () async {
      final applied = await _appliedMigrations();
      expect(applied, containsAll(knownMigrations));
      expect(applied.toSet(), hasLength(applied.length), reason: '同一迁移不应被记录两次');
    },
  );

  test('Rerunning preserves migration records and every feature row', () async {
    final migrationsBefore = await _appliedMigrations();
    final featuresBefore = await _featureRows();
    expect(featuresBefore, isNotEmpty);

    await MigrationRunner(Database.instance.laconic).run();

    expect(await _appliedMigrations(), migrationsBefore);
    expect(await _featureRows(), featuresBefore);
  });

  test('Legacy feature text columns are dropped', () async {
    final columns =
        (await Database.instance.laconic
                .table('information_schema.columns')
                .select(['column_name'])
                .where('table_schema', Database.foxySchema)
                .where('table_name', 'features')
                .pluck('column_name'))
            .cast<String>();
    expect(columns, containsAll(['router_menu', 'is_pinned', 'is_favorite']));
    expect(columns, isNot(contains('name')));
    expect(columns, isNot(contains('description')));
  });

  test(
    'A fresh database shows the registered modules with current defaults',
    () async {
      if (!allowDropFoxyDatabase) {
        // Deliberately not `skip:` — the documented local command uses
        // `--run-skipped`, which would override a skip and wipe the foxy schema
        // of a real instance.
        markTestSkipped('set FOXY_TEST_MYSQL_ALLOW_DROP=1 to drop foxy first');
        return;
      }

      await Database.instance.laconic.statement(
        'drop database if exists ${Database.foxySchema}',
      );
      await MigrationRunner(Database.instance.laconic).run();

      expect(await _appliedMigrations(), containsAll(knownMigrations));
      final features = await FeatureRepository().getFeatures();
      expect(
        features.map((feature) => feature.menu.name),
        unorderedEquals(FoxyFeatureCatalog.modules.keys),
      );
      for (final feature in features) {
        expect(
          feature.displayName(FoxyTexts.chinese),
          FoxyTexts.chinese.resolve(feature.menu.title),
          reason: feature.menu.name,
        );
        expect(
          feature.displayDescription(FoxyTexts.chinese),
          FoxyTexts.chinese.resolve(feature.menu.description),
          reason: feature.menu.name,
        );
      }
      final item = features.singleWhere(
        (f) => f.menu == RouterMenu.itemTemplate,
      );
      expect(item.isPinned, isTrue);
      expect(item.isFavorite, isTrue);
    },
  );

  test('Upgrade drops legacy feature text and saves preferences for an unseeded module', () async {
    if (!allowDropFoxyDatabase) {
      markTestSkipped(
        'set FOXY_TEST_MYSQL_ALLOW_DROP=1 to rebuild the test schema',
      );
      return;
    }
    final db = Database.instance.laconic;
    addTearDown(() async {
      await db.statement('drop database if exists ${Database.foxySchema}');
      await MigrationRunner(db).run();
    });

    // Reconstruct the previous schema with stored Chinese defaults, changed
    // preferences, and a retired menu in place of the new module.
    await db.statement(
      'alter table foxy.features '
      "add column name varchar(100) not null default '', "
      "add column description varchar(255) not null default ''",
    );
    await db.statement(
      'alter table foxy.features drop index features_router_menu_unique',
    );
    await db.statement(
      "delete from foxy.migrations where name in "
      "('migration_202612250000', 'migration_202612310000')",
    );
    await db.statement(
      "update foxy.features set name = '我的任务', is_pinned = 0, sort_order = -1 "
      "where router_menu = 'questTemplate'",
    );
    await db.statement(
      "update foxy.features set description = '自定义说明', is_favorite = 0 "
      "where router_menu = 'itemTemplate'",
    );
    await db.statement(
      "update foxy.features set router_menu = 'retired' where router_menu = 'spellGroup'",
    );
    await MigrationRunner(db).run();

    final rowsBefore = await _featureRows();
    for (final row in rowsBefore) {
      expect(row.containsKey('name'), isFalse);
      expect(row.containsKey('description'), isFalse);
    }
    expect(rowsBefore.map((row) => row['router_menu']), contains('retired'));

    final repository = FeatureRepository();
    final features = await repository.getFeatures();
    expect(
      features.map((f) => f.menu.name),
      unorderedEquals(FoxyFeatureCatalog.modules.keys),
    );
    final quest = features.first;
    expect(quest.menu, RouterMenu.questTemplate);
    expect(
      quest.displayName(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(RouterMenu.questTemplate.title),
    );
    expect(
      quest.displayDescription(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(RouterMenu.questTemplate.description),
    );
    expect(quest.isPinned, isFalse);
    expect(quest.isFavorite, isTrue);
    expect(quest.sortOrder, -1);
    final item = features.singleWhere((f) => f.menu == RouterMenu.itemTemplate);
    expect(
      item.displayName(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(RouterMenu.itemTemplate.title),
    );
    expect(
      item.displayDescription(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(RouterMenu.itemTemplate.description),
    );
    expect(item.isPinned, isTrue);
    expect(item.isFavorite, isFalse);
    const menu = RouterMenu.spellGroup;
    final added = features.singleWhere((f) => f.menu == menu);
    expect(
      added.displayName(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(menu.title),
    );
    expect(added.isPinned, isFalse);
    expect(added.isFavorite, isFalse);

    await Future.wait([
      repository.updatePinned(menu, true),
      repository.updateFavorite(menu, true),
    ]);
    final saved = await repository.getFeatures();
    expect(
      saved.map((f) => f.menu),
      orderedEquals(features.map((f) => f.menu)),
    );
    final savedFeature = saved.singleWhere((f) => f.menu == menu);
    expect(savedFeature.isPinned, isTrue);
    expect(savedFeature.isFavorite, isTrue);
    expect(
      savedFeature.displayName(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(menu.title),
    );
    expect(
      savedFeature.displayDescription(FoxyTexts.chinese),
      FoxyTexts.chinese.resolve(menu.description),
    );
    final row = (await _featureRows()).singleWhere(
      (row) => row['router_menu'] == menu.name,
    );
    expect(row.containsKey('name'), isFalse);
    expect(row.containsKey('description'), isFalse);
    expect(row['icon'], isEmpty);
  });
}

/// Applied migration names, sorted so repeated reads compare reliably
/// (migration names are timestamps, so lexical order is chronological order).
Future<List<String>> _appliedMigrations() async {
  final names =
      (await Database.instance.laconic.table('foxy.migrations').pluck('name'))
          .cast<String>()
          .toList();
  return names..sort();
}

Future<List<Map<String, dynamic>>> _featureRows() async {
  final rows = await Database.instance.laconic
      .table('foxy.features')
      .orderBy('id')
      .get();
  return rows.map((row) => row.toMap()).toList();
}
