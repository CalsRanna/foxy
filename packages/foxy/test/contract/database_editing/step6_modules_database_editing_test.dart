import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_creature_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_creature_quest_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_game_object_quest_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_pool_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_prerequisite_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_seasonal_quest_relation_entity.dart';
import 'package:foxy/feature/game_data/world/entity/holiday_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_detail_page.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_creature_quest_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_creature_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_game_object_quest_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_game_object_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_pool_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_prerequisite_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_seasonal_quest_relation_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('Holiday and GameEvent modules', () {
    test(
      'GameEventEntity serializes game_event columns and normalizes timestamps',
      () {
        expect(const GameEventEntity().toJson().keys.toSet(), {
          'eventEntry',
          'start_time',
          'end_time',
          'occurence',
          'length',
          'holiday',
          'holidayStage',
          'description',
          'world_event',
          'announce',
        });

        final repo = GameEventRepository();
        final emptyPrepared = repo.prepareWriteJson({
          'start_time': '   ',
          'end_time': null,
        });
        expect(emptyPrepared['`start_time`'], isNull);
        expect(emptyPrepared['`end_time`'], isNull);

        final parsedPrepared = repo.prepareWriteJson({
          'start_time': '2026-11-30T18:05:09.000',
          'end_time': DateTime(2026, 12, 7, 18, 0, 0),
        });
        expect(parsedPrepared['`start_time`'], '2026-11-30 18:05:09');
        expect(parsedPrepared['`end_time`'], '2026-12-07 18:00:00');

        expect(
          () => repo.prepareWriteJson({'start_time': 'invalid-date'}),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test(
      'GameEvent child entities serialize SQL columns and composite keys',
      () {
        expect(const GameEventCreatureEntity().toJson().keys.toSet(), {
          'eventEntry',
          'guid',
        });
        expect(
          const BriefGameEventCreatureEntity(eventEntry: -2, guid: 100).key,
          const GameEventCreatureKey(eventEntry: -2, guid: 100),
        );
        expect(const GameEventGameObjectEntity().toJson().keys.toSet(), {
          'eventEntry',
          'guid',
        });
        expect(const GameEventCreatureQuestEntity().toJson().keys.toSet(), {
          'eventEntry',
          'id',
          'quest',
        });
        expect(const GameEventGameObjectQuestEntity().toJson().keys.toSet(), {
          'eventEntry',
          'id',
          'quest',
        });
        expect(const GameEventNpcVendorEntity().toJson().keys.toSet(), {
          'eventEntry',
          'guid',
          'slot',
          'item',
          'maxcount',
          'incrtime',
          'ExtendedCost',
        });
        expect(const GameEventPoolEntity().toJson().keys.toSet(), {
          'eventEntry',
          'pool_entry',
        });
        expect(
          const GameEventSeasonalQuestRelationEntity().toJson().keys.toSet(),
          {'questId', 'eventEntry'},
        );
        expect(const GameEventPrerequisiteEntity().toJson().keys.toSet(), {
          'eventEntry',
          'prerequisite_event',
        });
      },
    );

    test('GameEvent child repositories reject unsupported copies and invalid writes', () async {
      final creatureRepo = GameEventCreatureRepository();
      final goRepo = GameEventGameObjectRepository();
      final creatureQuestRepo = GameEventCreatureQuestRepository();
      final goQuestRepo = GameEventGameObjectQuestRepository();
      final vendorRepo = GameEventNpcVendorRepository();
      final poolRepo = GameEventPoolRepository();
      final seasonalRepo = GameEventSeasonalQuestRelationRepository();
      final prereqRepo = GameEventPrerequisiteRepository();

      await expectLater(
        creatureRepo.copyGameEventCreature(
          const GameEventCreatureKey(eventEntry: 1, guid: 10),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        goRepo.copyGameEventGameObject(
          const GameEventGameObjectKey(eventEntry: 1, guid: 10),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        creatureQuestRepo.copyGameEventCreatureQuest(
          const GameEventCreatureQuestKey(eventEntry: 1, id: 1, quest: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        goQuestRepo.copyGameEventGameObjectQuest(
          const GameEventGameObjectQuestKey(eventEntry: 1, id: 1, quest: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        vendorRepo.copyGameEventNpcVendor(
          const GameEventNpcVendorKey(eventEntry: 1, guid: 1, item: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        poolRepo.copyGameEventPool(
          const GameEventPoolKey(eventEntry: 1, poolEntry: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        seasonalRepo.copyGameEventSeasonalQuestRelation(
          const GameEventSeasonalQuestRelationKey(questId: 1, eventEntry: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        prereqRepo.copyGameEventPrerequisite(
          const GameEventPrerequisiteKey(eventEntry: 1, prerequisiteEvent: 2),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );

      await expectLater(
        creatureRepo.storeGameEventCreature(
          const GameEventCreatureEntity(eventEntry: 0, guid: 10),
        ),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        goRepo.storeGameEventGameObject(
          const GameEventGameObjectEntity(eventEntry: 0, guid: 10),
        ),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        poolRepo.storeGameEventPool(
          const GameEventPoolEntity(eventEntry: 0, poolEntry: 10),
        ),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        prereqRepo.storeGameEventPrerequisite(
          const GameEventPrerequisiteEntity(
            eventEntry: 5,
            prerequisiteEvent: 5,
          ),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('GameEventDetailPage disables member tabs until event is saved', () {
      expect(GameEventDetailPage.disabledTabIndexes(null, 9), {
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
      });
      expect(GameEventDetailPage.disabledTabIndexes(12, 9), isEmpty);
    });

    test(
      'HolidayEntity, ActivityLogPresentation, and RouterMenu resolve cleanly',
      () {
        expect(
          const HolidayEntity(
            id: 341,
            textureFileName: 'Calendar_Midsummer',
          ).id,
          341,
        );

        expect(
          ActivityLogPresentation.tableDisplayName(
            'dbc_holidays',
            texts: FoxyTexts.chinese,
          ),
          '节日',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event',
            texts: FoxyTexts.chinese,
          ),
          '世界事件',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_creature',
            texts: FoxyTexts.chinese,
          ),
          '事件生物',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_gameobject',
            texts: FoxyTexts.chinese,
          ),
          '事件物体',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_creature_quest',
            texts: FoxyTexts.chinese,
          ),
          '事件生物任务',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_gameobject_quest',
            texts: FoxyTexts.chinese,
          ),
          '事件物体任务',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_npc_vendor',
            texts: FoxyTexts.chinese,
          ),
          '事件商品',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_pool',
            texts: FoxyTexts.chinese,
          ),
          '事件刷新池',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_seasonal_questrelation',
            texts: FoxyTexts.chinese,
          ),
          '事件季节任务',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_event_prerequisite',
            texts: FoxyTexts.chinese,
          ),
          '事件前置依赖',
        );

        expect(FoxyTexts.chinese.resolve(RouterMenu.holiday.title), '节日');
        expect(FoxyTexts.chinese.resolve(RouterMenu.gameEvent.title), '世界事件');
      },
    );
  });
}
