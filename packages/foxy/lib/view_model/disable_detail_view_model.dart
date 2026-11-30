import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/disable_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/disable_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'disable_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'sourceType'}, groups: {'flags'})
class DisableDetailViewModel
    with FieldControllerMixin, _DisableDetailViewModelMixin {
  final selectedSourceType = signal(0);

  DisableDetailViewModel() {
    sourceTypeController.addListener(_syncSourceType);
    _configureFlagsEditor(0);
  }

  @override
  void dispose() {
    sourceTypeController.removeListener(_syncSourceType);
    disposeControllers();
  }

  @override
  void _afterApplyCandidate(DisableEntity disable) {
    selectedSourceType.value = disable.sourceType;
    _configureFlagsEditor(disable.sourceType);
  }

  void _configureFlagsEditor(int sourceType) {
    final hasFlags = DisableConstants.flagsForSourceType(sourceType).isNotEmpty;
    flagsController.configure(
      hasFlags ? IntegerFieldEditor.flags : IntegerFieldEditor.number,
    );
  }

  void _syncSourceType() {
    final sourceType = sourceTypeController.collect();
    selectedSourceType.value = sourceType;
    _configureFlagsEditor(sourceType);
  }
}
