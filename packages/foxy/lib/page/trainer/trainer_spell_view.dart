import 'package:flutter/material.dart';
import 'package:foxy/entity/npc_trainer_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/npc_trainer_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Trainer spells tab (`trainer_spell`).
class TrainerSpellView extends StatefulWidget {
  final int trainerId;

  const TrainerSpellView({super.key, required this.trainerId});

  @override
  State<TrainerSpellView> createState() => _TrainerSpellViewState();
}

class _TrainerSpellViewState extends State<TrainerSpellView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<NpcTrainerLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant TrainerSpellView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trainerId != widget.trainerId && widget.trainerId > 0) {
      viewModel.setLinkKey(widget.trainerId);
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
    if (widget.trainerId > 0) {
      viewModel.initSignals(linkKey: widget.trainerId);
    }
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
                  label: '训练师 ID',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.trainerIdController,
                    placeholder: 'TrainerId',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '技能',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.spell,
                    controller: viewModel.spellIdController,
                    placeholder: 'SpellId',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '金币花费',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.moneyCostController,
                    placeholder: 'MoneyCost',
                  ),
                ),
              ),
            ],
          ),
          const Text('需求条件'),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '需要专业技能',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.skillLine,
                    controller: viewModel.reqSkillLineController,
                    placeholder: 'ReqSkillLine',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '需要技能等级',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.reqSkillRankController,
                    placeholder: 'ReqSkillRank',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '前置技能 1',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.spell,
                    controller: viewModel.reqAbility1Controller,
                    placeholder: 'ReqAbility1',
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
                  label: '前置技能 2',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.spell,
                    controller: viewModel.reqAbility2Controller,
                    placeholder: 'ReqAbility2',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '前置技能 3',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.spell,
                    controller: viewModel.reqAbility3Controller,
                    placeholder: 'ReqAbility3',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '需要等级',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.reqLevelController,
                    placeholder: 'ReqLevel',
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
                  label: '验证版本',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.verifiedBuildController,
                    placeholder: 'VerifiedBuild',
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
    final toolbar = Row(
      children: [
        ShadButton(onPressed: _showCreateDialog, child: const Text('新增')),
        const Spacer(),
        FoxyPagination(
          page: viewModel.page.value,
          pageSize: 50,
          total: viewModel.total.value,
          onChange: viewModel.paginate,
        ),
      ],
    );

    final items = viewModel.items.value;
    final table = FoxyDataTable<BriefNpcTrainerEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '技能ID',
          width: 120,
          cell: (_, trainer) => Text(trainer.spellId.toString()),
        ),
        FoxyTableColumn.flex(
          label: '技能名称',
          cell: (_, trainer) {
            final displayName = trainer.spellSubtext.isNotEmpty
                ? '${trainer.spellName} - ${trainer.spellSubtext}'
                : trainer.spellName;
            return FoxyIconText(
              iconPath: trainer.textureFilename,
              name: displayName,
            );
          },
        ),
        FoxyTableColumn.fixed(
          label: '金币花费',
          width: 120,
          cell: (_, trainer) => Text(trainer.moneyCost.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '专业技能',
          width: 120,
          cell: (_, trainer) => Text(trainer.reqSkillLine.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '技能名称',
          width: 160,
          cell: (_, trainer) => trainer.reqSkillLine <= 0
              ? const Text('-')
              : FoxyIconText(
                  iconPath: trainer.skillLineTextureFilename,
                  name: trainer.skillLineName,
                ),
        ),
        FoxyTableColumn.fixed(
          label: '等级要求',
          width: 120,
          cell: (_, trainer) => Text(trainer.reqLevel.toString()),
        ),
      ],
      onRowDoubleTap: (trainer) async {
        viewModel.selectedKey.value = trainer.key;
        if (!await _load(trainer.key)) return;
        if (!mounted) return;
        _showEditDialog();
      },
      onRowSecondaryTapDownWithDetails: (trainer, details) {
        viewModel.selectedKey.value = trainer.key;
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () async {
                if (!await _load(trainer.key)) return;
                if (!mounted) return;
                _showEditDialog();
              },
              child: const Text('编辑'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.trash, size: 16),
              onPressed: () => _destroy(trainer.key),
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

  Future<void> _destroy(NpcTrainerKey key) async {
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

  Future<bool> _load(NpcTrainerKey key) async {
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
        title: '新增训练师技能',
        description: '新增一条训练师技能记录',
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
        title: '编辑训练师技能',
        description: '编辑选中的训练师技能记录',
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
