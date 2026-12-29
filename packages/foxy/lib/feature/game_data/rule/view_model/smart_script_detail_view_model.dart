import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'smart_script_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {'sourceType', 'eventType', 'actionType', 'targetType'},
  flags: {'eventPhaseMask', 'eventFlags'},
  groups: {
    'eventParam1',
    'eventParam2',
    'eventParam3',
    'eventParam4',
    'eventParam5',
    'eventParam6',
    'actionParam1',
    'actionParam2',
    'actionParam3',
    'actionParam4',
    'actionParam5',
    'actionParam6',
    'targetParam1',
    'targetParam2',
    'targetParam3',
    'targetParam4',
  },
)
class SmartScriptDetailViewModel
    with FieldControllerMixin, _SmartScriptDetailViewModelMixin {
  /// Currently selected four discriminator types; drive each parameter
  /// group's edit specs
  final selectedSourceType = signal(0);
  final selectedEventType = signal(0);
  final selectedActionType = signal(0);
  final selectedActionParam2 = signal(0);
  final selectedTargetType = signal(0);

  bool _listenersWired = false;

  @override
  void dispose() {
    if (_listenersWired) {
      sourceTypeController.removeListener(_onSourceTypeChange);
      eventTypeController.removeListener(_onEventTypeChange);
      actionTypeController.removeListener(_onActionTypeChange);
      actionParam2Controller.removeListener(_onActionParam2Change);
      targetTypeController.removeListener(_onTargetTypeChange);
      _listenersWired = false;
    }
    disposeControllers();
  }

  @override
  Future<void> initSignals({
    SmartScriptKey? key,
    int initialEntryOrGuid = 0,
    int initialSourceType = 0,
  }) async {
    loading.value = true;
    errorMessage.value = null;
    if (!_listenersWired) {
      sourceTypeController.addListener(_onSourceTypeChange);
      eventTypeController.addListener(_onEventTypeChange);
      actionTypeController.addListener(_onActionTypeChange);
      actionParam2Controller.addListener(_onActionParam2Change);
      targetTypeController.addListener(_onTargetTypeChange);
      _listenersWired = true;
    }
    try {
      if (key == null) {
        final blank = await _repository.createSmartScript(
          entryOrGuid: initialEntryOrGuid,
          sourceType: initialSourceType,
        );
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getSmartScript(key);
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

  @override
  void _afterApplyCandidate(SmartScriptEntity smartScript) {
    // Explicitly refresh the edit specs once, independent of the type
    // controller listener callback order.
    _refreshParamEditors();
  }

  void _onActionParam2Change() {
    try {
      final value = actionParam2Controller.collect();
      if (selectedActionParam2.value == value) return;
      selectedActionParam2.value = value;
      _refreshActionEditors();
    } on FormatException {
      return;
    }
  }

  void _onActionTypeChange() {
    selectedActionType.value = actionTypeController.collect();
    _refreshActionEditors();
  }

  void _onEventTypeChange() {
    selectedEventType.value = eventTypeController.collect();
    _refreshEventEditors();
  }

  void _onSourceTypeChange() {
    selectedSourceType.value = sourceTypeController.collect();
    // source type decides the event-type options; refresh the event
    // parameter specs to keep them in sync.
    _refreshEventEditors();
  }

  void _onTargetTypeChange() {
    selectedTargetType.value = targetTypeController.collect();
    _refreshTargetEditors();
  }

  void _refreshActionEditors() {
    try {
      selectedActionParam2.value = actionParam2Controller.collect();
    } on FormatException {
      // Keep the last valid param2 while typing in numeric actions.
    }
    final config = SmartScriptConstants.actionParameterConfig(
      selectedActionType.value,
      param2: selectedActionParam2.value,
    );
    actionParam1Controller.configure(config.param1.editor);
    actionParam2Controller.configure(config.param2.editor);
    actionParam3Controller.configure(config.param3.editor);
    actionParam4Controller.configure(config.param4.editor);
    actionParam5Controller.configure(config.param5.editor);
    actionParam6Controller.configure(config.param6.editor);
  }

  void _refreshEventEditors() {
    final config = SmartScriptConstants.eventParameterConfig(
      selectedEventType.value,
    );
    eventParam1Controller.configure(config.param1.editor);
    eventParam2Controller.configure(config.param2.editor);
    eventParam3Controller.configure(config.param3.editor);
    eventParam4Controller.configure(config.param4.editor);
    eventParam5Controller.configure(config.param5.editor);
    eventParam6Controller.configure(config.param6.editor);
  }

  void _refreshParamEditors() {
    _refreshEventEditors();
    _refreshActionEditors();
    _refreshTargetEditors();
  }

  void _refreshTargetEditors() {
    final config = SmartScriptConstants.targetParameterConfig(
      selectedTargetType.value,
    );
    targetParam1Controller.configure(config.param1.editor);
    targetParam2Controller.configure(config.param2.editor);
    targetParam3Controller.configure(config.param3.editor);
    targetParam4Controller.configure(config.param4.editor);
  }
}
