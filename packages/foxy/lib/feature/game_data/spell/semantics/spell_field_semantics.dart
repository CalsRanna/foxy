import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

/// Only explicitly defined parameters have a meaning. Other slots keep their raw integers.
abstract final class SpellFieldSemantics {
  static List<ColumnSemanticBranch> miscValue(List<String> dependsOn) =>
      _branches(
        dependsOn,
        SpellEnums.effectMiscFields,
        SpellEnums.auraMiscFields,
      );

  static List<ColumnSemanticBranch> miscValueB(List<String> dependsOn) =>
      _branches(
        dependsOn,
        SpellEnums.effectMiscBFields,
        SpellEnums.auraMiscBFields,
      );

  static List<ColumnSemanticBranch> _branches(
    List<String> dependsOn,
    Map<int, IntegerFieldSpec<SpellMiscReference>> effects,
    Map<int, IntegerFieldSpec<SpellMiscReference>> auras,
  ) {
    final [effect, aura] = dependsOn;
    return [
      for (final entry in effects.entries)
        ColumnSemanticBranch(
          label: SpellEnums.spellEffectOptions[entry.key]!,
          when: [ColumnSemanticCondition.equals(effect, entry.key)],
          semantics: _meaning(entry.value),
        ),
      for (final entry in auras.entries)
        for (final type in SpellEnums.spellEffectOptions.keys.where(
          SpellEnums.isAuraEffect,
        ))
          ColumnSemanticBranch(
            label:
                '${SpellEnums.spellEffectOptions[type]} · ${SpellEnums.spellAuraTypeOptions[entry.key]}',
            when: [
              ColumnSemanticCondition.equals(effect, type),
              ColumnSemanticCondition.equals(aura, entry.key),
            ],
            semantics: _meaning(entry.value),
          ),
    ];
  }

  static ColumnSemantics _meaning(IntegerFieldSpec<SpellMiscReference> spec) =>
      IntegerFieldSemantics.fromSpec(
        spec,
        isUnused: (_) => false,
        resolveReference: (reference) => switch (reference) {
          SpellMiscReference.creature => const ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
          SpellMiscReference.gameObject => const ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
          SpellMiscReference.glyph => const ColumnReference(
            table: 'foxy.dbc_glyph_properties',
            column: 'ID',
          ),
          SpellMiscReference.skill => const ColumnReference(
            table: 'foxy.dbc_skill_line',
            column: 'ID',
          ),
        },
      );
}
