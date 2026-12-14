import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_bonus_data_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class SpellBonusDataView extends StatefulWidget {
  final int spellId;

  const SpellBonusDataView({super.key, required this.spellId});

  @override
  State<SpellBonusDataView> createState() => _SpellBonusDataViewState();
}

class _SpellBonusDataViewState extends State<SpellBonusDataView> {
  final viewModel = GetIt.instance.get<SpellBonusDataLinkedDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (context) {
          viewModel.entity.value;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingLg,
              children: [
                FoxyFormSection(
                  title: '法术加成',
                  children: [
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '编号',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.entryController,
                              placeholder: 'entry',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '备注',
                            child: FoxyStringInput(
                              controller: viewModel.commentsController,
                              placeholder: 'comments',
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
                            label: '直接法强系数',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.directBonusController,
                              placeholder: 'direct_bonus',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: 'DOT 法强系数',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.dotBonusController,
                              placeholder: 'dot_bonus',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '直接攻强系数',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.apBonusController,
                              placeholder: 'ap_bonus',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: 'DOT 攻强系数',
                            child: FoxyNumberInput<double>(
                              controller: viewModel.apDotBonusController,
                              placeholder: 'ap_dot_bonus',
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
  void didUpdateWidget(covariant SpellBonusDataView oldWidget) {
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
