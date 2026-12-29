import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_proc_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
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
                  title: context.t.modules.spell.titles.baseFilter,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.procBaseSpellId,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.spellIdController,
                            placeholder: 'SpellId',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.schoolMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.schoolMaskController,
                            flags: SpellFlags.spellSchoolMaskOptions,
                            title: context.t.modules.spell.fields.schoolMask,
                            placeholder: 'SchoolMask',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.spellFamilyName,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.spell.fields.spellClassSet,
                            controller: viewModel.spellFamilyNameController,
                            options: SpellEnums.spellFamilyNameOptions,
                            placeholder: 'SpellFamilyName',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label:
                              context.t.modules.spell.fields.spellFamilyMask0,
                          child: FoxyFlagPicker(
                            controller: viewModel.spellFamilyMask0Controller,
                            flags: SpellFlags.spellClassMaskBits,
                            title:
                                context.t.modules.spell.fields.spellFamilyMask0,
                            placeholder: 'SpellFamilyMask0',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.spell.fields.spellFamilyMask1,
                          child: FoxyFlagPicker(
                            controller: viewModel.spellFamilyMask1Controller,
                            flags: SpellFlags.spellClassMaskBits,
                            title:
                                context.t.modules.spell.fields.spellFamilyMask1,
                            placeholder: 'SpellFamilyMask1',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.spell.fields.spellFamilyMask2,
                          child: FoxyFlagPicker(
                            controller: viewModel.spellFamilyMask2Controller,
                            flags: SpellFlags.spellClassMaskBits,
                            title:
                                context.t.modules.spell.fields.spellFamilyMask2,
                            placeholder: 'SpellFamilyMask2',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: context.t.modules.spell.titles.triggerCondition,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.procFlags,
                          child: FoxyFlagPicker(
                            controller: viewModel.procFlagsController,
                            flags: SpellFlags.spellProcFlagsOptions,
                            title: context.t.modules.spell.fields.procTypeMask,
                            placeholder: 'ProcFlags',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.spellTypeMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.spellTypeMaskController,
                            flags: SpellFlags.spellProcTypeMaskOptions,
                            title: context.t.modules.spell.fields.spellTypeMask,
                            placeholder: 'SpellTypeMask',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.spellPhaseMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.spellPhaseMaskController,
                            flags: SpellFlags.spellProcPhaseMaskOptions,
                            title:
                                context.t.modules.spell.fields.spellPhaseMask,
                            placeholder: 'SpellPhaseMask',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.hitMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.hitMaskController,
                            flags: SpellFlags.spellProcHitMaskOptions,
                            title: context.t.modules.spell.fields.hitMask,
                            placeholder: 'HitMask',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.attributesMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.attributesMaskController,
                            flags: SpellFlags.spellProcAttributesMaskOptions,
                            title:
                                context.t.modules.spell.fields.attributesMask,
                            placeholder: 'AttributesMask',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.spell.fields.disableEffectsMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.disableEffectsMaskController,
                            flags:
                                SpellFlags.spellProcDisableEffectsMaskOptions,
                            title: context
                                .t
                                .modules
                                .spell
                                .fields
                                .disableEffectsMask,
                            placeholder: 'DisableEffectsMask',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: context.t.modules.spell.titles.chancesAndCooldowns,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.procsPerMinute,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.procsPerMinuteController,
                            placeholder: 'ProcsPerMinute',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.fixedChance,
                          child: FoxyNumberInput<double>(
                            controller: viewModel.chanceController,
                            placeholder: 'Chance',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.cooldown,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.cooldownController,
                            placeholder: 'Cooldown',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.charges,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.chargesController,
                            placeholder: 'Charges',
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
