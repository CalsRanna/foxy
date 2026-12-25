import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_enchant_proc_data_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Enchantment proc configuration sub-tab (`spell_enchant_proc_data`).
class SpellEnchantProcDataView extends StatefulWidget {
  final int enchantmentId;

  const SpellEnchantProcDataView({super.key, required this.enchantmentId});

  @override
  State<SpellEnchantProcDataView> createState() =>
      _SpellEnchantProcDataViewState();
}

class _SpellEnchantProcDataViewState extends State<SpellEnchantProcDataView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<SpellEnchantProcDataLinkedDetailViewModel>();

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
                  title: '附魔触发配置',
                  children: [
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '附魔编号',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.entryController,
                              placeholder: 'entry',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '自定几率(%)',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.customChanceController,
                              placeholder: 'customChance',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '每分钟触发',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.ppmChanceController,
                              placeholder: 'PPMChance',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '命中结果掩码',
                            child: FoxyFlagPicker(
                              controller: viewModel.procExController,
                              flags: SpellFlags.spellProcHitMaskOptions,
                              title: '命中结果掩码',
                              placeholder: 'procEx',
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
                            label: '附魔触发属性',
                            child: FoxyFlagPicker(
                              controller: viewModel.attributeMaskController,
                              flags: SpellFlags.enchantProcAttributeMaskOptions,
                              title: '附魔触发属性',
                              placeholder: 'attributeMask',
                            ),
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                        const Expanded(child: SizedBox()),
                        const Expanded(child: SizedBox()),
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
  void didUpdateWidget(covariant SpellEnchantProcDataView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.enchantmentId != widget.enchantmentId) {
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
      await viewModel.initSignals(linkKey: widget.enchantmentId);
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
