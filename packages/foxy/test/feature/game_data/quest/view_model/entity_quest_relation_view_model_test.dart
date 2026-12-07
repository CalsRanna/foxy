import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/quest/entity/creature_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/creature_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/view_model/entity_quest_relation_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeCreatureStarterRepo creatureStarterRepo;
  late _FakeCreatureEnderRepo creatureEnderRepo;
  late _FakeGameObjectStarterRepo goStarterRepo;
  late _FakeGameObjectEnderRepo goEnderRepo;
  late EntityQuestRelationViewModel viewModel;

  setUp(() {
    creatureStarterRepo = _FakeCreatureStarterRepo();
    creatureEnderRepo = _FakeCreatureEnderRepo();
    goStarterRepo = _FakeGameObjectStarterRepo();
    goEnderRepo = _FakeGameObjectEnderRepo();
    final eventBus = EventBus();
    addTearDown(eventBus.destroy);
    GetIt.instance
      ..registerSingleton<EventBus>(eventBus)
      ..registerSingleton<CreatureQuestStarterRepository>(creatureStarterRepo)
      ..registerSingleton<CreatureQuestEnderRepository>(creatureEnderRepo)
      ..registerSingleton<GameObjectQuestStarterRepository>(goStarterRepo)
      ..registerSingleton<GameObjectQuestEnderRepository>(goEnderRepo);
    viewModel = EntityQuestRelationViewModel();
    addTearDown(viewModel.dispose);
  });

  tearDown(() => GetIt.instance.reset());

  test('Stores and removes creature starter/ender quest relations', () async {
    await viewModel.initSignals(entityId: 197, isGameObject: false);
    expect(viewModel.items.value, isEmpty);

    viewModel.prepareCreate();
    viewModel.questIdController.init(783);
    viewModel.roleController.init(3);
    await viewModel.storeRelation();

    expect(creatureStarterRepo.stored, [
      const CreatureQuestStarterEntity(id: 197, quest: 783),
    ]);
    expect(creatureEnderRepo.stored, [
      const CreatureQuestEnderEntity(id: 197, quest: 783),
    ]);

    await viewModel.removeRelation(
      const EntityQuestRelation(
        questId: 783,
        questTitle: 'A Threat Within',
        isStarter: true,
        isEnder: true,
      ),
    );

    expect(creatureStarterRepo.destroyed, [
      const CreatureQuestStarterKey(id: 197, quest: 783),
    ]);
    expect(creatureEnderRepo.destroyed, [
      const CreatureQuestEnderKey(id: 197, quest: 783),
    ]);
  });

  test(
    'Stores starter-only and ender-only gameobject quest relations',
    () async {
      await viewModel.initSignals(entityId: 500, isGameObject: true);

      viewModel.prepareCreate();
      viewModel.questIdController.init(10);
      viewModel.roleController.init(1);
      await viewModel.storeRelation();

      expect(goStarterRepo.stored, [
        const GameObjectQuestStarterEntity(id: 500, quest: 10),
      ]);
      expect(goEnderRepo.stored, isEmpty);

      viewModel.prepareCreate();
      viewModel.questIdController.init(20);
      viewModel.roleController.init(2);
      await viewModel.storeRelation();

      expect(goEnderRepo.stored, [
        const GameObjectQuestEnderEntity(id: 500, quest: 20),
      ]);
    },
  );

  test('Rejects non-positive quest ID on storeRelation', () async {
    await viewModel.initSignals(entityId: 197, isGameObject: false);
    viewModel.prepareCreate();
    viewModel.questIdController.init(0);

    await expectLater(
      viewModel.storeRelation(),
      throwsA(isA<ValidationException>()),
    );
    expect(creatureStarterRepo.stored, isEmpty);
    expect(creatureEnderRepo.stored, isEmpty);
  });
}

class _FakeCreatureEnderRepo extends CreatureQuestEnderRepository {
  final stored = <CreatureQuestEnderEntity>[];
  final destroyed = <CreatureQuestEnderKey>[];

  @override
  Future<void> destroyCreatureQuestEnder(CreatureQuestEnderKey key) async {
    destroyed.add(key);
  }

  @override
  Future<CreatureQuestEnderKey> storeCreatureQuestEnder(
    CreatureQuestEnderEntity entity,
  ) async {
    stored.add(entity);
    return CreatureQuestEnderKey(id: entity.id, quest: entity.quest);
  }
}

class _FakeCreatureStarterRepo extends CreatureQuestStarterRepository {
  final stored = <CreatureQuestStarterEntity>[];
  final destroyed = <CreatureQuestStarterKey>[];

  @override
  Future<void> destroyCreatureQuestStarter(CreatureQuestStarterKey key) async {
    destroyed.add(key);
  }

  @override
  Future<List<EntityQuestRelation>> getQuestRelationsForCreature(
    int creatureId,
  ) async {
    return const [];
  }

  @override
  Future<CreatureQuestStarterKey> storeCreatureQuestStarter(
    CreatureQuestStarterEntity entity,
  ) async {
    stored.add(entity);
    return CreatureQuestStarterKey(id: entity.id, quest: entity.quest);
  }
}

class _FakeGameObjectEnderRepo extends GameObjectQuestEnderRepository {
  final stored = <GameObjectQuestEnderEntity>[];
  final destroyed = <GameObjectQuestEnderKey>[];

  @override
  Future<void> destroyGameObjectQuestEnder(GameObjectQuestEnderKey key) async {
    destroyed.add(key);
  }

  @override
  Future<GameObjectQuestEnderKey> storeGameObjectQuestEnder(
    GameObjectQuestEnderEntity entity,
  ) async {
    stored.add(entity);
    return GameObjectQuestEnderKey(id: entity.id, quest: entity.quest);
  }
}

class _FakeGameObjectStarterRepo extends GameObjectQuestStarterRepository {
  final stored = <GameObjectQuestStarterEntity>[];
  final destroyed = <GameObjectQuestStarterKey>[];

  @override
  Future<void> destroyGameObjectQuestStarter(
    GameObjectQuestStarterKey key,
  ) async {
    destroyed.add(key);
  }

  @override
  Future<List<EntityQuestRelation>> getQuestRelationsForGameObject(
    int gameObjectId,
  ) async {
    return const [];
  }

  @override
  Future<GameObjectQuestStarterKey> storeGameObjectQuestStarter(
    GameObjectQuestStarterEntity entity,
  ) async {
    stored.add(entity);
    return GameObjectQuestStarterKey(id: entity.id, quest: entity.quest);
  }
}
