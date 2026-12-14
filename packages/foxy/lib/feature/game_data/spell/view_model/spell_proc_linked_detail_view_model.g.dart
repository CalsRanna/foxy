// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_proc_linked_detail_view_model.dart';

mixin _SpellProcLinkedDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<SpellProcRepository>();

  final linkKey = signal<int?>(null);

  final editingKey = signal<int?>(null);

  final entity = signal<SpellProcEntity?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  late final spellIdController = registerController(IntFieldController());
  late final schoolMaskController = registerController(FlagFieldController());
  late final spellFamilyNameController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final spellFamilyMask0Controller = registerController(
    FlagFieldController(),
  );
  late final spellFamilyMask1Controller = registerController(
    FlagFieldController(),
  );
  late final spellFamilyMask2Controller = registerController(
    FlagFieldController(),
  );
  late final procFlagsController = registerController(FlagFieldController());
  late final spellTypeMaskController = registerController(
    FlagFieldController(),
  );
  late final spellPhaseMaskController = registerController(
    FlagFieldController(),
  );
  late final hitMaskController = registerController(FlagFieldController());
  late final attributesMaskController = registerController(
    FlagFieldController(),
  );
  late final disableEffectsMaskController = registerController(
    FlagFieldController(),
  );
  late final procsPerMinuteController = registerController(
    DoubleFieldController(),
  );
  late final chanceController = registerController(DoubleFieldController());
  late final cooldownController = registerController(IntFieldController());
  late final chargesController = registerController(IntFieldController());

  void _afterApplyCandidate(SpellProcEntity spellProc) {}

  void _applyCandidate(SpellProcEntity spellProc) {
    spellIdController.init(spellProc.spellId);
    schoolMaskController.init(spellProc.schoolMask);
    spellFamilyNameController.init(spellProc.spellFamilyName);
    spellFamilyMask0Controller.init(spellProc.spellFamilyMask0);
    spellFamilyMask1Controller.init(spellProc.spellFamilyMask1);
    spellFamilyMask2Controller.init(spellProc.spellFamilyMask2);
    procFlagsController.init(spellProc.procFlags);
    spellTypeMaskController.init(spellProc.spellTypeMask);
    spellPhaseMaskController.init(spellProc.spellPhaseMask);
    hitMaskController.init(spellProc.hitMask);
    attributesMaskController.init(spellProc.attributesMask);
    disableEffectsMaskController.init(spellProc.disableEffectsMask);
    procsPerMinuteController.init(spellProc.procsPerMinute);
    chanceController.init(spellProc.chance);
    cooldownController.init(spellProc.cooldown);
    chargesController.init(spellProc.charges);
    _afterApplyCandidate(spellProc);
  }

  SpellProcEntity _collectCandidate() {
    return SpellProcEntity(
      spellId: spellIdController.collect(),
      schoolMask: schoolMaskController.collect(),
      spellFamilyName: spellFamilyNameController.collect(),
      spellFamilyMask0: spellFamilyMask0Controller.collect(),
      spellFamilyMask1: spellFamilyMask1Controller.collect(),
      spellFamilyMask2: spellFamilyMask2Controller.collect(),
      procFlags: procFlagsController.collect(),
      spellTypeMask: spellTypeMaskController.collect(),
      spellPhaseMask: spellPhaseMaskController.collect(),
      hitMask: hitMaskController.collect(),
      attributesMask: attributesMaskController.collect(),
      disableEffectsMask: disableEffectsMaskController.collect(),
      procsPerMinute: procsPerMinuteController.collect(),
      chance: chanceController.collect(),
      cooldown: cooldownController.collect(),
      charges: chargesController.collect(),
    );
  }

  int _refreshToken = 0;
  int _linkToken = 0;

  Future<void> destroy() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final key = editingKey.value;
    if (key == null) return;
    final linkSnapshot = linkKey.value;
    final linkToken = _linkToken;
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _repository.destroySpellProc(key);
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      try {
        _logActivity(ActivityActionType.delete, key);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      editingKey.value = null;
      await _refresh();
    } catch (error) {
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({required int linkKey}) {
    return setLinkKey(linkKey);
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final linkSnapshot = linkKey.value;
    if (linkSnapshot == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final linkToken = _linkToken;
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storeSpellProc(candidate);
      } else {
        await _repository.updateSpellProc(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, candidate.spellId);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      entity.value = candidate;
      editingKey.value = candidate.spellId;
      await _refresh();
    } catch (error) {
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      if (originalKey == null && error is DuplicateKeyException) {
        await _refresh();
        if (linkToken != _linkToken || isDisposed) rethrow;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  Future<void> setLinkKey(int linkKey) async {
    if (this.linkKey.value == linkKey && entity.value != null) return;
    _linkToken++;
    this.linkKey.value = linkKey;
    editingKey.value = null;
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, int key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'spell_proc',
        actionType: action,
        entityName: key.toString(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    final linkSnapshot = linkKey.value;
    if (linkSnapshot == null) {
      entity.value = null;
      editingKey.value = null;
      return;
    }
    loading.value = true;
    errorMessage.value = null;
    refreshError.value = null;
    try {
      final existing = await _repository.getSpellProc(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      final candidate =
          existing ?? await _repository.createSpellProc(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      entity.value = candidate;
      editingKey.value = existing == null ? null : linkSnapshot;
      _applyCandidate(candidate);
    } catch (error, stackTrace) {
      if (token != _refreshToken || isDisposed) return;
      errorMessage.value = FoxyExceptions.message(error);
      refreshError.value = errorMessage.value;
      LoggerUtil.instance.e(
        'Failed to load single-row editor',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
