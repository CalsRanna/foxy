import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_requirement_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_requirement_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_template_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

import 'repository_contract.dart';
import 'row_key_expectations.dart';

void main() {
  const row = DungeonAccessRequirementEntity(
    dungeonAccessId: 18,
    requirementType: 2,
    requirementId: 30635,
  );
  test('requirement keys distinguish owner, target type and target ID', () {
    final key = DungeonAccessRequirementKey.fromEntity(row);
    expectRowKeyEquality(
      key,
      DungeonAccessRequirementKey.fromEntity,
      sameKeyRow: row.copyWith(priority: 0, leaderOnly: 1),
      differentKeyRows: [
        row.copyWith(dungeonAccessId: 17),
        row.copyWith(requirementType: 1),
        row.copyWith(requirementId: 30636),
      ],
    );
    expect(BriefDungeonAccessRequirementEntity.fromJson(row.toJson()).key, key);
  });
  testBriefPagination(
    queryPageTwo: (db) =>
        _Requirements(db).getBriefDungeonAccessRequirements(18, page: 2),
    verifyQuery: (query) => expect(query.bindings, [18, 50, 50]),
  );
  test(
    'invalid requirement keys and out-of-range values fail before writing',
    () async {
      final repo = DungeonAccessRequirementRepository();
      for (final invalid in [
        row.copyWith(dungeonAccessId: 0),
        row.copyWith(dungeonAccessId: 256),
        row.copyWith(requirementType: 3),
        row.copyWith(requirementId: 0),
        row.copyWith(requirementId: 0x100000000),
        row.copyWith(faction: 6),
        row.copyWith(priority: -1),
        row.copyWith(priority: 256),
        row.copyWith(leaderOnly: 2),
      ]) {
        await expectLater(
          repo.storeDungeonAccessRequirement(invalid),
          throwsA(isA<ValidationException>()),
        );
      }
    },
  );
  test('invalid limits fail before any template lookup', () async {
    final repo = DungeonAccessTemplateRepository();
    const template = DungeonAccessTemplateEntity(
      id: 18,
      mapId: 269,
      difficulty: 1,
      minLevel: 70,
    );
    for (final invalid in [
      template.copyWith(id: 256),
      template.copyWith(mapId: 0),
      template.copyWith(difficulty: 4),
      template.copyWith(minLevel: -1),
      template.copyWith(maxLevel: 69),
      template.copyWith(maxLevel: 256),
      template.copyWith(minAvgItemLevel: 65536),
    ]) {
      await expectLater(
        repo.storeDungeonAccessTemplate(invalid),
        throwsA(isA<ValidationException>()),
      );
    }
  });
}

class _Requirements extends DungeonAccessRequirementRepository {
  @override
  final Laconic laconic;

  _Requirements(this.laconic);
}
