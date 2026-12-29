import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_bonus_data_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
      onSave: viewModel.persist,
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
                  title: context.t.modules.spell.titles.spellBonuses,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.entry,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.entryController,
                            placeholder: 'entry',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.comments,
                          child: FoxyStringInput(
                            controller: viewModel.commentsController,
                            placeholder: 'comments',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.directBonus,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.directBonusController,
                            placeholder: 'direct_bonus',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.dotBonus,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.dotBonusController,
                            placeholder: 'dot_bonus',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.apBonus,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.apBonusController,
                            placeholder: 'ap_bonus',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.apDotBonus,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.apDotBonusController,
                            placeholder: 'ap_dot_bonus',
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
