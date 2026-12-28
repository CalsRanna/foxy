import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Reactive effect section (effects 0..2) of [SpellView].
class SpellEffectSectionView extends StatelessWidget {
  final SpellDetailViewModel viewModel;
  final String title;
  final int index;

  const SpellEffectSectionView({
    super.key,
    required this.viewModel,
    required this.title,
    required this.index,
  });

  @override
  Widget build(BuildContext context) =>
      _buildEffectSection(context, title, index);

  /// Builds the reactive effect section
  Widget _buildEffectSection(BuildContext context, String title, int i) {
    return SignalBuilder(
      builder: (_) {
        final effectValue = switch (i) {
          0 => viewModel.effect0Signal.value,
          1 => viewModel.effect1Signal.value,
          2 => viewModel.effect2Signal.value,
          _ => 0,
        };
        final auraValue = switch (i) {
          0 => viewModel.effectAura0Signal.value,
          1 => viewModel.effectAura1Signal.value,
          2 => viewModel.effectAura2Signal.value,
          _ => 0,
        };
        final (misc, miscB) = SpellEnums.miscValueSpecs(effectValue, auraValue);

        // Controllers by index
        final effCtrl = switch (i) {
          0 => viewModel.effect0Controller,
          1 => viewModel.effect1Controller,
          2 => viewModel.effect2Controller,
          _ => viewModel.effect0Controller,
        };
        final basePointsCtrl = switch (i) {
          0 => viewModel.effectBasePoints0Controller,
          1 => viewModel.effectBasePoints1Controller,
          2 => viewModel.effectBasePoints2Controller,
          _ => viewModel.effectBasePoints0Controller,
        };
        final dieSidesCtrl = switch (i) {
          0 => viewModel.effectDieSides0Controller,
          1 => viewModel.effectDieSides1Controller,
          2 => viewModel.effectDieSides2Controller,
          _ => viewModel.effectDieSides0Controller,
        };
        final pointsPerLevelCtrl = switch (i) {
          0 => viewModel.effectRealPointsPerLevel0Controller,
          1 => viewModel.effectRealPointsPerLevel1Controller,
          2 => viewModel.effectRealPointsPerLevel2Controller,
          _ => viewModel.effectRealPointsPerLevel0Controller,
        };
        final mechanicCtrl = switch (i) {
          0 => viewModel.effectMechanic0Controller,
          1 => viewModel.effectMechanic1Controller,
          2 => viewModel.effectMechanic2Controller,
          _ => viewModel.effectMechanic0Controller,
        };
        final chainTargetsCtrl = switch (i) {
          0 => viewModel.effectChainTargets0Controller,
          1 => viewModel.effectChainTargets1Controller,
          2 => viewModel.effectChainTargets2Controller,
          _ => viewModel.effectChainTargets0Controller,
        };
        final auraCtrl = switch (i) {
          0 => viewModel.effectAura0Controller,
          1 => viewModel.effectAura1Controller,
          2 => viewModel.effectAura2Controller,
          _ => viewModel.effectAura0Controller,
        };
        final auraPeriodCtrl = switch (i) {
          0 => viewModel.effectAuraPeriod0Controller,
          1 => viewModel.effectAuraPeriod1Controller,
          2 => viewModel.effectAuraPeriod2Controller,
          _ => viewModel.effectAuraPeriod0Controller,
        };
        final amplitudeCtrl = switch (i) {
          0 => viewModel.effectAmplitude0Controller,
          1 => viewModel.effectAmplitude1Controller,
          2 => viewModel.effectAmplitude2Controller,
          _ => viewModel.effectAmplitude0Controller,
        };
        final targetACtrl = switch (i) {
          0 => viewModel.implicitTargetA0Controller,
          1 => viewModel.implicitTargetA1Controller,
          2 => viewModel.implicitTargetA2Controller,
          _ => viewModel.implicitTargetA0Controller,
        };
        final targetBCtrl = switch (i) {
          0 => viewModel.implicitTargetB0Controller,
          1 => viewModel.implicitTargetB1Controller,
          2 => viewModel.implicitTargetB2Controller,
          _ => viewModel.implicitTargetB0Controller,
        };
        final miscValueGroup = switch (i) {
          0 => viewModel.effectMiscValue0Group,
          1 => viewModel.effectMiscValue1Group,
          2 => viewModel.effectMiscValue2Group,
          _ => viewModel.effectMiscValue0Group,
        };
        final miscValueBGroup = switch (i) {
          0 => viewModel.effectMiscValueB0Group,
          1 => viewModel.effectMiscValueB1Group,
          2 => viewModel.effectMiscValueB2Group,
          _ => viewModel.effectMiscValueB0Group,
        };
        final radiusCtrl = switch (i) {
          0 => viewModel.effectRadiusIndex0Controller,
          1 => viewModel.effectRadiusIndex1Controller,
          2 => viewModel.effectRadiusIndex2Controller,
          _ => viewModel.effectRadiusIndex0Controller,
        };
        final chainAmpCtrl = switch (i) {
          0 => viewModel.effectChainAmplitude0Controller,
          1 => viewModel.effectChainAmplitude1Controller,
          2 => viewModel.effectChainAmplitude2Controller,
          _ => viewModel.effectChainAmplitude0Controller,
        };
        final bonusCoefCtrl = switch (i) {
          0 => viewModel.effectBonusCoefficient0Controller,
          1 => viewModel.effectBonusCoefficient1Controller,
          2 => viewModel.effectBonusCoefficient2Controller,
          _ => viewModel.effectBonusCoefficient0Controller,
        };
        final itemTypeCtrl = switch (i) {
          0 => viewModel.effectItemType0Controller,
          1 => viewModel.effectItemType1Controller,
          2 => viewModel.effectItemType2Controller,
          _ => viewModel.effectItemType0Controller,
        };
        final triggerSpellCtrl = switch (i) {
          0 => viewModel.effectTriggerSpell0Controller,
          1 => viewModel.effectTriggerSpell1Controller,
          2 => viewModel.effectTriggerSpell2Controller,
          _ => viewModel.effectTriggerSpell0Controller,
        };
        final comboCtrl = switch (i) {
          0 => viewModel.effectPointsPerCombo0Controller,
          1 => viewModel.effectPointsPerCombo1Controller,
          2 => viewModel.effectPointsPerCombo2Controller,
          _ => viewModel.effectPointsPerCombo0Controller,
        };
        // SpellEntry stores one contiguous flag96 per effect (columns 122..130).
        final (maskPrefix, maskControllers) = switch (i) {
          1 => (
            'EffectSpellClassMaskB',
            [
              viewModel.effectSpellClassMaskB0Controller,
              viewModel.effectSpellClassMaskB1Controller,
              viewModel.effectSpellClassMaskB2Controller,
            ],
          ),
          2 => (
            'EffectSpellClassMaskC',
            [
              viewModel.effectSpellClassMaskC0Controller,
              viewModel.effectSpellClassMaskC1Controller,
              viewModel.effectSpellClassMaskC2Controller,
            ],
          ),
          _ => (
            'EffectSpellClassMaskA',
            [
              viewModel.effectSpellClassMaskA0Controller,
              viewModel.effectSpellClassMaskA1Controller,
              viewModel.effectSpellClassMaskA2Controller,
            ],
          ),
        };

        return FoxyFormSection(
          title: title,
          children: [
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: context.t.modules.spell.fields.type,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.spell.titles.type(title),
                    controller: effCtrl,
                    options: SpellEnums.spellEffectOptions,
                    placeholder: 'Effect$i',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.baseValue,
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectBasePoints$i',
                    controller: basePointsCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.volatile,
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectDieSides$i',
                    controller: dieSidesCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.addEachGrade,
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectRealPointsPerLevel$i',
                    controller: pointsPerLevelCtrl,
                  ),
                ),
              ],
            ),
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: context.t.modules.spell.fields.mechanisms,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.spell.titles.mechanisms(title),
                    controller: mechanicCtrl,
                    options: SpellEnums.spellMechanicOptions,
                    placeholder: 'EffectMechanic$i',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.serialTarget,
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectChainTargets$i',
                    controller: chainTargetsCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.aura,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.spell.titles.halo(title),
                    controller: auraCtrl,
                    options: SpellEnums.spellAuraTypeOptions,
                    placeholder: 'EffectAura$i',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.value,
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectAuraPeriod$i',
                    controller: auraPeriodCtrl,
                  ),
                ),
              ],
            ),
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: context.t.modules.spell.fields.goalA,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.spell.titles.objectiveA(title),
                    controller: targetACtrl,
                    options: SpellEnums.spellImplicitTargetOptions,
                    placeholder: 'ImplicitTargetA$i',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.targetB,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.spell.titles.objectiveB(title),
                    controller: targetBCtrl,
                    options: SpellEnums.spellImplicitTargetOptions,
                    placeholder: 'ImplicitTargetB$i',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.radius,
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectRadiusIndex$i',
                    controller: radiusCtrl,
                  ),
                ),
              ],
            ),
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: context.t.fieldDefinition(misc.label),
                  fieldKey: 'EffectMiscValue$i',
                  child: _MiscValueInput(
                    title: '$title · ${context.t.fieldDefinition(misc.label)}',
                    placeholder: 'EffectMiscValue$i',
                    group: miscValueGroup,
                    spec: misc,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.fieldDefinition(miscB.label),
                  fieldKey: 'EffectMiscValueB$i',
                  child: _MiscValueInput(
                    title: '$title · ${context.t.fieldDefinition(miscB.label)}',
                    placeholder: 'EffectMiscValueB$i',
                    group: miscValueBGroup,
                    spec: miscB,
                  ),
                ),
              ],
            ),
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: context.t.modules.spell.fields.effectMult,
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectAmplitude$i',
                    controller: amplitudeCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.effInMultip,
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectChainAmplitude$i',
                    controller: chainAmpCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.multEffect,
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectBonusCoefficient$i',
                    controller: bonusCoefCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.adToEaPoOfCo,
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectPointsPerCombo$i',
                    controller: comboCtrl,
                  ),
                ),
              ],
            ),
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: context.t.modules.spell.fields.manufaArticl,
                  child: FoxyEntityPicker(
                    delegate: ItemEntityPickerDelegates.itemTemplate,
                    controller: itemTypeCtrl,
                    placeholder: 'EffectItemType$i',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.spell.fields.triggerMagic,
                  child: FoxyEntityPicker(
                    delegate: SpellEntityPickerDelegates.spell,
                    placeholder: 'EffectTriggerSpell$i',
                    controller: triggerSpellCtrl,
                  ),
                ),
              ],
            ),
            FoxyFormRow.detail(
              children: [
                for (var part = 0; part < maskControllers.length; part++)
                  FoxyFormItem(
                    label: context.t.modules.spell.fields.mask('ABC'[part]),
                    child: FoxyFlagPicker(
                      controller: maskControllers[part],
                      flags: SpellFlags.spellClassMaskBits,
                      title: context.t.modules.spell.titles.classMask(
                        'ABC'[part],
                      ),
                      placeholder: '$maskPrefix$part',
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _MiscValueInput extends StatelessWidget {
  final String title;
  final IntFieldControllerGroup group;
  final IntegerFieldSpec<SpellMiscReference> spec;
  final String placeholder;

  const _MiscValueInput({
    required this.title,
    required this.placeholder,
    required this.group,
    required this.spec,
  });

  @override
  Widget build(BuildContext context) => switch (spec) {
    IntegerFlagsFieldSpec(:final flags) => FoxyFlagPicker(
      controller: group.flagController,
      flags: flags,
      title: title,
      placeholder: placeholder,
    ),
    IntegerEnumFieldSpec(:final options) => FoxyEnumPicker<int>(
      title: title,
      controller: group.enumController,
      options: options,
      placeholder: placeholder,
    ),
    IntegerReferenceFieldSpec(:final reference) => switch (reference) {
      SpellMiscReference.creature => _picker(
        CreatureEntityPickerDelegates.creatureTemplate,
      ),
      SpellMiscReference.gameObject => _picker(
        WorldEntityPickerDelegates.gameObjectTemplate,
      ),
      SpellMiscReference.glyph => _picker(
        ItemEntityPickerDelegates.glyphProperty,
      ),
      SpellMiscReference.skill => _picker(SpellEntityPickerDelegates.skillLine),
    },
    IntegerNumberFieldSpec() => FoxyNumberInput<int>(
      placeholder: placeholder,
      controller: group.numberController,
    ),
  };

  Widget _picker<T>(FoxyEntityPickerDelegate<T> delegate) =>
      FoxyEntityPicker<T>(
        controller: group.numberController,
        delegate: delegate,
        placeholder: placeholder,
      );
}
