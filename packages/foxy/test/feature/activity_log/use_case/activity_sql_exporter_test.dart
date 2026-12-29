import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  group('ActivitySqlExporter', () {
    test(
      'Replays logs in chronological order for insert, update, and delete',
      () async {
        final laterDelete = ActivityLogEntity(
          id: 12,
          module: 'game_tele',
          actionType: ActivityActionType.delete,
          entityName: 'TestSpot',
          createdAt: DateTime.utc(2026, 11, 30, 12, 2),
          details: const ActivityLogDetails([
            ActivityRowChange(
              table: 'game_tele',
              beforeKey: {'id': 9001},
              afterKey: null,
            ),
          ]),
        );
        final earlierCreate = ActivityLogEntity(
          id: 10,
          module: 'game_tele',
          actionType: ActivityActionType.create,
          entityName: 'TestSpot',
          createdAt: DateTime.utc(2026, 11, 30, 12, 0),
          details: const ActivityLogDetails([
            ActivityRowChange(
              table: 'game_tele',
              beforeKey: null,
              afterKey: {'id': 9001},
              afterRow: {'id': 9001, 'name': 'Init', 'map': 0},
            ),
          ]),
        );
        final middleUpdate = ActivityLogEntity(
          id: 11,
          module: 'game_tele',
          actionType: ActivityActionType.update,
          entityName: 'TestSpot',
          createdAt: DateTime.utc(2026, 11, 30, 12, 1),
          details: const ActivityLogDetails([
            ActivityRowChange(
              table: 'game_tele',
              beforeKey: {'id': 9001},
              afterKey: {'id': 9001},
              changes: {
                'name': ActivityFieldChange('Old', "O'Brien\nLine2"),
                'map': ActivityFieldChange(0, 1),
              },
            ),
          ]),
        );

        final result = await ActivitySqlExporter.export([
          laterDelete,
          middleUpdate,
          earlierCreate,
        ], exportedAt: DateTime.utc(2026, 11, 30, 13, 0));

        expect(result.statementCount, 4);
        expect(result.sql, contains("VALUES (9001, 'Init', 0)"));
        expect(result.skippedCount, 0);
        final insertPos = result.sql.indexOf('INSERT INTO `game_tele`');
        final updatePos = result.sql.indexOf('UPDATE `game_tele`');
        final deletePos = result.sql.lastIndexOf('DELETE FROM `game_tele`');
        expect(insertPos, greaterThan(-1));
        expect(updatePos, greaterThan(insertPos));
        expect(deletePos, greaterThan(updatePos));
        expect(
          result.sql,
          contains(
            "UPDATE `game_tele` SET `name` = 'O\\'Brien\\nLine2', `map` = 1 "
            'WHERE `id` = 9001;',
          ),
        );
      },
    );

    test('Exclude DBC option omits foxy.dbc_* rows and non-idempotent omits pre-delete', () async {
      final dbcLog = ActivityLogEntity(
        id: 1,
        module: 'dbc_spell',
        actionType: ActivityActionType.update,
        entityName: 'Fireball',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'foxy.dbc_spell',
            beforeKey: {'ID': 133},
            afterKey: {'ID': 133},
            changes: {'CastingTimeIndex': ActivityFieldChange(1, 2)},
          ),
        ]),
      );
      final worldLog = ActivityLogEntity(
        id: 2,
        module: 'disables',
        actionType: ActivityActionType.create,
        entityName: 'Disable 133',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'disables',
            beforeKey: null,
            afterKey: {'sourceType': 0, 'entry': 133},
            afterRow: {'sourceType': 0, 'entry': 133, 'flags': 8},
          ),
        ]),
      );

      final result = await ActivitySqlExporter.export(
        [dbcLog, worldLog],
        options: const ActivitySqlExportOptions(
          excludeDbc: true,
          idempotent: false,
        ),
      );

      expect(result.statementCount, 1);
      expect(result.sql, isNot(contains('dbc_spell')));
      expect(result.sql, isNot(contains('DELETE FROM `disables`')));
      expect(
        result.sql,
        contains(
          'INSERT INTO `disables` (`sourceType`, `entry`, `flags`) '
          'VALUES (0, 133, 8);',
        ),
      );
    });

    test('Legacy inserts without a snapshot never export live data', () async {
      final log = ActivityLogEntity(
        id: 3,
        module: 'game_tele',
        actionType: ActivityActionType.create,
        entityName: 'Gone',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: null,
            afterKey: {'id': 404},
          ),
        ]),
      );

      final result = await ActivitySqlExporter.export([log]);

      expect(result.statementCount, 0);
      expect(result.skippedCount, 1);
      expect(result.warnings, hasLength(1));
      expect(result.sql, contains('缺少新增时的快照'));
      final english = await ActivitySqlExporter.export([
        log,
      ], options: ActivitySqlExportOptions(texts: FoxyTexts.english));
      expect(
        english.warnings.single,
        contains('The original snapshot is missing.'),
      );
      final custom = LanguageEdition.community('en-US', {
        'activity.yaml': 'activitySqlExporter:\n  skippedMissingSnapshot: |\n    {table}\n    {keyDesc}\n    second line',
      }).texts;
      final localized = await ActivitySqlExporter.export([
        log,
      ], options: ActivitySqlExportOptions(texts: custom));
      expect(localized.warnings.single, contains('\nsecond line'));
      expect(localized.sql, contains('second line'));
      expect(localized.sql, isNot(contains('\nsecond line')));
      expect(result.sql, isNot(contains('DELETE FROM')));
    });

    test('Rejects unsafe SQL identifiers', () {
      expect(
        () => ActivitySqlExporter.quoteTable('game_tele; drop table users'),
        throwsA(isA<ValidationException>()),
      );
      expect(
        () => ActivitySqlExporter.quoteColumn('bad col'),
        throwsA(isA<ValidationException>()),
      );
    });
  });
}
