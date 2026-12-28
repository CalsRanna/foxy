import 'dart:math';

import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/use_case/write_entity_quest_relation_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Manages quest starter/ender relations viewed from a creature or gameobject.
class EntityQuestRelationViewModel
    with FieldControllerMixin, QueryVersionMixin {
  static const roleOptions = <int, String>{
    1: FoxyDefaults.metadataEntityQuestRelationOtherOrganiser,
    2: FoxyDefaults.metadataEntityQuestRelationDeliveryOfTasks,
    3: FoxyDefaults.metadataEntityQuestRelationReceivingAndDelivery,
  };

  final _creatureStarterRepo = GetIt.instance
      .get<CreatureQuestStarterRepository>();
  final _goStarterRepo = GetIt.instance.get<GameObjectQuestStarterRepository>();

  late final _writeRelation = GetIt.instance
      .get<WriteEntityQuestRelationUseCase>();

  final items = signal<List<EntityQuestRelation>>(const []);
  final loading = signal(false);
  final submitting = signal(false);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  @override
  final page = signal(1);

  late final pageItems = computed(
    () => items.value
        .skip((page.value - 1) * pageSize)
        .take(pageSize)
        .toList(growable: false),
  );

  late final questIdController = registerController(IntFieldController());
  late final roleController = registerController(
    EnumFieldController<int>(fallback: 3),
  );

  bool _isGameObject = false;
  int _entityId = 0;
  int _refreshToken = 0;

  int get total => items.value.length;

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> initSignals({
    required int entityId,
    required bool isGameObject,
  }) async {
    if (_entityId != entityId || _isGameObject != isGameObject) {
      _entityId = entityId;
      _isGameObject = isGameObject;
      items.value = const [];
      page.value = 1;
      markQueryVersion();
    }
    await refresh();
  }

  void paginate(int nextPage) {
    final lastPage = max(1, (total / pageSize).ceil());
    final target = nextPage.clamp(1, lastPage);
    if (target == page.value) return;
    page.value = target;
    markQueryVersion();
  }

  void prepareCreate() {
    questIdController.init(0);
    roleController.init(3);
  }

  Future<void> refresh() async {
    final token = ++_refreshToken;
    lastRefreshFailure = null;
    refreshError.value = null;
    if (_entityId <= 0) {
      loading.value = false;
      return;
    }
    loading.value = true;
    try {
      final rows = _isGameObject
          ? await _goStarterRepo.getQuestRelationsForGameObject(_entityId)
          : await _creatureStarterRepo.getQuestRelationsForCreature(_entityId);
      if (token != _refreshToken || isDisposed) return;
      items.value = rows;
      normalizePageAfterDelete(rows.length);
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      final failure = FoxyExceptions.describe(error);
      lastRefreshFailure = failure;
      refreshError.value = FoxyTexts.chinese.resolve(failure);
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }

  Future<void> removeRelation(EntityQuestRelation relation) => _write(
    questId: relation.questId,
    starter: relation.isStarter,
    ender: relation.isEnder,
    remove: true,
  );

  Future<void> storeRelation() async {
    final role = roleController.collect();
    await _write(
      questId: questIdController.collect(),
      starter: role == 1 || role == 3,
      ender: role == 2 || role == 3,
      remove: false,
    );
  }

  Future<void> _write({
    required int questId,
    required bool starter,
    required bool ender,
    required bool remove,
  }) async {
    if (submitting.value) throw BusyException('operation already in progress');
    final entityId = _entityId;
    final isGameObject = _isGameObject;
    submitting.value = true;
    try {
      await _writeRelation.execute(
        entityId: entityId,
        isGameObject: isGameObject,
        questId: questId,
        starter: starter,
        ender: ender,
        remove: remove,
      );
      if (!isDisposed &&
          entityId == _entityId &&
          isGameObject == _isGameObject) {
        await refresh();
      }
    } finally {
      if (!isDisposed) submitting.value = false;
    }
  }
}
