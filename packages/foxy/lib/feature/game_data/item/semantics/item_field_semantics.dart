import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

abstract final class ItemFieldSemantics {
  static List<ColumnSemanticBranch> mapId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataItemFieldSemanticsUnlimitedMap,
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyConstMessages.metadataItemTemplateMapId,
          specialValues: {
            0: FoxyConstMessages.metadataItemFieldSemanticsUnlimitedMap,
          },
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataItemFieldSemanticsSpecifiedMap,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataItemTemplateMapId,
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> secondTrigger(List<String> dependsOn) =>
      _triggers(dependsOn.single, secondSlot: true);

  /// The learning format reserves slots 3..5. Zero and -1 are not spell IDs.
  static List<ColumnSemanticBranch> spell(List<String> dependsOn) {
    final id = dependsOn.last;
    final first = dependsOn.length == 2 ? dependsOn.first : null;
    final active = first == null
        ? const <ColumnSemanticCondition>[]
        : _ordinary(first);
    return [
      if (first != null)
        for (final spell in ItemEnums.learningSpellIds)
          ColumnSemanticBranch(
            label: FoxyConstMessages.metadataItemFieldSemanticsLearningFormat,
            when: [ColumnSemanticCondition.equals(first, spell)],
            semantics: const ColumnSemantics.unused(
              label: FoxyConstMessages.metadataItemSetItemId10SpecialValues,
            ),
          ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataItemFieldSemanticsNoReference,
        when: [...active, ColumnSemanticCondition.lessThan(id, 1)],
        semantics: const ColumnSemantics.number(
          label: FoxyConstMessages.metadataItemFieldSemanticsMagicNumber,
          specialValues: {
            0: FoxyConstMessages.metadataTrainerFieldSemanticsNone,
            -1: FoxyConstMessages.metadataItemFieldSemanticsSkipSpellLookup,
          },
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataItemFieldSemanticsAttachedSpell,
        when: [...active, ColumnSemanticCondition.greaterThan(id, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataMenuSpellTitle,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> subclass(List<String> dependsOn) {
    final classColumn = dependsOn.single;
    return [
      for (final entry in ItemEnums.itemClassOptions.entries)
        ColumnSemanticBranch(
          label: entry.value,
          when: [ColumnSemanticCondition.equals(classColumn, entry.key)],
          semantics: ColumnSemantics.enumValues(
            label: FoxyTexts.msg.shared.itemFieldSemantics.subclass(
              entry.value,
            ),
            values: ItemConstants.itemSubclassOptions(entry.key),
          ),
        ),
    ];
  }

  static List<ColumnSemanticBranch> trigger(List<String> dependsOn) =>
      _triggers(dependsOn.single, secondSlot: false);

  static List<ColumnSemanticCondition> _ordinary(String column) => [
    for (final id in ItemEnums.learningSpellIds)
      ColumnSemanticCondition.notEquals(column, id),
  ];

  static List<ColumnSemanticBranch> _triggers(
    String first, {
    required bool secondSlot,
  }) {
    ColumnSemantics options(bool learning) => ColumnSemantics.enumValues(
      label: FoxyConstMessages.metadataItemFieldSemanticsTriggerType,
      values: ItemEnums.spellTriggers(
        learning: learning,
        secondSlot: secondSlot,
      ),
    );
    return [
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataItemFieldSemanticsNormalFormat,
        when: _ordinary(first),
        semantics: options(false),
      ),
      for (final id in ItemEnums.learningSpellIds)
        ColumnSemanticBranch(
          label: FoxyConstMessages.metadataItemFieldSemanticsLearningFormat,
          when: [ColumnSemanticCondition.equals(first, id)],
          semantics: options(true),
        ),
    ];
  }
}
