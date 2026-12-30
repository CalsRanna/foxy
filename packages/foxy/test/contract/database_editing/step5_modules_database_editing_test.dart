import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_point_repository.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_creature_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_pool_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_quest_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_template_detail_page.dart';
import 'package:foxy/feature/game_data/world/repository/pool_creature_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_game_object_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_pool_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_quest_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('Faction, FactionTemplate, WaypointData, and Pool modules', () {
    test('WaypointDataPointEntity serializes waypoint_data columns and composite key', () {
      const entity = WaypointDataPointEntity(
        id: 170,
        point: 2,
        positionX: 73.26,
        positionY: -487.85,
        positionZ: 27.89,
        orientation: '',
        moveType: 1,
        actionChance: 100,
      );
      expect(entity.toJson().keys.toSet(), {
        'id',
        'point',
        'position_x',
        'position_y',
        'position_z',
        'orientation',
        'velocity',
        'delay',
        'smoothTransition',
        'move_type',
        'action',
        'action_chance',
        'wpguid',
      });

      final key = WaypointDataPointKey.fromEntity(entity);
      const brief = BriefWaypointDataPointEntity(id: 170, point: 2);
      expect(brief.key, key);
      expect(
        key,
        isNot(WaypointDataPointKey.fromEntity(entity.copyWith(point: 3))),
      );
    });

    test('WaypointDataPointRepository.prepareWriteJson preserves NULL orientation and validates floats', () {
      final repo = WaypointDataPointRepository();

      final nullPrepared = repo.prepareWriteJson({'orientation': null});
      expect(nullPrepared['`orientation`'], isNull);

      final blankPrepared = repo.prepareWriteJson({'orientation': '   '});
      expect(blankPrepared['`orientation`'], isNull);

      final numericPrepared = repo.prepareWriteJson({'orientation': '3.14'});
      expect(numericPrepared['`orientation`'], 3.14);

      expect(
        () => repo.prepareWriteJson({'orientation': 'not-a-number'}),
        throwsA(isA<ValidationException>()),
      );
    });

    test('Pool entities serialize expected SQL columns and composite keys', () {
      expect(const PoolTemplateEntity().toJson().keys.toSet(), {
        'entry',
        'max_limit',
        'description',
      });
      expect(const PoolCreatureEntity().toJson().keys.toSet(), {
        'guid',
        'pool_entry',
        'chance',
        'description',
      });
      expect(const PoolGameObjectEntity().toJson().keys.toSet(), {
        'guid',
        'pool_entry',
        'chance',
        'description',
      });
      expect(const PoolPoolEntity().toJson().keys.toSet(), {
        'pool_id',
        'mother_pool',
        'chance',
        'description',
      });
      expect(const PoolQuestEntity().toJson().keys.toSet(), {
        'entry',
        'pool_entry',
        'description',
      });

      const creatureBrief = BriefPoolCreatureEntity(guid: 10, poolEntry: 1);
      expect(creatureBrief.key, const PoolCreatureKey(guid: 10, poolEntry: 1));
      const goBrief = BriefPoolGameObjectEntity(guid: 20, poolEntry: 1);
      expect(goBrief.key, const PoolGameObjectKey(guid: 20, poolEntry: 1));
      const poolBrief = BriefPoolPoolEntity(poolId: 30, motherPool: 1);
      expect(poolBrief.key, const PoolPoolKey(poolId: 30, motherPool: 1));
      const questBrief = BriefPoolQuestEntity(entry: 40, poolEntry: 1);
      expect(questBrief.key, const PoolQuestKey(entry: 40, poolEntry: 1));
    });

    test(
      'Pool member repositories reject unsupported copies and invalid writes',
      () async {
        final creatureRepo = PoolCreatureRepository();
        final goRepo = PoolGameObjectRepository();
        final poolRepo = PoolPoolRepository();
        final questRepo = PoolQuestRepository();

        await expectLater(
          creatureRepo.copyPoolCreature(
            const PoolCreatureKey(guid: 1, poolEntry: 1),
          ),
          throwsA(isA<CopyNotSupportedException>()),
        );
        await expectLater(
          goRepo.copyPoolGameObject(
            const PoolGameObjectKey(guid: 1, poolEntry: 1),
          ),
          throwsA(isA<CopyNotSupportedException>()),
        );
        await expectLater(
          poolRepo.copyPoolPool(const PoolPoolKey(poolId: 2, motherPool: 1)),
          throwsA(isA<CopyNotSupportedException>()),
        );
        await expectLater(
          questRepo.copyPoolQuest(const PoolQuestKey(entry: 1, poolEntry: 1)),
          throwsA(isA<CopyNotSupportedException>()),
        );

        await expectLater(
          creatureRepo.storePoolCreature(
            const PoolCreatureEntity(guid: 1, poolEntry: 1, chance: -1),
          ),
          throwsA(isA<ValidationException>()),
        );
        await expectLater(
          goRepo.storePoolGameObject(
            const PoolGameObjectEntity(guid: 1, poolEntry: 1, chance: -0.5),
          ),
          throwsA(isA<ValidationException>()),
        );
        await expectLater(
          poolRepo.storePoolPool(
            const PoolPoolEntity(poolId: 5, motherPool: 5, chance: 10),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('PoolTemplateDetailPage disables member tabs until pool_template is saved', () {
      expect(PoolTemplateDetailPage.disabledTabIndexes(null, 5), const {
        1,
        2,
        3,
        4,
      });
      expect(PoolTemplateDetailPage.disabledTabIndexes(0, 5), const {
        1,
        2,
        3,
        4,
      });
      expect(PoolTemplateDetailPage.disabledTabIndexes(42, 5), isEmpty);
    });

    test('DbcFaction, DbcFactionTemplate, ActivityLogPresentation, and RouterMenu resolve cleanly', () {
      expect(const DbcFactionEntity(id: 72, nameLangZhCN: '暴风城').id, 72);
      expect(
        const BriefDbcFactionTemplateEntity(
          id: 11,
          faction: 72,
          factionNameZhCN: '暴风城',
        ).displayName,
        '暴风城',
      );

      expect(
        ActivityLogPresentation.tableDisplayName(
          'dbc_faction',
          texts: FoxyTexts.chinese,
        ),
        '阵营',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'dbc_faction_template',
          texts: FoxyTexts.chinese,
        ),
        '阵营模板',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'waypoint_data',
          texts: FoxyTexts.chinese,
        ),
        '路径点',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'pool_template',
          texts: FoxyTexts.chinese,
        ),
        '刷新池',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'pool_creature',
          texts: FoxyTexts.chinese,
        ),
        '刷新池生物成员',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'pool_gameobject',
          texts: FoxyTexts.chinese,
        ),
        '刷新池物体成员',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'pool_pool',
          texts: FoxyTexts.chinese,
        ),
        '刷新池子池成员',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'pool_quest',
          texts: FoxyTexts.chinese,
        ),
        '刷新池任务成员',
      );

      expect(FoxyTexts.chinese.resolve(RouterMenu.dbcFaction.title), '阵营');
      expect(
        FoxyTexts.chinese.resolve(RouterMenu.dbcFactionTemplate.title),
        '阵营模板',
      );
      expect(FoxyTexts.chinese.resolve(RouterMenu.waypointData.title), '路径点');
      expect(FoxyTexts.chinese.resolve(RouterMenu.poolTemplate.title), '刷新池');
    });
  });
}
