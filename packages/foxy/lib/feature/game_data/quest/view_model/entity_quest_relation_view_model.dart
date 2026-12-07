import 'package:foxy/feature/game_data/quest/entity/creature_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/creature_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Manages quest starter/ender relations viewed from a creature or gameobject.
class EntityQuestRelationViewModel
    with FieldControllerMixin, QueryVersionMixin {
  static const roleOptions = <int, String>{1: '接取任务', 2: '交付任务', 3: '接取与交付'};

  final _creatureStarterRepo = GetIt.instance
      .get<CreatureQuestStarterRepository>();
  final _creatureEnderRepo = GetIt.instance.get<CreatureQuestEnderRepository>();
  final _goStarterRepo = GetIt.instance.get<GameObjectQuestStarterRepository>();
  final _goEnderRepo = GetIt.instance.get<GameObjectQuestEnderRepository>();

  final items = signal<List<EntityQuestRelation>>(const []);
  final loading = signal(false);
  final submitting = signal(false);
  final refreshError = signal<String?>(null);

  @override
  final page = signal(1);

  late final questIdController = registerController(IntFieldController());
  late final roleController = registerController(
    EnumFieldController<int>(fallback: 3),
  );

  bool _isGameObject = false;
  int _entityId = 0;
  int _refreshToken = 0;

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> initSignals({
    required int entityId,
    required bool isGameObject,
  }) async {
    _entityId = entityId;
    _isGameObject = isGameObject;
    await refresh();
  }

  void prepareCreate() {
    questIdController.init(0);
    roleController.init(3);
  }

  Future<void> refresh() async {
    if (_entityId <= 0) {
      items.value = const [];
      return;
    }
    final token = ++_refreshToken;
    loading.value = true;
    refreshError.value = null;
    try {
      final rows = _isGameObject
          ? await _goStarterRepo.getQuestRelationsForGameObject(_entityId)
          : await _creatureStarterRepo.getQuestRelationsForCreature(_entityId);
      if (token != _refreshToken || isDisposed) return;
      items.value = rows;
      markQueryVersion();
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      refreshError.value = FoxyExceptions.message(error);
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }

  Future<void> removeRelation(EntityQuestRelation relation) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        try {
          if (_isGameObject) {
            if (relation.isStarter) {
              await _goStarterRepo.destroyGameObjectQuestStarter(
                GameObjectQuestStarterKey(
                  id: _entityId,
                  quest: relation.questId,
                ),
              );
            }
            if (relation.isEnder) {
              await _goEnderRepo.destroyGameObjectQuestEnder(
                GameObjectQuestEnderKey(id: _entityId, quest: relation.questId),
              );
            }
          } else {
            if (relation.isStarter) {
              await _creatureStarterRepo.destroyCreatureQuestStarter(
                CreatureQuestStarterKey(id: _entityId, quest: relation.questId),
              );
            }
            if (relation.isEnder) {
              await _creatureEnderRepo.destroyCreatureQuestEnder(
                CreatureQuestEnderKey(id: _entityId, quest: relation.questId),
              );
            }
          }
          await refresh();
        } finally {
          submitting.value = false;
        }
      });

  Future<void> storeRelation() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final questId = questIdController.collect();
    if (questId <= 0) {
      throw const ValidationException('quest ID must be positive');
    }
    final role = roleController.collect();
    final addStarter = role == 1 || role == 3;
    final addEnder = role == 2 || role == 3;
    submitting.value = true;
    try {
      if (_isGameObject) {
        if (addStarter) {
          await _goStarterRepo.storeGameObjectQuestStarter(
            GameObjectQuestStarterEntity(id: _entityId, quest: questId),
          );
        }
        if (addEnder) {
          await _goEnderRepo.storeGameObjectQuestEnder(
            GameObjectQuestEnderEntity(id: _entityId, quest: questId),
          );
        }
      } else {
        if (addStarter) {
          await _creatureStarterRepo.storeCreatureQuestStarter(
            CreatureQuestStarterEntity(id: _entityId, quest: questId),
          );
        }
        if (addEnder) {
          await _creatureEnderRepo.storeCreatureQuestEnder(
            CreatureQuestEnderEntity(id: _entityId, quest: questId),
          );
        }
      }
      await refresh();
    } finally {
      submitting.value = false;
    }
  });
}
