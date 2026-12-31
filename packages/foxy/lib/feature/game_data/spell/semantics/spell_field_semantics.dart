import 'package:foxy/feature/game_data/semantics/integer_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Only explicitly defined parameters have a meaning. Other slots keep their raw integers.
abstract final class SpellFieldSemantics {
  static List<ColumnSemanticBranch> equippedItemSubclass(
    List<String> dependsOn,
  ) => [
    for (final type in SpellEnums.spellItemClassOptions.entries)
      ColumnSemanticBranch(
        label: type.value,
        when: [ColumnSemanticCondition.equals(dependsOn.single, type.key)],
        semantics: type.key == -1
            ? const ColumnSemantics.unused(
                label: FoxyMetadataSpellMessages
                    .spellFieldSemanticsAnyEquipmentType,
              )
            : ColumnSemantics.flags(
                label: FoxyTexts.msg.shared.spellFieldSemantics.subclassMask(
                  type.value,
                ),
                specialValues: const {
                  0: FoxyMetadataSpellMessages.spellFieldSemanticsAnySubclass,
                },
                flags: [
                  for (final bit in SpellFlags.equippedItemSubclasses(type.key))
                    ColumnFlag(value: bit.value, label: bit.label),
                ],
              ),
      ),
  ];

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
            label: FoxyTexts.msg.shared.spellFieldSemantics.effectAura(
              effect: SpellEnums.spellEffectOptions[type]!,
              aura: SpellEnums.spellAuraTypeOptions[entry.key]!,
            ),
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
