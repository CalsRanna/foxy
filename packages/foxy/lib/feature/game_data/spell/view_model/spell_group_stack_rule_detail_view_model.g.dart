// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_group_stack_rule_detail_view_model.dart';

mixin _SpellGroupStackRuleDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<SpellGroupStackRuleRepository>();

  final entity = signal<SpellGroupStackRuleEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final groupIdController = registerController(IntFieldController());
  late final stackRuleController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final descriptionController = registerController(
    StringFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'spell_group_stack_rules';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createSpellGroupStackRule();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getSpellGroupStackRule(key);
      if (result == null) {
        throw RecordNotFoundException('record not found');
      }
      if (isDisposed) return;
      entity.value = result;
      _applyCandidate(result);
      persistedKey.value = key;
    } catch (error, stackTrace) {
      entity.value = null;
      errorMessage.value = FoxyExceptions.describe(error);
      LoggerUtil.instance.e(
        'Failed to load details',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (!canSave) {
      throw RecordNotFoundException('detail not loaded');
    }
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      var candidate = _collectCandidate();
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        final storedKey = await _repository.storeSpellGroupStackRule(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.groupId) {
          candidate = candidate.copyWith(groupId: storedKey);
          applyStoredKey(groupIdController, storedKey);
        }
      } else {
        await _repository.updateSpellGroupStackRule(originalKey, candidate);
        persistedKey.value = candidate.groupId;
      }
      entity.value = candidate;
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void _afterApplyCandidate(SpellGroupStackRuleEntity spellGroupStackRule) {}

  void _applyCandidate(SpellGroupStackRuleEntity spellGroupStackRule) {
    groupIdController.init(spellGroupStackRule.groupId);
    stackRuleController.init(spellGroupStackRule.stackRule);
    descriptionController.init(spellGroupStackRule.description);
    _afterApplyCandidate(spellGroupStackRule);
  }

  SpellGroupStackRuleEntity _collectCandidate() {
    return SpellGroupStackRuleEntity(
      groupId: groupIdController.collect(),
      stackRule: stackRuleController.collect(),
      description: descriptionController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'spell_group_stack_rules',
        actionType: action,
        entityName: 'SpellGroupStackRule ${spellGroupStackRule.groupId}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
