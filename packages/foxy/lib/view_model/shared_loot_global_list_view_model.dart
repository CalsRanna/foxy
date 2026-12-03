import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/creature_loot_template_entity.dart';
import 'package:foxy/entity/game_object_loot_template_entity.dart';
import 'package:foxy/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/entity/skinning_loot_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/model/shared_loot_kind.dart';
import 'package:foxy/repository/creature_loot_template_repository.dart';
import 'package:foxy/repository/game_object_loot_template_repository.dart';
import 'package:foxy/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/repository/skinning_loot_template_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Shared global lookup & in-place editor ViewModel for the 4 shared loot
/// tables (`creature`, `pickpocketing`, `skinning`, `gameobject`).
class SharedLootGlobalListViewModel
    with FieldControllerMixin, QueryVersionMixin {
  final SharedLootKind kind;

  final _creatureRepo = GetIt.instance.get<CreatureLootTemplateRepository>();
  final _pickpocketRepo = GetIt.instance
      .get<PickpocketingLootTemplateRepository>();
  final _skinningRepo = GetIt.instance.get<SkinningLootTemplateRepository>();
  final _gameObjectRepo = GetIt.instance
      .get<GameObjectLootTemplateRepository>();

  final items = signal<List<SharedLootBriefRow>>(const []);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final refreshError = signal<String?>(null);

  @override
  final page = signal(1);

  late final filterEntryController = registerController(
    StringFieldController(),
  );
  late final filterNameController = registerController(StringFieldController());

  late final entryController = registerController(IntFieldController());
  late final itemController = registerController(IntFieldController());
  late final referenceController = registerController(IntFieldController());
  late final chanceController = registerController(DoubleFieldController());
  late final questRequiredController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final lootModeController = registerController(FlagFieldController());
  late final groupIdController = registerController(IntFieldController());
  late final minCountController = registerController(IntFieldController());
  late final maxCountController = registerController(IntFieldController());
  late final commentController = registerController(StringFieldController());

  Object? _editingKey;
  int _refreshToken = 0;

  SharedLootGlobalListViewModel({required this.kind});

  Future<void> copy(SharedLootBriefRow row) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        try {
          switch (kind) {
            case SharedLootKind.creature:
              await _creatureRepo.copyCreatureLootTemplate(
                CreatureLootTemplateKey(
                  entry: row.entry,
                  item: row.item,
                  reference: row.reference,
                  groupId: row.groupId,
                ),
              );
            case SharedLootKind.pickpocketing:
              await _pickpocketRepo.copyPickpocketingLootTemplate(
                PickpocketingLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.skinning:
              await _skinningRepo.copySkinningLootTemplate(
                SkinningLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.gameObject:
              await _gameObjectRepo.copyGameObjectLootTemplate(
                GameObjectLootTemplateKey(entry: row.entry, item: row.item),
              );
          }
          _logActivity(ActivityActionType.copy, '${row.entry}:${row.item}');
          await _refresh();
        } finally {
          submitting.value = false;
        }
      });

  void create() {
    _editingKey = null;
    _applyFields(
      entry: 0,
      item: 0,
      reference: 0,
      chance: 100,
      questRequired: false,
      lootMode: 1,
      groupId: 0,
      minCount: 1,
      maxCount: 1,
      comment: '',
    );
  }

  Future<void> destroy(SharedLootBriefRow row) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        try {
          switch (kind) {
            case SharedLootKind.creature:
              await _creatureRepo.destroyCreatureLootTemplate(
                CreatureLootTemplateKey(
                  entry: row.entry,
                  item: row.item,
                  reference: row.reference,
                  groupId: row.groupId,
                ),
              );
            case SharedLootKind.pickpocketing:
              await _pickpocketRepo.destroyPickpocketingLootTemplate(
                PickpocketingLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.skinning:
              await _skinningRepo.destroySkinningLootTemplate(
                SkinningLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.gameObject:
              await _gameObjectRepo.destroyGameObjectLootTemplate(
                GameObjectLootTemplateKey(entry: row.entry, item: row.item),
              );
          }
          _logActivity(ActivityActionType.delete, '${row.entry}:${row.item}');
          normalizePageAfterDelete(total.value - 1);
          await _refresh();
        } finally {
          submitting.value = false;
        }
      });

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> edit(SharedLootBriefRow row) async {
    switch (kind) {
      case SharedLootKind.creature:
        final key = CreatureLootTemplateKey(
          entry: row.entry,
          item: row.item,
          reference: row.reference,
          groupId: row.groupId,
        );
        final record = await _creatureRepo.getCreatureLootTemplate(key);
        if (record == null) throw RecordNotFoundException('record not found');
        _editingKey = key;
        _applyFields(
          entry: record.entry,
          item: record.item,
          reference: record.reference,
          chance: record.chance,
          questRequired: record.questRequired,
          lootMode: record.lootMode,
          groupId: record.groupId,
          minCount: record.minCount,
          maxCount: record.maxCount,
          comment: record.comment,
        );
      case SharedLootKind.pickpocketing:
        final key = PickpocketingLootTemplateKey(
          entry: row.entry,
          item: row.item,
        );
        final record = await _pickpocketRepo.getPickpocketingLootTemplate(key);
        if (record == null) throw RecordNotFoundException('record not found');
        _editingKey = key;
        _applyFields(
          entry: record.entry,
          item: record.item,
          reference: record.reference,
          chance: record.chance,
          questRequired: record.questRequired,
          lootMode: record.lootMode,
          groupId: record.groupId,
          minCount: record.minCount,
          maxCount: record.maxCount,
          comment: record.comment,
        );
      case SharedLootKind.skinning:
        final key = SkinningLootTemplateKey(entry: row.entry, item: row.item);
        final record = await _skinningRepo.getSkinningLootTemplate(key);
        if (record == null) throw RecordNotFoundException('record not found');
        _editingKey = key;
        _applyFields(
          entry: record.entry,
          item: record.item,
          reference: record.reference,
          chance: record.chance,
          questRequired: record.questRequired,
          lootMode: record.lootMode,
          groupId: record.groupId,
          minCount: record.minCount,
          maxCount: record.maxCount,
          comment: record.comment,
        );
      case SharedLootKind.gameObject:
        final key = GameObjectLootTemplateKey(entry: row.entry, item: row.item);
        final record = await _gameObjectRepo.getGameObjectLootTemplate(key);
        if (record == null) throw RecordNotFoundException('record not found');
        _editingKey = key;
        _applyFields(
          entry: record.entry,
          item: record.item,
          reference: record.reference,
          chance: record.chance,
          questRequired: record.questRequired,
          lootMode: record.lootMode,
          groupId: record.groupId,
          minCount: record.minCount,
          maxCount: record.maxCount,
          comment: record.comment,
        );
    }
  }

  Future<void> initSignals() => _refresh();

  Future<void> paginate(int nextPage) async {
    page.value = nextPage;
    markQueryVersion();
    await _refresh();
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final entry = entryController.collect();
    final item = itemController.collect();
    final reference = referenceController.collect();
    final chance = chanceController.collect();
    final questRequired = questRequiredController.collect() != 0;
    final lootMode = lootModeController.collect();
    final groupId = groupIdController.collect();
    final minCount = minCountController.collect();
    final maxCount = maxCountController.collect();
    final comment = commentController.collect();
    final originalKey = _editingKey;
    final action = originalKey == null
        ? ActivityActionType.create
        : ActivityActionType.update;

    submitting.value = true;
    try {
      switch (kind) {
        case SharedLootKind.creature:
          final entity = CreatureLootTemplateEntity(
            entry: entry,
            item: item,
            reference: reference,
            chance: chance,
            questRequired: questRequired,
            lootMode: lootMode,
            groupId: groupId,
            minCount: minCount,
            maxCount: maxCount,
            comment: comment,
          );
          if (originalKey == null) {
            await _creatureRepo.storeCreatureLootTemplate(entity);
          } else {
            await _creatureRepo.updateCreatureLootTemplate(
              originalKey as CreatureLootTemplateKey,
              entity,
            );
          }
          _editingKey = CreatureLootTemplateKey.fromEntity(entity);
        case SharedLootKind.pickpocketing:
          final entity = PickpocketingLootTemplateEntity(
            entry: entry,
            item: item,
            reference: reference,
            chance: chance,
            questRequired: questRequired,
            lootMode: lootMode,
            groupId: groupId,
            minCount: minCount,
            maxCount: maxCount,
            comment: comment,
          );
          if (originalKey == null) {
            await _pickpocketRepo.storePickpocketingLootTemplate(entity);
          } else {
            await _pickpocketRepo.updatePickpocketingLootTemplate(
              originalKey as PickpocketingLootTemplateKey,
              entity,
            );
          }
          _editingKey = PickpocketingLootTemplateKey.fromEntity(entity);
        case SharedLootKind.skinning:
          final entity = SkinningLootTemplateEntity(
            entry: entry,
            item: item,
            reference: reference,
            chance: chance,
            questRequired: questRequired,
            lootMode: lootMode,
            groupId: groupId,
            minCount: minCount,
            maxCount: maxCount,
            comment: comment,
          );
          if (originalKey == null) {
            await _skinningRepo.storeSkinningLootTemplate(entity);
          } else {
            await _skinningRepo.updateSkinningLootTemplate(
              originalKey as SkinningLootTemplateKey,
              entity,
            );
          }
          _editingKey = SkinningLootTemplateKey.fromEntity(entity);
        case SharedLootKind.gameObject:
          final entity = GameObjectLootTemplateEntity(
            entry: entry,
            item: item,
            reference: reference,
            chance: chance,
            questRequired: questRequired,
            lootMode: lootMode,
            groupId: groupId,
            minCount: minCount,
            maxCount: maxCount,
            comment: comment,
          );
          if (originalKey == null) {
            await _gameObjectRepo.storeGameObjectLootTemplate(entity);
          } else {
            await _gameObjectRepo.updateGameObjectLootTemplate(
              originalKey as GameObjectLootTemplateKey,
              entity,
            );
          }
          _editingKey = GameObjectLootTemplateKey.fromEntity(entity);
      }
      _logActivity(action, '$entry:$item');
      await _refresh();
    } finally {
      submitting.value = false;
    }
  });

  Future<void> reset() async {
    filterEntryController.init('');
    filterNameController.init('');
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  Future<void> search() async {
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  void _applyFields({
    required int entry,
    required int item,
    required int reference,
    required double chance,
    required bool questRequired,
    required int lootMode,
    required int groupId,
    required int minCount,
    required int maxCount,
    required String comment,
  }) {
    entryController.init(entry);
    itemController.init(item);
    referenceController.init(reference);
    chanceController.init(chance);
    questRequiredController.init(questRequired ? 1 : 0);
    lootModeController.init(lootMode);
    groupIdController.init(groupId);
    minCountController.init(minCount);
    maxCountController.init(maxCount);
    commentController.init(comment);
  }

  void _logActivity(ActivityActionType action, String entityName) {
    try {
      EntityWrittenEvent.publish(
        GetIt.instance.get<EventBus>(),
        ActivityLogEntity(
          module: kind.module,
          actionType: action,
          entityName: entityName,
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {}
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    loading.value = true;
    refreshError.value = null;
    final entry = filterEntryController.collect().trim();
    final name = filterNameController.collect().trim();
    try {
      final int count;
      final List<SharedLootBriefRow> rows;
      switch (kind) {
        case SharedLootKind.creature:
          final filter = CreatureLootTemplateFilter(entry: entry, name: name);
          count = await _creatureRepo.countLootTemplateRows(filter: filter);
          final list = await _creatureRepo.getBriefLootTemplateRows(
            filter: filter,
            page: page.value,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
        case SharedLootKind.pickpocketing:
          final filter = PickpocketingLootTemplateFilter(
            entry: entry,
            name: name,
          );
          count = await _pickpocketRepo.countLootTemplateRows(filter: filter);
          final list = await _pickpocketRepo.getBriefLootTemplateRows(
            filter: filter,
            page: page.value,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
        case SharedLootKind.skinning:
          final filter = SkinningLootTemplateFilter(entry: entry, name: name);
          count = await _skinningRepo.countLootTemplateRows(filter: filter);
          final list = await _skinningRepo.getBriefLootTemplateRows(
            filter: filter,
            page: page.value,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
        case SharedLootKind.gameObject:
          final filter = GameObjectLootTemplateFilter(entry: entry, name: name);
          count = await _gameObjectRepo.countLootTemplateRows(filter: filter);
          final list = await _gameObjectRepo.getBriefLootTemplateRows(
            filter: filter,
            page: page.value,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
      }
      if (token != _refreshToken || isDisposed) return;
      total.value = count;
      items.value = rows;
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      refreshError.value = FoxyExceptions.message(error);
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
