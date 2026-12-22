import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_proc_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Spell aura proc configuration sub-tab (`spell_proc`).
class SpellProcView extends StatefulWidget {
  final int spellId;

  const SpellProcView({super.key, required this.spellId});

  @override
  State<SpellProcView> createState() => _SpellProcViewState();
}

class _SpellProcViewState extends State<SpellProcView> with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellProcLinkedDetailViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (_) {
          viewModel.entity.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingLg,
              children: [
                FoxyFormSection(
                  title: '基础过滤',
                  children: [
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '法术编号',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.spellIdController,
                              placeholder: 'SpellId',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '法术学派掩码',
                            child: FoxyFlagPicker(
                              controller: viewModel.schoolMaskController,
                              flags: SpellFlags.spellSchoolMaskOptions,
                              title: '法术学派掩码',
                              placeholder: 'SchoolMask',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '法术族',
                            child: FoxyEnumPicker<int>(
                              title: '法术族',
                              controller: viewModel.spellFamilyNameController,
                              options: SpellEnums.spellFamilyNameOptions,
                              placeholder: 'SpellFamilyName',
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
                            label: '法术族掩码 0',
                            child: FoxyFlagPicker(
                              controller: viewModel.spellFamilyMask0Controller,
                              flags: SpellFlags.spellClassMaskBits,
                              title: '法术族掩码 0',
                              placeholder: 'SpellFamilyMask0',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '法术族掩码 1',
                            child: FoxyFlagPicker(
                              controller: viewModel.spellFamilyMask1Controller,
                              flags: SpellFlags.spellClassMaskBits,
                              title: '法术族掩码 1',
                              placeholder: 'SpellFamilyMask1',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '法术族掩码 2',
                            child: FoxyFlagPicker(
                              controller: viewModel.spellFamilyMask2Controller,
                              flags: SpellFlags.spellClassMaskBits,
                              title: '法术族掩码 2',
                              placeholder: 'SpellFamilyMask2',
                            ),
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '触发条件',
                  children: [
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '触发标志',
                            child: ShadTooltip(
                              builder: (_) => const Text(
                                '若“击杀目标”仅限能提供经验或荣誉的目标，\n'
                                '请在“触发属性掩码”中勾选“需要经验或荣誉目标”。',
                              ),
                              child: FoxyFlagPicker(
                                controller: viewModel.procFlagsController,
                                flags: SpellFlags.spellProcFlagsOptions,
                                title: '触发标志',
                                placeholder: 'ProcFlags',
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '法术类型掩码',
                            child: FoxyFlagPicker(
                              controller: viewModel.spellTypeMaskController,
                              flags: SpellFlags.spellProcTypeMaskOptions,
                              title: '法术类型掩码',
                              placeholder: 'SpellTypeMask',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '施法阶段掩码',
                            child: FoxyFlagPicker(
                              controller: viewModel.spellPhaseMaskController,
                              flags: SpellFlags.spellProcPhaseMaskOptions,
                              title: '施法阶段掩码',
                              placeholder: 'SpellPhaseMask',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '命中结果掩码',
                            child: FoxyFlagPicker(
                              controller: viewModel.hitMaskController,
                              flags: SpellFlags.spellProcHitMaskOptions,
                              title: '命中结果掩码',
                              placeholder: 'HitMask',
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
                            label: '触发属性掩码',
                            child: FoxyFlagPicker(
                              controller: viewModel.attributesMaskController,
                              flags: SpellFlags.spellProcAttributesMaskOptions,
                              title: '触发属性掩码',
                              placeholder: 'AttributesMask',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '禁用效果掩码',
                            child: FoxyFlagPicker(
                              controller:
                                  viewModel.disableEffectsMaskController,
                              flags:
                                  SpellFlags.spellProcDisableEffectsMaskOptions,
                              title: '禁用效果掩码',
                              placeholder: 'DisableEffectsMask',
                            ),
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                        const Expanded(child: SizedBox()),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '几率与冷却',
                  children: [
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '每分钟触发',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.procsPerMinuteController,
                              placeholder: 'ProcsPerMinute',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '固定几率',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.chanceController,
                              placeholder: 'Chance',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '内置冷却(ms)',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.cooldownController,
                              placeholder: 'Cooldown',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '充能次数',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.chargesController,
                              placeholder: 'Charges',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void didUpdateWidget(covariant SpellProcView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spellId != widget.spellId) {
      _initialize();
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(linkKey: widget.spellId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
