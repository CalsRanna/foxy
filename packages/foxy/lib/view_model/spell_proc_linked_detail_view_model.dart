import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/spell_proc_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/spell_proc_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_proc_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(
  enums: {'spellFamilyName'},
  flags: {
    'schoolMask',
    'spellFamilyMask0',
    'spellFamilyMask1',
    'spellFamilyMask2',
    'procFlags',
    'spellTypeMask',
    'spellPhaseMask',
    'hitMask',
    'attributesMask',
  },
)
class SpellProcLinkedDetailViewModel
    with FieldControllerMixin, _SpellProcLinkedDetailViewModelMixin {
  @override
  void _afterApplyCandidate(SpellProcEntity spellProc) {
    // Negative SpellId rows (e.g. -66799 or -first_spell_id) are loaded for a
    // positive spell linkKey; keep editingKey aligned with the real DB key.
    if (editingKey.value != null) {
      editingKey.value = spellProc.spellId;
    }
  }
}
