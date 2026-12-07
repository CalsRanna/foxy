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
import 'package:foxy_widget/foxy_widget.dart';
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
        final miscValueCtrl = switch (i) {
          0 => viewModel.effectMiscValue0Controller,
          1 => viewModel.effectMiscValue1Controller,
          2 => viewModel.effectMiscValue2Controller,
          _ => viewModel.effectMiscValue0Controller,
        };
        final miscValueBCtrl = switch (i) {
          0 => viewModel.effectMiscValueB0Controller,
          1 => viewModel.effectMiscValueB1Controller,
          2 => viewModel.effectMiscValueB2Controller,
          _ => viewModel.effectMiscValueB0Controller,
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
              spacing: FoxySpacing.sm,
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
              spacing: FoxySpacing.sm,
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
              spacing: FoxySpacing.sm,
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
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: _miscValueLabel(effectValue, auraValue),
                    child: _MiscValueInput(
                      title:
                          '$title · ${_miscValueLabel(effectValue, auraValue)}',
                      placeholder: 'EffectMiscValue$i',
                      controller: miscValueCtrl,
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
                      controller: miscValueBCtrl,
                      options: miscBOptions,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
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
                    label: '连击点数',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectPointsPerCombo$i',
                      controller: comboCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '物品类型',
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
              spacing: FoxySpacing.sm,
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
    return switch (effect) {
      6 => switch (aura) {
        30 => '技能步进值',
        174 => '属性ID',
        _ => '杂项值B',
      },
      _ => '杂项值B',
    };
  }

  /// Returns the enum options for MiscValueB
  _MiscValueOptions? _miscValueBOptions(int effect, int aura) {
    if (effect == 0) return null;
    return switch (effect) {
      6 => switch (aura) {
        174 => _MiscValueEnumPicker(
          SpellEnums.statsEnumOptions,
        ), // MOD_SPELL_DAMAGE_OF_STAT_PERCENT — uses the Stats enum!
        _ => null,
      },
      _ => null,
    };
  }

  /// Returns the dynamic MiscValue label for the Effect/EffectAura pair
  String _miscValueLabel(int effect, int aura) {
    if (effect == 0) return '杂项值';
    switch (effect) {
      case 6: // APPLY_AURA - decided by Aura
        return switch (aura) {
          13 || 87 || 174 || 237 || 238 => '法术类型掩码',
          22 || 83 => '抗性类型',
          29 || 137 || 175 || 182 || 212 || 268 => '属性ID',
          30 || 98 => '技能ID',
          31 => '速度类型',
          36 => '变形形态',
          75 => '语言ID',
          78 => '坐骑显示ID',
          82 => '水下呼吸类型',
          99 => '攻击强度类型',
          107 || 108 => 'SpellModOp',
          287 => '偏转几率%',
          _ => '杂项值',
        };
      case 24:
        return '物品ID';
      case 28:
        return '生物ID';
      case 30:
        return '能量类型';
      case 36:
        return '法术ID';
      case 38:
        return '驱散掩码';
      case 44:
        return '技能ID';
      case 56:
        return '宠物ID';
      case 64:
        return '触发法术ID';
      case 74:
        return '雕文ID';
      case 77:
        return '脚本参数';
      case 80:
        return '连击点数';
      case 83:
        return '决斗类型';
      case 118:
        return '技能ID';
      default:
        return '杂项值';
    }
  }

  /// Returns the enum options for MiscValue.
  _MiscValueOptions? _miscValueOptions(int effect, int aura) {
    if (effect == 0) return null;
    if (effect == 6) {
      return switch (aura) {
        13 || 87 || 174 || 237 || 238 => _MiscValueFlagPicker(
          SpellFlags.spellSchoolMaskOptions,
        ), // school mask → FlagPicker!
        22 || 83 => _MiscValueEnumPicker(
          CreatureEnums.damageSchoolOptions,
        ), // single resistance → enum picker
        29 || 137 || 175 || 182 || 212 || 268 => _MiscValueEnumPicker(
          SpellEnums.statTypeOptions,
        ), // single stat → enum picker
        30 || 98 => null, // spell ID → number
        31 => _MiscValueEnumPicker(SpellEnums.speedTypeOptions),
        36 => _MiscValueEnumPicker(SpellEnums.shapeshiftFormOptions),
        99 => _MiscValueEnumPicker(SpellEnums.attackPowerTypeOptions),
        107 || 108 => _MiscValueEnumPicker(SpellEnums.spellModOpOptions),
        _ => null,
      };
    }
    return switch (effect) {
      30 => _MiscValueEnumPicker(
        SpellEnums.energizePowerTypeOptions,
      ), // ENERGIZE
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

/// Dynamically switches between number input / EnumPicker / FlagPicker by
/// context.
///
/// The data source is always the VM's [IntFieldController]; Enum/Flag
/// modes use a local adapter controller that writes the int back through a
/// listener.
class _MiscValueInput extends StatefulWidget {
  final String title;
  final IntFieldController controller;
  final _MiscValueOptions? options;
  final String placeholder;

  const _MiscValueInput({
    required this.title,
    required this.placeholder,
    required this.controller,
    this.options,
  });

  @override
  State<_MiscValueInput> createState() => _MiscValueInputState();
}

class _MiscValueInputState extends State<_MiscValueInput> {
  EnumFieldController<int>? _enumController;
  FlagFieldController? _flagController;

  bool get _isEnumMode => widget.options is _MiscValueEnumPicker;

  bool get _isFlagMode => widget.options is _MiscValueFlagPicker;

  @override
  Widget build(BuildContext context) {
    if (_isFlagMode) {
      return FoxyFlagPicker(
        controller: _flagController!,
        flags: (widget.options! as _MiscValueFlagPicker).flags,
        title: '杂项值',
        placeholder: widget.placeholder,
      );
    }
    if (_isEnumMode) {
      return FoxyEnumPicker<int>(
        title: widget.title,
        controller: _enumController!,
        options: (widget.options! as _MiscValueEnumPicker).items,
        placeholder: widget.placeholder,
      );
    }
    if (widget.options is _MiscValueEntityPicker) {
      final options = widget.options! as _MiscValueEntityPicker;
      return FoxyEntityPicker<BriefGlyphPropertyEntity>(
        controller: widget.controller,
        delegate: options.delegate,
        placeholder: widget.placeholder,
      );
    }
    return FoxyNumberInput<int>(
      placeholder: widget.placeholder,
      controller: widget.controller,
    );
  }

  @override
  void didUpdateWidget(_MiscValueInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options.runtimeType != widget.options.runtimeType ||
        oldWidget.controller != widget.controller) {
      _disposeAdapters();
      _ensureAdapters();
    }
  }

  @override
  void dispose() {
    _disposeAdapters();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _ensureAdapters();
  }

  void _disposeAdapters() {
    _enumController?.removeListener(_onEnumChanged);
    _enumController?.dispose();
    _enumController = null;
    _flagController?.removeListener(_onFlagChanged);
    _flagController?.dispose();
    _flagController = null;
  }

  void _ensureAdapters() {
    if (_isEnumMode && _enumController == null) {
      _enumController = EnumFieldController<int>(fallback: 0);
      _enumController!.init(widget.controller.collect());
      _enumController!.addListener(_onEnumChanged);
    }
    if (_isFlagMode && _flagController == null) {
      _flagController = FlagFieldController();
      _flagController!.init(widget.controller.collect());
      _flagController!.addListener(_onFlagChanged);
    }
  }

  void _onEnumChanged() {
    final enumController = _enumController;
    if (enumController == null) return;
    widget.controller.init(enumController.collect());
  }

  void _onFlagChanged() {
    final flag = _flagController;
    if (flag == null) return;
    widget.controller.init(flag.collect());
  }
}

/// Tri-state input modes for MiscValue.
sealed class _MiscValueOptions {
  const _MiscValueOptions();
}
