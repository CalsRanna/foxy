import 'package:flutter/material.dart';
import 'package:foxy/entity/spell_group_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/spell_group_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Spell group members tab (`spell_group`).
class SpellGroupMemberView extends StatefulWidget {
  final int groupId;

  const SpellGroupMemberView({super.key, required this.groupId});

  @override
  State<SpellGroupMemberView> createState() => _SpellGroupMemberViewState();
}

class _SpellGroupMemberViewState extends State<SpellGroupMemberView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellGroupLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant SpellGroupMemberView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.groupId != widget.groupId && widget.groupId > 0) {
      viewModel.setLinkKey(widget.groupId);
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
    if (widget.groupId > 0) {
      viewModel.initSignals(linkKey: widget.groupId);
    }
  }

  Widget _buildDialogForm() {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: DialogUtil.width),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '组编号',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.idController,
                    placeholder: 'id',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '法术或负子组 ID',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.spell,
                    controller: viewModel.spellIdController,
                    placeholder: 'spell_id',
                  ),
                ),
              ),
              const Expanded(child: SizedBox()),
            ],
          ),
          Text(
            '正数为法术 ID，负数表示嵌套子法术组（如 -1001 引用组 1001）。',
            style: ShadTheme.of(context).textTheme.muted,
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
    final table = FoxyDataTable<BriefSpellGroupEntity>(
      shrinkWrap: true,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '成员 ID',
          width: 140,
          cell: (_, item) => Text(item.spellId.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '类型',
          width: 120,
          cell: (_, item) => Text(item.isSubGroup ? '子法术组' : '法术'),
        ),
        FoxyTableColumn.flex(
          label: '名称',
          cell: (_, item) => item.isSubGroup
              ? Text(item.displayName)
              : FoxyIconText(
                  iconPath: item.textureFilename,
                  name: item.displayName,
                ),
        ),
      ],
      onRowDoubleTap: (item) async {
        viewModel.selectedKey.value = item.key;
        if (!await _load(item.key)) return;
        if (!mounted) return;
        _showEditDialog();
      },
      onRowSecondaryTapDownWithDetails: (item, details) {
        viewModel.selectedKey.value = item.key;
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () async {
                if (!await _load(item.key)) return;
                if (!mounted) return;
                _showEditDialog();
              },
              child: const Text('编辑'),
            ),
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.trash, size: 16),
              onPressed: () => _destroy(item.key),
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

  Future<void> _destroy(SpellGroupKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条成员记录吗？此操作不可撤销。',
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

  Future<bool> _load(SpellGroupKey key) async {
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
        title: '新增组成员',
        description: '向法术组添加法术或嵌套子法术组',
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
        title: '编辑组成员',
        description: '编辑选中的法术组成员记录',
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
