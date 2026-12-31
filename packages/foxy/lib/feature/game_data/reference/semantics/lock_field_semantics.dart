import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Spell::CanOpenLock resolves the key first, then the required skill level.
abstract final class LockFieldSemantics {
  static List<ColumnSemanticBranch> index(List<String> dependsOn) => [
    for (final type in LockConstants.keyTypes.entries)
      ColumnSemanticBranch(
        label: type.value,
        when: [ColumnSemanticCondition.equals(dependsOn.single, type.key)],
        semantics: switch (type.key) {
          1 => const ColumnSemantics.reference(
            label: FoxyMetadataReferenceMessages.lockFieldSemanticsKeys,
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
          2 => const ColumnSemantics.enumValues(
            label: FoxyMetadataReferenceMessages.lockFieldSemanticsLockType,
            values: LockConstants.lockTypes,
          ),
          3 => const ColumnSemantics.reference(
            label: FoxyMetadataReferenceMessages.lockFieldSemanticsUnlockSpell,
            reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
          ),
          _ => const ColumnSemantics.unused(
            label: FoxyMetadataItemMessages.itemSetItemId10SpecialValues,
          ),
        },
      ),
  ];

  static List<ColumnSemanticBranch> skill(List<String> dependsOn) {
    final [type, index] = dependsOn;
    return [
      for (final key in LockConstants.keyTypes.entries)
        if (key.key != 2)
          ColumnSemanticBranch(
            label: key.value,
            when: [ColumnSemanticCondition.equals(type, key.key)],
            semantics: const ColumnSemantics.unused(
              label: FoxyMetadataItemMessages.itemSetItemId10SpecialValues,
            ),
          ),
      for (final method in LockConstants.lockTypes.entries)
        ColumnSemanticBranch(
          label: method.value,
          when: [
            ColumnSemanticCondition.equals(type, 2),
            ColumnSemanticCondition.equals(index, method.key),
          ],
          semantics: LockConstants.skillLockTypes.contains(method.key)
              ? const ColumnSemantics.number(
                  label: FoxyMetadataReferenceMessages.pickerSkillRank,
                )
              : const ColumnSemantics.unused(
                  label: FoxyMetadataItemMessages.itemSetItemId10SpecialValues,
                ),
        ),
    ];
  }
}
