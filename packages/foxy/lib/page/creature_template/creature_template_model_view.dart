import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_template_model_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/creature_template_model_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Creature display models sub-tab (`creature_template_model`).
class CreatureTemplateModelView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateModelView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateModelView> createState() =>
      _CreatureTemplateModelViewState();
}

class _CreatureTemplateModelViewState extends State<CreatureTemplateModelView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureTemplateModelLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant CreatureTemplateModelView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatureId != widget.creatureId) {
      viewModel.setLinkKey(widget.creatureId);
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
    viewModel.initSignals(linkKey: widget.creatureId);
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
                  label: '生物 ID',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.creatureIDController,
                    placeholder: 'CreatureID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '索引',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.idxController,
                    placeholder: 'Idx',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '显示模型',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.creatureDisplayInfo,
                    controller: viewModel.creatureDisplayIDController,
                    placeholder: 'CreatureDisplayID',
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
                  label: '缩放比例',
                  child: FoxyNumberInput<double>(
                    controller: viewModel.displayScaleController,
                    placeholder: 'DisplayScale',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '权重概率',
                  child: FoxyNumberInput<double>(
                    controller: viewModel.probabilityController,
                    placeholder: 'Probability',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '验证版本',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.verifiedBuildController,
                    placeholder: 'VerifiedBuild',
                  ),
                ),
              ),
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
    final table = FoxyDataTable<BriefCreatureTemplateModelEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
      rows: viewModel.items.value,
      columns: [
        FoxyTableColumn.fixed(
          label: '索引',
          width: 120,
          cell: (_, item) => Text(item.idx.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '显示 ID',
          width: 120,
          cell: (_, item) => Text(item.creatureDisplayID.toString()),
        ),
        FoxyTableColumn.flex(
          label: '模型名称',
          cell: (_, item) => Text(
            item.modelName.isNotEmpty ? item.modelName : '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '缩放比例',
          width: 120,
          cell: (_, item) => Text(item.displayScale.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '权重概率',
          width: 120,
          cell: (_, item) => Text(item.probability.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '验证版本',
          width: 120,
          cell: (_, item) => Text(item.verifiedBuild.toString()),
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

  Future<void> _copy(CreatureTemplateModelKey key) async {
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

  Future<void> _destroy(CreatureTemplateModelKey key) async {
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

  Future<bool> _load(CreatureTemplateModelKey key) async {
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
        title: '新增外观模型',
        description: '为生物新增一条显示模型记录',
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
        title: '编辑外观模型',
        description: '编辑选中的生物显示模型记录',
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
