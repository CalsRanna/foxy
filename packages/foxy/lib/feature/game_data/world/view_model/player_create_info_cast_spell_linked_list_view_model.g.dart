// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_create_info_cast_spell_linked_list_view_model.dart';

mixin _PlayerCreateInfoCastSpellLinkedListViewModelMixin
    on FieldControllerMixin {
  late final raceMaskController = registerController(FlagFieldController());
  late final classMaskController = registerController(FlagFieldController());
  late final spellController = registerController(IntFieldController());
  String? _noteOriginal;
  late final noteController = registerController(StringFieldController());

  @override
  String get formTableName => 'playercreateinfo_cast_spell';

  void _afterApplyCandidate(
    PlayerCreateInfoCastSpellEntity playerCreateInfoCastSpell,
  ) {}

  void _applyCandidate(
    PlayerCreateInfoCastSpellEntity playerCreateInfoCastSpell,
  ) {
    raceMaskController.init(playerCreateInfoCastSpell.raceMask);
    classMaskController.init(playerCreateInfoCastSpell.classMask);
    spellController.init(playerCreateInfoCastSpell.spell);
    _noteOriginal = playerCreateInfoCastSpell.note;
    noteController.init(playerCreateInfoCastSpell.note ?? '');
    _afterApplyCandidate(playerCreateInfoCastSpell);
  }

  PlayerCreateInfoCastSpellEntity _collectCandidate() {
    final noteText = noteController.collect();
    return PlayerCreateInfoCastSpellEntity(
      raceMask: raceMaskController.collect(),
      classMask: classMaskController.collect(),
      spell: spellController.collect(),
      note: noteText.isEmpty && _noteOriginal != '' ? null : noteText,
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    PlayerCreateInfoCastSpellEntity playerCreateInfoCastSpell,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'playercreateinfo_cast_spell',
        actionType: action,
        entityName: 'PlayerCreateInfoCastSpell',
        createdAt: DateTime.now(),
      ),
    );
  }
}
