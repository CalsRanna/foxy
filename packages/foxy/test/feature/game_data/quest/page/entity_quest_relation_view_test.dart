import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/entity/creature_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/entity_quest_relation_view.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/use_case/write_entity_quest_relation_use_case.dart';
import 'package:foxy/feature/game_data/quest/view_model/entity_quest_relation_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../contract/database_editing/recording_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  List<EntityQuestRelation> buildRelations(int count) =>
      Iterable<int>.generate(count, (index) => index + 1)
          .map(
            (id) => EntityQuestRelation(
              questId: id,
              questTitle: 'Quest $id',
              isStarter: true,
              isEnder: false,
            ),
          )
          .toList();

  for (final isGameObject in [false, true]) {
    final kind = isGameObject ? 'gameobject' : 'creature';
    testWidgets(
      'EntityQuestRelationView paginates 51 $kind relations, preserves page on detail return, and steps back when last page empties',
      (tester) async {
        tester.view.physicalSize = const Size(1600, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final creatureStarterRepo = _FakeCreatureStarterRepo();
        final creatureEnderRepo = _FakeCreatureEnderRepo();
        final goStarterRepo = _FakeGameObjectStarterRepo();
        final goEnderRepo = _FakeGameObjectEnderRepo();
        final routerFacade = _FakeRouterFacade();
        final bus = EventBus(sync: true);
        addTearDown(bus.destroy);

        if (isGameObject) {
          goStarterRepo.rows.addAll(buildRelations(51));
        } else {
          creatureStarterRepo.rows.addAll(buildRelations(51));
        }

        GetIt.instance
          ..registerSingleton<EventBus>(bus)
          ..registerSingleton<RouterFacade>(routerFacade)
          ..registerSingleton<CreatureQuestStarterRepository>(
            creatureStarterRepo,
          )
          ..registerSingleton(
            WriteEntityQuestRelationUseCase(
              transaction: DatabaseTransaction(Laconic(RecordingDriver())),
              activityLogService: ActivityLogService(
                ActivityLogRepository(),
                bus,
              ),
              creatureStarter: creatureStarterRepo,
              creatureEnder: creatureEnderRepo,
              goStarter: goStarterRepo,
              goEnder: goEnderRepo,
            ),
          )
          ..registerSingleton<GameObjectQuestStarterRepository>(goStarterRepo)
          ..registerFactory(EntityQuestRelationViewModel.new);

        final entityId = ValueNotifier<int>(197);
        addTearDown(entityId.dispose);

        await tester.pumpWidget(
          ShadApp(
            navigatorKey: FoxyRouter.router.navigatorKey,
            home: Scaffold(
              body: ValueListenableBuilder<int>(
                valueListenable: entityId,
                builder: (_, id, _) => EntityQuestRelationView(
                  entityId: id,
                  isGameObject: isGameObject,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Page 1 shows total 51 and first page rows; item 51 is on page 2.
        expect(find.text('共 51 条'), findsOneWidget);
        expect(find.text('Quest 1'), findsOneWidget);
        expect(find.text('Quest 51'), findsNothing);

        // Turn to page 2 and verify the 51st relation is rendered.
        await tester.tap(
          find.descendant(
            of: find.byType(FoxyPagination),
            matching: find.text('2'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Quest 51'), findsOneWidget);
        expect(find.text('Quest 1'), findsNothing);

        // Open Quest 51 via context menu edit and simulate popping back.
        await tester.tapAt(
          tester.getCenter(find.text('Quest 51')),
          buttons: kSecondaryMouseButton,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('编辑'));
        await tester.pumpAndSettle();
        expect(routerFacade.pushedRoutes, hasLength(1));
        expect(
          routerFacade.pushedRoutes.single,
          isA<QuestTemplateDetailRoute>(),
        );

        routerFacade.simulatePop();
        await tester.pumpAndSettle();
        expect(find.text('Quest 51'), findsOneWidget);
        expect(find.text('共 51 条'), findsOneWidget);

        // Deleting the sole row on page 2 steps back to page 1.
        await tester.tapAt(
          tester.getCenter(find.text('Quest 51')),
          buttons: kSecondaryMouseButton,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('删除'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ShadButton, '删除'));
        await tester.pumpAndSettle();

        expect(find.text('共 50 条'), findsOneWidget);
        expect(find.text('Quest 51'), findsNothing);
        expect(find.text('Quest 1'), findsOneWidget);

        // Restore 51st item, turn to page 2, then switch entity ID -> resets to page 1.
        final rows = isGameObject
            ? goStarterRepo.rows
            : creatureStarterRepo.rows;
        rows.add(buildRelations(51).last);
        routerFacade.simulatePop();
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(FoxyPagination),
            matching: find.text('2'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Quest 51'), findsOneWidget);

        entityId.value = 198;
        await tester.pumpAndSettle();
        expect(find.text('Quest 1'), findsOneWidget);
        expect(find.text('Quest 51'), findsNothing);
      },
    );
  }
}

class _FakeCreatureEnderRepo extends CreatureQuestEnderRepository {}

class _FakeCreatureStarterRepo extends CreatureQuestStarterRepository {
  final rows = <EntityQuestRelation>[];

  @override
  Future<void> destroyCreatureQuestStarter(CreatureQuestStarterKey key) async {
    rows.removeWhere((row) => row.questId == key.quest);
  }

  @override
  Future<List<EntityQuestRelation>> getQuestRelationsForCreature(
    int creatureId,
  ) async => List.of(rows);
}

class _FakeGameObjectEnderRepo extends GameObjectQuestEnderRepository {}

class _FakeGameObjectStarterRepo extends GameObjectQuestStarterRepository {
  final rows = <EntityQuestRelation>[];

  @override
  Future<void> destroyGameObjectQuestStarter(
    GameObjectQuestStarterKey key,
  ) async {
    rows.removeWhere((row) => row.questId == key.quest);
  }

  @override
  Future<List<EntityQuestRelation>> getQuestRelationsForGameObject(
    int gameObjectId,
  ) async => List.of(rows);
}

class _FakeRouterFacade extends RouterFacade {
  final pushedRoutes = <PageRouteInfo>[];
  VoidCallback? _lastOnPopped;

  @override
  void pushDetail({
    required PageRouteInfo route,
    required RouterMenu menu,
    VoidCallback? onPopped,
  }) {
    pushedRoutes.add(route);
    _lastOnPopped = onPopped;
  }

  void simulatePop() => _lastOnPopped?.call();
}
