import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

abstract final class ItemFieldSemantics {
  static List<ColumnSemanticBranch> mapId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataItemMessages.itemFieldSemanticsUnlimitedMap,
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataItemMessages.itemTemplateMapId,
          specialValues: {
            0: FoxyMetadataItemMessages.itemFieldSemanticsUnlimitedMap,
          },
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataItemMessages.itemFieldSemanticsSpecifiedMap,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataItemMessages.itemTemplateMapId,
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
            label: FoxyMetadataItemMessages.itemFieldSemanticsLearningFormat,
            when: [ColumnSemanticCondition.equals(first, spell)],
            semantics: const ColumnSemantics.unused(
              label: FoxyMetadataItemMessages.itemSetItemId10SpecialValues,
            ),
          ),
      ColumnSemanticBranch(
        label: FoxyMetadataItemMessages.itemFieldSemanticsNoReference,
        when: [...active, ColumnSemanticCondition.lessThan(id, 1)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataItemMessages.itemFieldSemanticsMagicNumber,
          specialValues: {
            0: FoxyMetadataCreatureMessages.trainerFieldSemanticsNone,
            -1: FoxyMetadataItemMessages.itemFieldSemanticsSkipSpellLookup,
          },
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataItemMessages.itemFieldSemanticsAttachedSpell,
        when: [...active, ColumnSemanticCondition.greaterThan(id, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataMenuMessages.spellTitle,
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
      label: FoxyMetadataItemMessages.itemFieldSemanticsTriggerType,
      values: ItemEnums.spellTriggers(
        learning: learning,
        secondSlot: secondSlot,
      ),
    );
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataItemMessages.itemFieldSemanticsNormalFormat,
        when: _ordinary(first),
        semantics: options(false),
      ),
      for (final id in ItemEnums.learningSpellIds)
        ColumnSemanticBranch(
          label: FoxyMetadataItemMessages.itemFieldSemanticsLearningFormat,
          when: [ColumnSemanticCondition.equals(first, id)],
          semantics: options(true),
        ),
    ];
  }
}
