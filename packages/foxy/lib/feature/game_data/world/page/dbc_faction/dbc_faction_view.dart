import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class DbcFactionView extends StatelessWidget {
  final DbcFactionDetailViewModel viewModel;

  const DbcFactionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(context),
            _buildParentSection(context),
            _buildReputationSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.nameLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.nameLangZhCNController,
                    title:
                        context.t.modules.dbcFaction.titles.localizeCampNames,
                    placeholder: 'Name_lang_zhCN',
                    delegate: WorldLocalePickerDelegates.dbcFactionName,
                    onSaved: viewModel.applyNameLocales,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.parentFactionId,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.parentFactionIdController,
                placeholder: 'ParentFactionID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.reputationIndex,
              child: FoxyNumberInput<int>(
                controller: viewModel.reputationIndexController,
                placeholder: 'ReputationIndex',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.descriptionLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.descriptionLangZhCNController,
                    title: context
                        .t
                        .modules
                        .dbcFaction
                        .titles
                        .factionDescriptionTranslations,
                    placeholder: 'Description_lang_zhCN',
                    delegate: WorldLocalePickerDelegates.dbcFactionDescription,
                    onSaved: viewModel.applyDescriptionLocales,
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildParentSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.dbcFaction.titles.fatherCamping,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.parentFactionMod0,
              child: FoxyNumberInput<double>(
                controller: viewModel.parentFactionMod0Controller,
                placeholder: 'ParentFactionMod0',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.parentFactionMod1,
              child: FoxyNumberInput<double>(
                controller: viewModel.parentFactionMod1Controller,
                placeholder: 'ParentFactionMod1',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.parentFactionCap0,
              child: FoxyNumberInput<int>(
                controller: viewModel.parentFactionCap0Controller,
                placeholder: 'ParentFactionCap0',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFaction.fields.parentFactionCap1,
              child: FoxyNumberInput<int>(
                controller: viewModel.parentFactionCap1Controller,
                placeholder: 'ParentFactionCap1',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReputationSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.dbcFaction.titles.initialRevealConfiguration,
      children: [
        _reputationRow(
          context,
          0,
          raceController: viewModel.reputationRaceMask0Controller,
          classController: viewModel.reputationClassMask0Controller,
          baseController: viewModel.reputationBase0Controller,
          flagsController: viewModel.reputationFlags0Controller,
        ),
        _reputationRow(
          context,
          1,
          raceController: viewModel.reputationRaceMask1Controller,
          classController: viewModel.reputationClassMask1Controller,
          baseController: viewModel.reputationBase1Controller,
          flagsController: viewModel.reputationFlags1Controller,
        ),
        _reputationRow(
          context,
          2,
          raceController: viewModel.reputationRaceMask2Controller,
          classController: viewModel.reputationClassMask2Controller,
          baseController: viewModel.reputationBase2Controller,
          flagsController: viewModel.reputationFlags2Controller,
        ),
        _reputationRow(
          context,
          3,
          raceController: viewModel.reputationRaceMask3Controller,
          classController: viewModel.reputationClassMask3Controller,
          baseController: viewModel.reputationBase3Controller,
          flagsController: viewModel.reputationFlags3Controller,
        ),
      ],
    );
  }

  Widget _reputationRow(
    BuildContext context,
    int slot, {
    required TextBackedFieldController<int> raceController,
    required TextBackedFieldController<int> classController,
    required NumberFieldController<int> baseController,
    required TextBackedFieldController<int> flagsController,
  }) {
    final raceLabel = switch (slot) {
      0 => context.t.modules.dbcFaction.fields.raceMask0,
      1 => context.t.modules.dbcFaction.fields.raceMask1,
      2 => context.t.modules.dbcFaction.fields.raceMask2,
      _ => context.t.modules.dbcFaction.fields.raceMask3,
    };
    final classLabel = switch (slot) {
      0 => context.t.modules.dbcFaction.fields.classMask0,
      1 => context.t.modules.dbcFaction.fields.classMask1,
      2 => context.t.modules.dbcFaction.fields.classMask2,
      _ => context.t.modules.dbcFaction.fields.classMask3,
    };
    final baseLabel = switch (slot) {
      0 => context.t.modules.dbcFaction.fields.value0,
      1 => context.t.modules.dbcFaction.fields.value1,
      2 => context.t.modules.dbcFaction.fields.value2,
      _ => context.t.modules.dbcFaction.fields.value3,
    };
    final flagsLabel = switch (slot) {
      0 => context.t.modules.dbcFaction.fields.value02,
      1 => context.t.modules.dbcFaction.fields.value12,
      2 => context.t.modules.dbcFaction.fields.value22,
      _ => context.t.modules.dbcFaction.fields.value32,
    };
    return FoxyFormRow.detail(
      children: [
        FoxyFormItem(
          label: raceLabel,
          child: FoxyFlagPicker(
            title: raceLabel,
            controller: raceController,
            flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
            placeholder: 'ReputationRaceMask$slot',
          ),
        ),
        FoxyFormItem(
          label: classLabel,
          child: FoxyFlagPicker(
            title: classLabel,
            controller: classController,
            flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
            placeholder: 'ReputationClassMask$slot',
          ),
        ),
        FoxyFormItem(
          label: baseLabel,
          child: FoxyNumberInput<int>(
            controller: baseController,
            placeholder: 'ReputationBase$slot',
          ),
        ),
        FoxyFormItem(
          label: flagsLabel,
          child: FoxyFlagPicker(
            title: flagsLabel,
            controller: flagsController,
            flags: FactionConstants.reputationFlags,
            placeholder: 'ReputationFlags$slot',
          ),
        ),
      ],
    );
  }
}
