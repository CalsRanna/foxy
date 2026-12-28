import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';

/// Conditional semantics for `spell_group.spell_id`.
///
/// Positive values reference `foxy.dbc_spell.ID`; negative values reference a
/// nested subgroup (`-spell_group.id`, even without a stack rule).
abstract final class SpellGroupFieldSemantics {
  static List<ColumnSemanticBranch> spellId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataSpellGroupFieldSemanticsPositiveMembersOfTheMagicArts,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataMenuSpellTitle,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataSpellGroupFieldSemanticsNegativeEmbeddedSubgroups,
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyDefaults.metadataSpellGroupFieldSemanticsSubTechnologyGroup,
          reference: ColumnReference(table: 'spell_group', column: 'id'),
        ),
      ),
    ];
  }
}
