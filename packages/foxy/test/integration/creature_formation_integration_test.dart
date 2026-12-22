@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy/feature/game_data/creature/use_case/edit_creature_formation_use_case.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_formation_linked_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  final repository = CreatureFormationRepository();
  final bus = EventBus();
  final edits = EditCreatureFormationUseCase(
    repository,
    const DatabaseTransaction(),
  );
  const leader = CreatureFormationEntity(leaderGuid: 80, memberGuid: 80);
  const member = CreatureFormationEntity(
    leaderGuid: 80,
    memberGuid: 81,
    dist: 4.25,
    angle: 90.5,
    groupAI: 515,
    point1: 4,
    point2: 8,
  );
  const other = CreatureFormationEntity(leaderGuid: 83, memberGuid: 83);

  setUpAll(() async {
    await connectIntegrationWorldDatabase([
      'CREATE TABLE creature (guid INT UNSIGNED PRIMARY KEY, id INT UNSIGNED, map INT)',
      'INSERT INTO creature VALUES (80,42,1),(81,42,1),(82,42,1),(83,43,0)',
      '''CREATE TABLE creature_formations (
        leaderGUID INT UNSIGNED NOT NULL, memberGUID INT UNSIGNED PRIMARY KEY,
        dist FLOAT NOT NULL, angle FLOAT NOT NULL, groupAI INT UNSIGNED NOT NULL,
        point_1 SMALLINT UNSIGNED NOT NULL, point_2 SMALLINT UNSIGNED NOT NULL
      )''',
    ], schema: '${integrationWorldMysqlConfig().database}_formations');
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(repository)
      ..registerSingleton(edits);
    addTearDown(() async {
      bus.destroy();
      await GetIt.instance.reset();
      await Database.instance.laconic.statement(
        'DROP TABLE creature_formations, creature',
      );
      await Database.instance.close();
    });
  });

  setUp(() async {
    await Database.instance.laconic.statement(
      'DELETE FROM creature_formations',
    );
    await edits.save(leader);
    await edits.save(other);
  });

  test(
    'members resolve the whole team and the picker returns only leaders',
    () async {
      await edits.save(member);
      expect(await repository.formationFor(81), [leader, member]);
      expect(await repository.formationFor(80), [leader, member]);
      expect(await repository.formationFor(82), isEmpty);
      expect(await repository.countLeaders(0, 42), 1);
      expect(await repository.countLeaders(81, 0), 0);
      final leaders = await repository.getLeaders(80, 42, 1);
      expect(leaders.single.guid, 80);
      expect(leaders.single.mapId, 1);
    },
  );

  test('a duplicate is not renumbered or moved and GUID replacement uses the old key', () async {
    await edits.save(member);
    await expectLater(
      edits.save(member.copyWith(leaderGuid: 83)),
      throwsA(
        isA<FormationMemberConflictException>().having(
          (error) => error.leaderGuid,
          'owner',
          80,
        ),
      ),
    );
    expect(await repository.formationFor(82), isEmpty);
    expect(await repository.formationFor(83), [other]);
    final replacement = member.copyWith(memberGuid: 82);
    await edits.save(replacement, originalGuid: 81);
    expect(await repository.formationFor(81), isEmpty);
    expect(await repository.formationFor(82), [leader, replacement]);
    await expectLater(
      edits.remove(member),
      throwsA(isA<RecordNotFoundException>()),
    );
    await edits.remove(replacement);
    expect(await repository.formationFor(80), [leader]);
  });

  test('editing a member preserves unknown behavior bits on clear', () async {
    await edits.save(member.copyWith(groupAI: 0x240));
    final editor = CreatureFormationLinkedListViewModel();
    addTearDown(editor.dispose);
    await editor.initSignals(81);
    final row = editor.members.value.last;
    editor.prepare(row);
    editor.groupAIController.init(0);
    await editor.persist(row, editing: true);
    expect((await repository.getCreatureFormation(81))!.groupAI, 0x40);
  });

  test('disband rolls back earlier deletes if a later member cannot be removed', () async {
    await edits.save(member);
    final db = Database.instance.laconic;
    await db.statement(
      "CREATE TRIGGER fail_member BEFORE DELETE ON creature_formations "
      "FOR EACH ROW BEGIN IF OLD.memberGUID = 81 THEN "
      "SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'test failure'; END IF; END",
    );
    addTearDown(() async => db.statement('DROP TRIGGER fail_member'));
    await expectLater(edits.disband(80), throwsA(isA<Exception>()));
    expect(await repository.formationFor(81), [leader, member]);
  });

  test(
    'disband affects only the selected formation and leaves all spawns intact',
    () async {
      await edits.save(member);
      final editor = CreatureFormationLinkedListViewModel();
      addTearDown(editor.dispose);
      await editor.initSignals(81);
      final event = bus.on<EntityWrittenEvent>().first;
      await editor.disband(editor.members.value.first);
      expect((await event).log.details!.rows, hasLength(2));
      expect(editor.members.value, isEmpty);
      expect(await repository.formationFor(80), isEmpty);
      expect(await repository.formationFor(81), isEmpty);
      expect(await repository.formationFor(83), [other]);
      expect(
        await Database.instance.laconic.select('SELECT guid FROM creature'),
        hasLength(4),
      );
    },
  );

  test(
    'missing spawns and non-leaders cannot be used to create membership',
    () async {
      for (final invalid in [
        member.copyWith(memberGuid: 99),
        member.copyWith(leaderGuid: 82),
      ]) {
        await expectLater(
          edits.save(invalid),
          throwsA(isA<RecordNotFoundException>()),
        );
      }
      for (final invalid in [
        member.copyWith(dist: -1),
        member.copyWith(angle: -1),
        member.copyWith(point2: 65536),
      ]) {
        await expectLater(
          edits.save(invalid),
          throwsA(isA<ValidationException>()),
        );
      }
      expect(await repository.formationFor(81), isEmpty);
    },
  );

  test(
    'a missing leader row can be inspected from either spawn without writes',
    () async {
      await edits.save(member);
      await Database.instance.laconic.statement(
        'DELETE FROM creature_formations WHERE memberGUID = 80',
      );
      expect(await repository.formationFor(80), [member]);
      expect(await repository.formationFor(81), [member]);
      expect(await repository.getCreatureFormation(80), isNull);
      await edits.save(leader);
      expect(await repository.formationFor(81), [leader, member]);
    },
  );
}
