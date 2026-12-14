import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_line_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SkillLineView extends StatelessWidget {
  final SkillLineDetailViewModel viewModel;

  const SkillLineView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final categoryIdInput = FoxyFormItem(
      label: '分类',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.skillLineCategory,
        controller: viewModel.categoryIdController,
        placeholder: 'CategoryID',
      ),
    );
    final skillCostsIdInput = FoxyFormItem(
      label: '成本',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.skillCostsData,
        placeholder: 'SkillCostsID',
        controller: viewModel.skillCostsIdController,
      ),
    );
    final spellIconIdInput = FoxyFormItem(
      label: '图标',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellIcon,
        controller: viewModel.spellIconIdController,
        placeholder: 'SpellIconID',
      ),
    );
    final canLinkInput = FoxyFormItem(
      label: '可链接',
      child: FoxyNumberInput<int>(
        placeholder: 'CanLink',
        controller: viewModel.canLinkController,
      ),
    );

    // === Localized text (main form shows zhCN; globe button edits 16
    // languages) ===
    final displayNameInput = FoxyFormItem(
      label: '名称',
      child: SignalBuilder(
        builder: (_) {
          final entry = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: viewModel.displayNameLangZhCNController,
            title: '专业技能名称本地化',
            placeholder: 'DisplayName_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSkillLineDisplayName,
            onSaved: viewModel.applyDisplayNameLocales,
          );
        },
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: '描述',
      child: SignalBuilder(
        builder: (_) {
          final entry = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: viewModel.descriptionLangZhCNController,
            title: '专业技能描述本地化',
            placeholder: 'Description_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSkillLineDescription,
            onSaved: viewModel.applyDescriptionLocales,
          );
        },
      ),
    );
    final alternateVerbInput = FoxyFormItem(
      label: '备选动词',
      child: SignalBuilder(
        builder: (_) {
          final entry = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: viewModel.alternateVerbLangZhCNController,
            title: '备选动词本地化',
            placeholder: 'AlternateVerb_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSkillLineAlternateVerb,
            onSaved: viewModel.applyAlternateVerbLocales,
          );
        },
      ),
    );
    final displayNameLangFlagsInput = FoxyFormItem(
      label: '名称语言标志',
      child: FoxyNumberInput<int>(
        placeholder: 'DisplayName_lang_Flags',
        controller: viewModel.displayNameLangFlagsController,
      ),
    );
    final descriptionLangFlagsInput = FoxyFormItem(
      label: '描述语言标志',
      child: FoxyNumberInput<int>(
        placeholder: 'Description_lang_Flags',
        controller: viewModel.descriptionLangFlagsController,
      ),
    );
    final alternateVerbLangFlagsInput = FoxyFormItem(
      label: '动词语言标志',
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
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(
              title: '基本信息',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: idInput),
                    Expanded(child: displayNameInput),
                    Expanded(child: categoryIdInput),
                    Expanded(child: spellIconIdInput),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: skillCostsIdInput),
                    Expanded(child: canLinkInput),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '本地化文本',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: descriptionInput),
                    Expanded(child: alternateVerbInput),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: displayNameLangFlagsInput),
                    Expanded(child: descriptionLangFlagsInput),
                    Expanded(child: alternateVerbLangFlagsInput),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
