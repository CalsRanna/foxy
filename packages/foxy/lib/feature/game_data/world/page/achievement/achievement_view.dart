import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/achievement_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class AchievementView extends StatelessWidget {
  final AchievementDetailViewModel viewModel;

  const AchievementView({super.key, required this.viewModel});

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
            _buildBasicInfoCard(context),
            _buildLocaleTextCard(context),
            _buildOtherCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicInfoCard(BuildContext context) {
    final idInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final factionInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.faction,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.achievement.fields.faction,
        controller: viewModel.factionController,
        options: AchievementConstants.achievementFactionOptions,
        placeholder: 'Faction',
      ),
    );
    final instanceIdInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.instanceID,
      child: FoxyEntityPicker(
        placeholder: 'Instance_ID',
        controller: viewModel.instanceIdController,
        delegate: ReferenceEntityPickerDelegates.map,
      ),
    );
    final supercedesInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.supercedes,
      child: FoxyEntityPicker(
        placeholder: 'Supercedes',
        controller: viewModel.supercedesController,
        delegate: WorldEntityPickerDelegates.achievement,
      ),
    );

    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [idInput, factionInput, instanceIdInput, supercedesInput],
        ),
      ],
    );
  }

  Widget _buildLocaleTextCard(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.achievement.titles.localisedText,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.titleLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.titleLangZhCNController,
                    title:
                        context.t.modules.achievement.titles.localizingTitles,
                    placeholder: 'Title_lang_zhCN',
                    delegate: WorldLocalePickerDelegates.dbcAchievementTitle,
                    onSaved: viewModel.applyTitleLocales,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.descriptionLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.descriptionLangZhCNController,
                    title: context
                        .t
                        .modules
                        .achievement
                        .titles
                        .localizeDescription,
                    placeholder: 'Description_lang_zhCN',
                    delegate:
                        WorldLocalePickerDelegates.dbcAchievementDescription,
                    onSaved: viewModel.applyDescriptionLocales,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.rewardLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.rewardLangZhCNController,
                    title: context
                        .t
                        .modules
                        .achievement
                        .titles
                        .rewardTextTranslations,
                    placeholder: 'Reward_lang_zhCN',
                    delegate: WorldLocalePickerDelegates.dbcAchievementReward,
                    onSaved: viewModel.applyRewardLocales,
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOtherCard(BuildContext context) {
    final categoryInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.category,
      child: FoxyEntityPicker(
        placeholder: 'Category',
        controller: viewModel.categoryController,
        delegate: WorldEntityPickerDelegates.achievementCategory,
      ),
    );
    final pointsInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.points,
      child: FoxyNumberInput<int>(
        placeholder: 'Points',
        controller: viewModel.pointsController,
      ),
    );
    final uiOrderInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.uiOrder,
      child: FoxyNumberInput<int>(
        placeholder: 'Ui_order',
        controller: viewModel.uiOrderController,
      ),
    );
    final flagsInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.achievementFlags,
      child: FoxyFlagPicker(
        placeholder: 'Flags',
        controller: viewModel.flagsController,
        flags: AchievementConstants.achievementFlagOptions,
        title: context.t.modules.achievement.fields.achievementFlags,
      ),
    );
    final iconIdInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.iconID,
      child: FoxyEntityPicker(
        placeholder: 'IconID',
        controller: viewModel.iconIdController,
        delegate: SpellEntityPickerDelegates.spellIcon,
      ),
    );
    final minimumCriteriaInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.minimumcriteria,
      child: FoxyNumberInput<int>(
        placeholder: 'Minimum_criteria',
        controller: viewModel.minimumCriteriaController,
      ),
    );
    final sharesCriteriaInput = FoxyFormItem(
      label: context.t.modules.achievement.fields.sharescriteria,
      child: FoxyEntityPicker(
        placeholder: 'Shares_criteria',
        controller: viewModel.sharesCriteriaController,
        delegate: WorldEntityPickerDelegates.achievement,
      ),
    );

    return FoxyFormSection(
      title: context.t.modules.achievement.titles.other,
      children: [
        FoxyFormRow.detail(
          children: [categoryInput, pointsInput, uiOrderInput, flagsInput],
        ),
        FoxyFormRow.detail(
          children: [iconIdInput, minimumCriteriaInput, sharesCriteriaInput],
        ),
      ],
    );
  }
}
