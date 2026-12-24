import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/entity/glyph_property_entity.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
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
        final miscOptions = _miscValueOptions(effectValue, auraValue);
        final miscBOptions = _miscValueBOptions(effectValue, auraValue);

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
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '类型',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 类型',
                      controller: effCtrl,
                      options: SpellEnums.spellEffectOptions,
                      placeholder: 'Effect$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '基础值',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectBasePoints$i',
                      controller: basePointsCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '波动值',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectDieSides$i',
                      controller: dieSidesCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '每级加成',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectRealPointsPerLevel$i',
                      controller: pointsPerLevelCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '机制',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 机制',
                      controller: mechanicCtrl,
                      options: SpellEnums.spellMechanicOptions,
                      placeholder: 'EffectMechanic$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '连锁目标',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectChainTargets$i',
                      controller: chainTargetsCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '光环',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 光环',
                      controller: auraCtrl,
                      options: SpellEnums.spellAuraTypeOptions,
                      placeholder: 'EffectAura$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '光环周期',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectAuraPeriod$i',
                      controller: auraPeriodCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '目标A',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 目标A',
                      controller: targetACtrl,
                      options: SpellEnums.spellImplicitTargetOptions,
                      placeholder: 'ImplicitTargetA$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '目标B',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 目标B',
                      controller: targetBCtrl,
                      options: SpellEnums.spellImplicitTargetOptions,
                      placeholder: 'ImplicitTargetB$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '半径',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectRadiusIndex$i',
                      controller: radiusCtrl,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: _miscValueLabel(effectValue, auraValue),
                    child: _MiscValueInput(
                      title:
                          '$title · ${_miscValueLabel(effectValue, auraValue)}',
                      placeholder: 'EffectMiscValue$i',
                      group: miscValueGroup,
                      options: miscOptions,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: _miscValueBLabel(effectValue, auraValue),
                    child: _MiscValueInput(
                      title:
                          '$title · ${_miscValueBLabel(effectValue, auraValue)}',
                      placeholder: 'EffectMiscValueB$i',
                      group: miscValueBGroup,
                      options: miscBOptions,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '效果值倍率',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectAmplitude$i',
                      controller: amplitudeCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '效果伤害倍率',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectChainAmplitude$i',
                      controller: chainAmpCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '效果加成倍率',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectBonusCoefficient$i',
                      controller: bonusCoefCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '每连击点加成',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectPointsPerCombo$i',
                      controller: comboCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '制造物品',
                    child: FoxyEntityPicker(
                      delegate: ItemEntityPickerDelegates.itemTemplate,
                      controller: itemTypeCtrl,
                      placeholder: 'EffectItemType$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '触发法术',
                    child: FoxyEntityPicker(
                      delegate: SpellEntityPickerDelegates.spell,
                      placeholder: 'EffectTriggerSpell$i',
                      controller: triggerSpellCtrl,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '分类掩码A',
                    child: FoxyFlagPicker(
                      controller: maskAController,
                      flags: SpellFlags.spellClassMaskBits,
                      title: '分类掩码A',
                      placeholder: 'EffectSpellClassMaskA$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '分类掩码B',
                    child: FoxyFlagPicker(
                      controller: maskBController,
                      flags: SpellFlags.spellClassMaskBits,
                      title: '分类掩码B',
                      placeholder: 'EffectSpellClassMaskB$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '分类掩码C',
                    child: FoxyFlagPicker(
                      controller: maskCController,
                      flags: SpellFlags.spellClassMaskBits,
                      title: '分类掩码C',
                      placeholder: 'EffectSpellClassMaskC$i',
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
          ],
        );
      },
    );
  }

  /// Dynamic label for MiscValueB
  String _miscValueBLabel(int effect, int aura) {
    if (effect == 0) return '杂项值B';
    if (SpellEnums.isAuraEffect(effect)) {
      return switch (aura) {
        174 || 182 || 220 => '属性ID',
        _ => '杂项值B',
      };
    }
    return '杂项值B';
  }

  /// Returns the enum options for MiscValueB
  _MiscValueOptions? _miscValueBOptions(int effect, int aura) {
    if (effect == 0) return null;
    if (SpellEnums.isAuraEffect(effect)) {
      return switch (aura) {
        174 || 182 || 220 => _MiscValueEnumPicker(SpellEnums.statsEnumOptions),
        _ => null,
      };
    }
    return null;
  }

  /// Returns the dynamic MiscValue label for the Effect/EffectAura pair
  String _miscValueLabel(int effect, int aura) {
    if (effect == 0) return '杂项值';
    if (SpellEnums.isAuraEffect(effect)) {
      return switch (aura) {
        13 || 87 || 174 || 182 || 237 || 238 => '法术学派掩码',
        22 || 83 || 101 || 142 || 143 => '抗性掩码',
        29 || 80 || 137 || 175 || 212 || 219 || 268 => '属性ID',
        30 || 98 => '技能ID',
        36 => '变形形态',
        75 => '语言ID',
        78 => '坐骑生物ID',
        107 || 108 => 'SpellModOp',
        _ => '杂项值',
      };
    }
    return switch (effect) {
      28 => '生物ID',
      30 => '资源类型',
      38 => '驱散类型',
      44 => '技能ID',
      56 => '宠物ID',
      74 => '雕文ID',
      77 => '脚本参数',
      83 => '决斗旗帜ID',
      118 => '技能ID',
      _ => '杂项值',
    };
  }

  /// Returns the enum options for MiscValue.
  _MiscValueOptions? _miscValueOptions(int effect, int aura) {
    if (effect == 0) return null;
    if (SpellEnums.isAuraEffect(effect)) {
      return switch (aura) {
        13 ||
        22 ||
        83 ||
        87 ||
        101 ||
        142 ||
        143 ||
        174 ||
        182 ||
        237 ||
        238 => _MiscValueFlagPicker(SpellFlags.spellSchoolMaskOptions),
        29 || 80 || 137 => _MiscValueEnumPicker(SpellEnums.statTypeOptions),
        175 ||
        212 ||
        219 ||
        268 => _MiscValueEnumPicker(SpellEnums.statsEnumOptions),
        36 => _MiscValueEnumPicker(SpellEnums.shapeshiftFormOptions),
        107 || 108 => _MiscValueEnumPicker(SpellEnums.spellModOpOptions),
        _ => null,
      };
    }
    return switch (effect) {
      30 => _MiscValueEnumPicker(
        SpellEnums.energizePowerTypeOptions,
      ), // ENERGIZE
      38 => _MiscValueEnumPicker(SpellEnums.spellDispelTypeOptions), // DISPEL
      74 => _MiscValueEntityPicker(
        // APPLY_GLYPH — GlyphProperties.dbc ID
        ItemEntityPickerDelegates.glyphProperty,
      ),
      _ => null,
    };
  }
}

class _MiscValueEntityPicker extends _MiscValueOptions {
  final FoxyEntityPickerDelegate<BriefGlyphPropertyEntity> delegate;
  const _MiscValueEntityPicker(this.delegate);
}

class _MiscValueEnumPicker extends _MiscValueOptions {
  final Map<int, String> items;
  const _MiscValueEnumPicker(this.items);
}

class _MiscValueFlagPicker extends _MiscValueOptions {
  final List<FlagItem> flags;
  const _MiscValueFlagPicker(this.flags);
}

/// Dynamically switches between number input, EnumPicker, FlagPicker, and
/// EntityPicker based on the ViewModel group's active editor mode.
class _MiscValueInput extends StatelessWidget {
  final String title;
  final IntFieldControllerGroup group;
  final _MiscValueOptions? options;
  final String placeholder;

  const _MiscValueInput({
    required this.title,
    required this.placeholder,
    required this.group,
    this.options,
  });

  @override
  Widget build(BuildContext context) {
    return switch ((group.editor, options)) {
      (IntegerFieldEditor.flags, _MiscValueFlagPicker(:final flags)) =>
        FoxyFlagPicker(
          controller: group.flagController,
          flags: flags,
          title: title,
          placeholder: placeholder,
        ),
      (IntegerFieldEditor.enumValue, _MiscValueEnumPicker(:final items)) =>
        FoxyEnumPicker<int>(
          title: title,
          controller: group.enumController,
          options: items,
          placeholder: placeholder,
        ),
      (IntegerFieldEditor.reference, _MiscValueEntityPicker(:final delegate)) =>
        FoxyEntityPicker<BriefGlyphPropertyEntity>(
          controller: group.numberController,
          delegate: delegate,
          placeholder: placeholder,
        ),
      _ => FoxyNumberInput<int>(
        placeholder: placeholder,
        controller: group.numberController,
      ),
    };
  }
}

/// Tri-state input modes for MiscValue.
sealed class _MiscValueOptions {
  const _MiscValueOptions();
}
