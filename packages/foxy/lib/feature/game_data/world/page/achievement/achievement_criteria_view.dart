import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_criteria_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/achievement_criteria_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// Achievement criteria sub-tab (`dbc_achievement_criteria`).
class AchievementCriteriaView extends StatefulWidget {
  final int achievementId;

  const AchievementCriteriaView({super.key, required this.achievementId});

  @override
  State<AchievementCriteriaView> createState() =>
      _AchievementCriteriaViewState();
}

class _AchievementCriteriaViewState extends State<AchievementCriteriaView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<AchievementCriteriaLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant AchievementCriteriaView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.achievementId != widget.achievementId) {
      viewModel.setLinkKey(widget.achievementId);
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
    viewModel.initSignals(linkKey: widget.achievementId);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.achievementId,
              child: FoxyNumberInput<int>(
                controller: viewModel.achievementIdController,
                placeholder: 'Achievement_ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.type,
              child: FoxyNumberInput<int>(
                controller: viewModel.typeController,
                placeholder: 'Type',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.assetId,
              child: FoxyNumberInput<int>(
                controller: viewModel.assetIdController,
                placeholder: 'Asset_ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.quantity,
              child: FoxyNumberInput<int>(
                controller: viewModel.quantityController,
                placeholder: 'Quantity',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.uiOrder,
              child: FoxyNumberInput<int>(
                controller: viewModel.uiOrderController,
                placeholder: 'Ui_order',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.flags,
              child: FoxyFlagPicker(
                controller: viewModel.flagsController,
                flags: AchievementConstants.achievementCriteriaFlagOptions,
                title: context.t.modules.achievement.fields.flags,
                placeholder: 'Flags',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.descriptionLangZhCN,
              child: SignalBuilder(
                builder: (_) => FoxyLocalePicker(
                  entry: viewModel.editingKey.value?.id,
                  controller: viewModel.descriptionLangZhCNController,
                  title: context
                      .t
                      .modules
                      .achievement
                      .titles
                      .localizationOfTheConditionOfAchievement,
                  placeholder: 'Description_lang_zhCN',
                  delegate: WorldLocalePickerDelegates
                      .dbcAchievementCriteriaDescription,
                  onSaved: viewModel.applyDescriptionLocales,
                ),
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.descriptionLangFlags,
              child: FoxyNumberInput<int>(
                controller: viewModel.descriptionLangFlagsController,
                placeholder: 'Description_lang_Flags',
              ),
            ),
          ],
        ),
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.achievement.conditionsAttachedAndTiming,
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.startEvent,
              child: FoxyNumberInput<int>(
                controller: viewModel.startEventController,
                placeholder: 'Start_event',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.startAsset,
              child: FoxyNumberInput<int>(
                controller: viewModel.startAssetController,
                placeholder: 'Start_asset',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.failEvent,
              child: FoxyNumberInput<int>(
                controller: viewModel.failEventController,
                placeholder: 'Fail_event',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.failAsset,
              child: FoxyNumberInput<int>(
                controller: viewModel.failAssetController,
                placeholder: 'Fail_asset',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.achievement.fields.timerStartEvent,
              child: FoxyNumberInput<int>(
                controller: viewModel.timerStartEventController,
                placeholder: 'Timer_start_event',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.timerAssetId,
              child: FoxyNumberInput<int>(
                controller: viewModel.timerAssetIdController,
                placeholder: 'Timer_asset_ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.achievement.fields.timerTime,
              child: FoxyNumberInput<int>(
                controller: viewModel.timerTimeController,
                placeholder: 'Timer_time',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable() {
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefAchievementCriteriaEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.achievement.columns.type,
            width: 120,
            cell: (_, item) => Text(item.type.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.achievement.columns.targetResources,
            width: 120,
            cell: (_, item) => Text(item.assetId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.achievement.columns.count,
            width: 120,
            cell: (_, item) => Text(item.quantity.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.description,
            cell: (_, item) => Text(
              item.descriptionLangZhCN.isNotEmpty
                  ? item.descriptionLangZhCN
                  : '-',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.achievement.columns.sort,
            width: 120,
            cell: (_, item) => Text(item.uiOrder.toString()),
          ),
        ],
        onRowDoubleTap: (item) async {
          if (!await _load(item.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(item.key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(AchievementCriteriaKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(AchievementCriteriaKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(AchievementCriteriaKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
        );
      }
      return false;
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.createFailed(FoxyExceptions.describe(error)),
      );
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.achievement.titles.addReachingConditions,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog() {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.achievement.titles.editCondition,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: true,
        ),
        child: _buildDialogForm(),
      ),
    );
  }
}
