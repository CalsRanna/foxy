import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/spell_group_stack_rule_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_group_stack_rule_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'stackRule'})
class SpellGroupStackRuleDetailViewModel
    with FieldControllerMixin, _SpellGroupStackRuleDetailViewModelMixin {
  /// Whether this group currently has a persisted row in
  /// `spell_group_stack_rules`. Groups that only exist in `spell_group` load
  /// with [persistedKey] set (so the member tab is active) and [hasStackRule]
  /// set to `false` so saving creates the stack-rule row.
  final hasStackRule = signal(false);

  @override
  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createSpellGroupStackRule();
        if (isDisposed) return;
        hasStackRule.value = false;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getSpellGroupStackRule(key);
      if (result != null) {
        if (isDisposed) return;
        hasStackRule.value = true;
        entity.value = result;
        _applyCandidate(result);
        persistedKey.value = key;
        return;
      }
      final hasMembers = await _repository.hasSpellGroupMembers(key);
      if (!hasMembers) {
        throw RecordNotFoundException('record not found');
      }
      if (isDisposed) return;
      final fallback = SpellGroupStackRuleEntity(groupId: key);
      hasStackRule.value = false;
      entity.value = fallback;
      _applyCandidate(fallback);
      persistedKey.value = key;
    } catch (error, stackTrace) {
      errorMessage.value = FoxyExceptions.message(error);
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
  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      var candidate = _collectCandidate();
      final originalKey = persistedKey.value;
      final creatingRule = !hasStackRule.value;
      final action = creatingRule
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (creatingRule) {
        final storedKey = await _repository.storeSpellGroupStackRule(candidate);
        hasStackRule.value = true;
        persistedKey.value = storedKey;
        if (storedKey != candidate.groupId) {
          candidate = candidate.copyWith(groupId: storedKey);
          if (!isDisposed) {
            groupIdController.init(storedKey);
          }
        }
      } else {
        await _repository.updateSpellGroupStackRule(originalKey!, candidate);
        persistedKey.value = candidate.groupId;
      }
      entity.value = candidate;
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });
}
