import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_line_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SkillLineView extends StatelessWidget {
  final SkillLineDetailViewModel viewModel;

  const SkillLineView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final categoryIdInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.categoryId,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.skillLineCategory,
        controller: viewModel.categoryIdController,
        placeholder: 'CategoryID',
      ),
    );
    final skillCostsIdInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.skillCostsID,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.skillCostsData,
        placeholder: 'SkillCostsID',
        controller: viewModel.skillCostsIdController,
      ),
    );
    final spellIconIdInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.spellIconId,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellIcon,
        controller: viewModel.spellIconIdController,
        placeholder: 'SpellIconID',
      ),
    );
    final canLinkInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.canLink,
      child: FoxyNumberInput<int>(
        placeholder: 'CanLink',
        controller: viewModel.canLinkController,
      ),
    );

    // === Localized text (main form shows zhCN; globe button edits 16
    // languages) ===
    final displayNameInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.displayNameLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: viewModel.displayNameLangZhCNController,
            title: context.t.modules.skillLine.titles.skillLineNameTranslations,
            placeholder: 'DisplayName_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSkillLineDisplayName,
            onSaved: viewModel.applyDisplayNameLocales,
          );
        },
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.descriptionLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: viewModel.descriptionLangZhCNController,
            title: context
                .t
                .modules
                .skillLine
                .titles
                .skillLineDescriptionTranslations,
            placeholder: 'Description_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSkillLineDescription,
            onSaved: viewModel.applyDescriptionLocales,
          );
        },
      ),
    );
    final alternateVerbInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.alternateVerbLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: viewModel.alternateVerbLangZhCNController,
            title:
                context.t.modules.skillLine.titles.alternativeVerbLocalisation,
            placeholder: 'AlternateVerb_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSkillLineAlternateVerb,
            onSaved: viewModel.applyAlternateVerbLocales,
          );
        },
      ),
    );
    final displayNameLangFlagsInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.displayNamelangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'DisplayName_lang_Flags',
        controller: viewModel.displayNameLangFlagsController,
      ),
    );
    final descriptionLangFlagsInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.descriptionlangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'Description_lang_Flags',
        controller: viewModel.descriptionLangFlagsController,
      ),
    );
    final alternateVerbLangFlagsInput = FoxyFormItem(
      label: context.t.modules.skillLine.fields.alternateVerblangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'AlternateVerb_lang_Flags',
        controller: viewModel.alternateVerbLangFlagsController,
      ),
    );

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
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [
                    idInput,
                    displayNameInput,
                    categoryIdInput,
                    spellIconIdInput,
                  ],
                ),
                FoxyFormRow.detail(children: [skillCostsIdInput, canLinkInput]),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.skillLine.titles.localisedText,
              children: [
                FoxyFormRow.detail(
                  children: [descriptionInput, alternateVerbInput],
                ),
                FoxyFormRow.detail(
                  children: [
                    displayNameLangFlagsInput,
                    descriptionLangFlagsInput,
                    alternateVerbLangFlagsInput,
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
