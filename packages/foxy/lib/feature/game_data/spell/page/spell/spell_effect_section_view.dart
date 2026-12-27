import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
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
  Widget build(BuildContext context) => _buildEffectSection(title, index);

  /// Builds the reactive effect section
  Widget _buildEffectSection(String title, int i) {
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
        final maskAController = switch (i) {
          0 => viewModel.effectSpellClassMaskA0Controller,
          1 => viewModel.effectSpellClassMaskA1Controller,
          2 => viewModel.effectSpellClassMaskA2Controller,
          _ => viewModel.effectSpellClassMaskA0Controller,
        };
        final maskBController = switch (i) {
          0 => viewModel.effectSpellClassMaskB0Controller,
          1 => viewModel.effectSpellClassMaskB1Controller,
          2 => viewModel.effectSpellClassMaskB2Controller,
          _ => viewModel.effectSpellClassMaskB0Controller,
        };
        final maskCController = switch (i) {
          0 => viewModel.effectSpellClassMaskC0Controller,
          1 => viewModel.effectSpellClassMaskC1Controller,
          2 => viewModel.effectSpellClassMaskC2Controller,
          _ => viewModel.effectSpellClassMaskC0Controller,
        };

        return FoxyFormSection(
          title: title,
          children: [
            FoxyFormRow.detail(
              children: [
                FoxyFormItem(
                  label: '类型',
                  child: FoxyEnumPicker<int>(
                    title: '$title · 类型',
                    controller: effCtrl,
                    options: SpellEnums.spellEffectOptions,
                    placeholder: 'Effect$i',
                  ),
                ),
                FoxyFormItem(
                  label: '基础值',
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectBasePoints$i',
                    controller: basePointsCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: '波动值',
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectDieSides$i',
                    controller: dieSidesCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: '每级加成',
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
                  label: '机制',
                  child: FoxyEnumPicker<int>(
                    title: '$title · 机制',
                    controller: mechanicCtrl,
                    options: SpellEnums.spellMechanicOptions,
                    placeholder: 'EffectMechanic$i',
                  ),
                ),
                FoxyFormItem(
                  label: '连锁目标',
                  child: FoxyNumberInput<int>(
                    placeholder: 'EffectChainTargets$i',
                    controller: chainTargetsCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: '光环',
                  child: FoxyEnumPicker<int>(
                    title: '$title · 光环',
                    controller: auraCtrl,
                    options: SpellEnums.spellAuraTypeOptions,
                    placeholder: 'EffectAura$i',
                  ),
                ),
                FoxyFormItem(
                  label: '光环周期(ms)',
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
                  label: '目标A',
                  child: FoxyEnumPicker<int>(
                    title: '$title · 目标A',
                    controller: targetACtrl,
                    options: SpellEnums.spellImplicitTargetOptions,
                    placeholder: 'ImplicitTargetA$i',
                  ),
                ),
                FoxyFormItem(
                  label: '目标B',
                  child: FoxyEnumPicker<int>(
                    title: '$title · 目标B',
                    controller: targetBCtrl,
                    options: SpellEnums.spellImplicitTargetOptions,
                    placeholder: 'ImplicitTargetB$i',
                  ),
                ),
                FoxyFormItem(
                  label: '半径',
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
                  label: misc.label,
                  child: _MiscValueInput(
                    title: '$title · ${misc.label}',
                    placeholder: 'EffectMiscValue$i',
                    group: miscValueGroup,
                    spec: misc,
                  ),
                ),
                FoxyFormItem(
                  label: miscB.label,
                  child: _MiscValueInput(
                    title: '$title · ${miscB.label}',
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
                  label: '效果值倍率',
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectAmplitude$i',
                    controller: amplitudeCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: '效果伤害倍率',
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectChainAmplitude$i',
                    controller: chainAmpCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: '效果加成倍率',
                  child: FoxyNumberInput<double>(
                    placeholder: 'EffectBonusCoefficient$i',
                    controller: bonusCoefCtrl,
                  ),
                ),
                FoxyFormItem(
                  label: '每连击点加成',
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
                  label: '制造物品',
                  child: FoxyEntityPicker(
                    delegate: ItemEntityPickerDelegates.itemTemplate,
                    controller: itemTypeCtrl,
                    placeholder: 'EffectItemType$i',
                  ),
                ),
                FoxyFormItem(
                  label: '触发法术',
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
                FoxyFormItem(
                  label: '分类掩码A',
                  child: FoxyFlagPicker(
                    controller: maskAController,
                    flags: SpellFlags.spellClassMaskBits,
                    title: '分类掩码A',
                    placeholder: 'EffectSpellClassMaskA$i',
                  ),
                ),
                FoxyFormItem(
                  label: '分类掩码B',
                  child: FoxyFlagPicker(
                    controller: maskBController,
                    flags: SpellFlags.spellClassMaskBits,
                    title: '分类掩码B',
                    placeholder: 'EffectSpellClassMaskB$i',
                  ),
                ),
                FoxyFormItem(
                  label: '分类掩码C',
                  child: FoxyFlagPicker(
                    controller: maskCController,
                    flags: SpellFlags.spellClassMaskBits,
                    title: '分类掩码C',
                    placeholder: 'EffectSpellClassMaskC$i',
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
