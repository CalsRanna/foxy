import 'package:flutter/material.dart';
import 'package:foxy/entity/skill_race_class_info_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/skill_race_class_info_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Skill race/class restrictions sub-tab (`dbc_skill_race_class_info`).
class SkillRaceClassInfoView extends StatefulWidget {
  final int skillLineId;

  const SkillRaceClassInfoView({super.key, required this.skillLineId});

  @override
  State<SkillRaceClassInfoView> createState() => _SkillRaceClassInfoViewState();
}

class _SkillRaceClassInfoViewState extends State<SkillRaceClassInfoView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SkillRaceClassInfoLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant SkillRaceClassInfoView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.skillLineId != widget.skillLineId) {
      viewModel.setLinkKey(widget.skillLineId);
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
    viewModel.initSignals(linkKey: widget.skillLineId);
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
                  label: '专业技能',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.skillIdController,
                    placeholder: 'SkillID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '最低等级',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.minLevelController,
                    placeholder: 'MinLevel',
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
                  label: '种族掩码',
                  child: FoxyFlagPicker(
                    controller: viewModel.raceMaskController,
                    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                    title: '种族掩码',
                    placeholder: 'RaceMask',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '职业掩码',
                  child: FoxyFlagPicker(
                    controller: viewModel.classMaskController,
                    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                    title: '职业掩码',
                    placeholder: 'ClassMask',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '标志',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.flagsController,
                    placeholder: 'Flags',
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
                  label: '技能等级',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.skillTiers,
                    controller: viewModel.skillTierIdController,
                    placeholder: 'SkillTierID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '技能成本',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.skillCostsData,
                    controller: viewModel.skillCostIndexController,
                    placeholder: 'SkillCostIndex',
                  ),
                ),
              ),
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
    final table = FoxyDataTable<BriefSkillRaceClassInfoEntity>(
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
        FoxyTableColumn.flex(
          label: '种族掩码',
          cell: (_, item) => Text(
            item.raceMask == 0
                ? '全部'
                : FlagItem.maskLabel(
                    item.raceMask,
                    PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                  ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.flex(
          label: '职业掩码',
          cell: (_, item) => Text(
            item.classMask == 0
                ? '全部'
                : FlagItem.maskLabel(
                    item.classMask,
                    PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                  ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '最低等级',
          width: 120,
          cell: (_, item) => Text(item.minLevel.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '技能等级 ID',
          width: 120,
          cell: (_, item) => Text(item.skillTierId.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '成本 ID',
          width: 120,
          cell: (_, item) => Text(item.skillCostIndex.toString()),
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

  Future<void> _copy(SkillRaceClassInfoKey key) async {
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

  Future<void> _destroy(SkillRaceClassInfoKey key) async {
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

  Future<bool> _load(SkillRaceClassInfoKey key) async {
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
        title: '新增种族职业限制',
        description: '为专业技能新增一条种族职业限制记录',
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
        title: '编辑种族职业限制',
        description: '编辑选中的种族职业限制记录',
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
