import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_enchant_proc_data_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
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
                  title: context
                      .t
                      .modules
                      .spellItemEnchantment
                      .titles
                      .auxiliaryTriggerConfiguration,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .spellItemEnchantment
                              .fields
                              .entry,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.entryController,
                            placeholder: 'entry',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .spellItemEnchantment
                              .fields
                              .customChance,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.customChanceController,
                            placeholder: 'customChance',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .spellItemEnchantment
                              .fields
                              .ppmChance,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.ppmChanceController,
                            placeholder: 'PPMChance',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .spellItemEnchantment
                              .fields
                              .procEx,
                          child: FoxyFlagPicker(
                            controller: viewModel.procExController,
                            flags: SpellFlags.spellProcHitMaskOptions,
                            title: context
                                .t
                                .modules
                                .spellItemEnchantment
                                .fields
                                .procEx,
                            placeholder: 'procEx',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .spellItemEnchantment
                              .fields
                              .attributeMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.attributeMaskController,
                            flags: SpellFlags.enchantProcAttributeMaskOptions,
                            title: context
                                .t
                                .modules
                                .spellItemEnchantment
                                .fields
                                .attributeMask,
                            placeholder: 'attributeMask',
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
