import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Shared detail ViewModel for the 4 standalone `*_loot_template` detail pages
/// (`creature`, `pickpocketing`, `skinning`, `gameobject`).
class SharedLootDetailViewModel with FieldControllerMixin {
  final SharedLootKind kind;

  final _creatureRepo = GetIt.instance.get<CreatureLootTemplateRepository>();
  final _pickpocketRepo = GetIt.instance
      .get<PickpocketingLootTemplateRepository>();
  final _skinningRepo = GetIt.instance.get<SkinningLootTemplateRepository>();
  final _gameObjectRepo = GetIt.instance
      .get<GameObjectLootTemplateRepository>();

  final persistedKey = signal<Object?>(null);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<String?>(null);
  final hasReference = signal(false);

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

  SharedLootDetailViewModel({required this.kind}) {
    referenceController.addListener(_syncReferenceState);
  }

  /// Formatted `#a:b` (or `#a:b:c:d` for creature loot) badge key, or null
  /// while creating a new record.
  String? get recordKey {
    final key = persistedKey.value;
    if (key == null) return null;
    return switch (key) {
      CreatureLootTemplateKey() =>
        '#${key.entry}:${key.item}:${key.reference}:${key.groupId}',
      PickpocketingLootTemplateKey() => '#${key.entry}:${key.item}',
      SkinningLootTemplateKey() => '#${key.entry}:${key.item}',
      GameObjectLootTemplateKey() => '#${key.entry}:${key.item}',
      _ => null,
    };
  }

  void dispose() {
    referenceController.removeListener(_syncReferenceState);
    disposeControllers();
  }

  Future<void> initSignals({Object? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        if (isDisposed) return;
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
        persistedKey.value = null;
        return;
      }

      switch (kind) {
        case SharedLootKind.creature:
          final typedKey = key as CreatureLootTemplateKey;
          final record = await _creatureRepo.getCreatureLootTemplate(typedKey);
          if (record == null) throw RecordNotFoundException('record not found');
          if (isDisposed) return;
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
          persistedKey.value = typedKey;
        case SharedLootKind.pickpocketing:
          final typedKey = key as PickpocketingLootTemplateKey;
          final record = await _pickpocketRepo.getPickpocketingLootTemplate(
            typedKey,
          );
          if (record == null) throw RecordNotFoundException('record not found');
          if (isDisposed) return;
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
          persistedKey.value = typedKey;
        case SharedLootKind.skinning:
          final typedKey = key as SkinningLootTemplateKey;
          final record = await _skinningRepo.getSkinningLootTemplate(typedKey);
          if (record == null) throw RecordNotFoundException('record not found');
          if (isDisposed) return;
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
          persistedKey.value = typedKey;
        case SharedLootKind.gameObject:
          final typedKey = key as GameObjectLootTemplateKey;
          final record = await _gameObjectRepo.getGameObjectLootTemplate(
            typedKey,
          );
          if (record == null) throw RecordNotFoundException('record not found');
          if (isDisposed) return;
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
          persistedKey.value = typedKey;
      }
    } catch (error, stackTrace) {
      errorMessage.value = FoxyExceptions.message(error);
      LoggerUtil.instance.e(
        'Failed to load ${kind.module} detail',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      if (!isDisposed) loading.value = false;
    }
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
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
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;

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
          persistedKey.value = CreatureLootTemplateKey.fromEntity(entity);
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
          persistedKey.value = PickpocketingLootTemplateKey.fromEntity(entity);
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
          persistedKey.value = SkinningLootTemplateKey.fromEntity(entity);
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
          persistedKey.value = GameObjectLootTemplateKey.fromEntity(entity);
      }
      _logActivity(action, '$entry:$item');
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      if (!isDisposed) submitting.value = false;
    }
  });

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
    hasReference.value = reference != 0;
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

  void _syncReferenceState() {
    try {
      final value = referenceController.collect() != 0;
      hasReference.value = value;
      if (value && questRequiredController.collect() != 0) {
        questRequiredController.init(0);
      }
    } on FormatException {
      hasReference.value = false;
    }
  }
}
