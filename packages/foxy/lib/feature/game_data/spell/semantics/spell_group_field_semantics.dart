import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Conditional semantics for `spell_group.spell_id`.
///
/// Positive values reference `foxy.dbc_spell.ID`; negative values reference a
/// nested subgroup (`-spell_group.id`, even without a stack rule).
abstract final class SpellGroupFieldSemantics {
  static List<ColumnSemanticBranch> spellId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label:
            FoxyConstMessages.metadataSpellGroupFieldSemanticsPositiveSpellId,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataMenuSpellTitle,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages
            .metadataSpellGroupFieldSemanticsNegativeNestedGroupId,
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataSpellGroupFieldSemanticsNestedSpellGroup,
          reference: ColumnReference(table: 'spell_group', column: 'id'),
        ),
      ),
    ];
  }
}
