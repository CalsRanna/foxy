import 'package:flutter/material.dart';
import 'package:foxy/entity/achievement_criteria_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/achievement_criteria_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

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
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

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
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: DialogUtil.width),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '编号',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.idController,
                    placeholder: 'ID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '成就 ID',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.achievementIdController,
                    placeholder: 'Achievement_ID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '条件类型',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.typeController,
                    placeholder: 'Type',
                  ),
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '目标资源',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.assetIdController,
                    placeholder: 'Asset_ID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '数量',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.quantityController,
                    placeholder: 'Quantity',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '排序',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.uiOrderController,
                    placeholder: 'Ui_order',
                  ),
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '条件标志',
                  child: FoxyFlagPicker(
                    controller: viewModel.flagsController,
                    flags: AchievementConstants.achievementCriteriaFlagOptions,
                    title: '条件标志',
                    placeholder: 'Flags',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '描述',
                  child: SignalBuilder(
                    builder: (_) => FoxyLocalePicker(
                      entry: viewModel.editingKey.value?.id,
                      controller: viewModel.descriptionLangZhCNController,
                      title: '成就条件描述本地化',
                      placeholder: 'Description_lang_zhCN',
                      delegate: FoxyLocalePickerDelegates
                          .dbcAchievementCriteriaDescription,
                      onSaved: viewModel.applyDescriptionLocales,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '语言标志',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.descriptionLangFlagsController,
                    placeholder: 'Description_lang_Flags',
                  ),
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '开始事件',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.startEventController,
                    placeholder: 'Start_event',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '开始资源',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.startAssetController,
                    placeholder: 'Start_asset',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '失败事件',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.failEventController,
                    placeholder: 'Fail_event',
                  ),
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '失败资源',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.failAssetController,
                    placeholder: 'Fail_asset',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '计时事件',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.timerStartEventController,
                    placeholder: 'Timer_start_event',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '计时资源',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.timerAssetIdController,
                    placeholder: 'Timer_asset_ID',
                  ),
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '计时时长',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.timerTimeController,
                    placeholder: 'Timer_time',
                  ),
                ),
              ),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTable() {
    final createButton = ShadButton(
      onPressed: _showCreateDialog,
      child: const Text('新增'),
    );
    final toolbar = Row(
      children: [
        createButton,
        const Spacer(),
        FoxyPagination(
          page: viewModel.page.value,
          pageSize: 50,
          total: viewModel.total.value,
          onChange: viewModel.paginate,
        ),
      ],
    );
    final table = FoxyDataTable<BriefAchievementCriteriaEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
      rows: viewModel.items.value,
      columns: [
        FoxyTableColumn.fixed(
          label: '编号',
          width: 120,
          cell: (_, item) => Text(item.id.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '类型',
          width: 120,
          cell: (_, item) => Text(item.type.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '目标资源',
          width: 120,
          cell: (_, item) => Text(item.assetId.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '数量',
          width: 120,
          cell: (_, item) => Text(item.quantity.toString()),
        ),
        FoxyTableColumn.flex(
          label: '描述',
          cell: (_, item) => Text(
            item.descriptionLangZhCN.isNotEmpty
                ? item.descriptionLangZhCN
                : '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '排序',
          width: 120,
          cell: (_, item) => Text(item.uiOrder.toString()),
        ),
      ],
      onRowDoubleTap: (item) async {
        viewModel.selectedKey.value = item.key;
        if (!await _load(item.key)) return;
        if (!mounted) return;
        _showEditDialog();
      },
      onRowSecondaryTapDownWithDetails: (item, details) {
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () async {
                viewModel.selectedKey.value = item.key;
                if (!await _load(item.key)) return;
                if (!mounted) return;
                _showEditDialog();
              },
              child: const Text('编辑'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.copy, size: 16),
              onPressed: () {
                viewModel.selectedKey.value = item.key;
                _copy(item.key);
              },
              child: const Text('复制'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.trash, size: 16),
              onPressed: () {
                viewModel.selectedKey.value = item.key;
                _destroy(item.key);
              },
              child: const Text('删除'),
            ),
          ],
        );
      },
    );

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(spacing: 16, children: [toolbar, table]),
    );
  }

  Future<void> _copy(AchievementCriteriaKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条记录吗？',
      confirmText: '复制',
    );
    if (!confirmed) return;
    try {
      await viewModel.copy(key);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(AchievementCriteriaKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<bool> _load(AchievementCriteriaKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      }
      return false;
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('创建失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '新增达成条件',
        description: '为成就新增一条达成条件记录',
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
        title: '编辑达成条件',
        description: '编辑选中的成就达成条件记录',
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
