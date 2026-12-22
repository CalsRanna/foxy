import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_rank_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_rank_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class SpellRankView extends StatefulWidget {
  final int spellId;

  const SpellRankView({super.key, required this.spellId});

  @override
  State<SpellRankView> createState() => _SpellRankViewState();
}

class _SpellRankViewState extends State<SpellRankView> with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellRankLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return _buildTable();
      },
    );
  }

  @override
  void didUpdateWidget(covariant SpellRankView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spellId != widget.spellId) {
      viewModel.setLinkKey(widget.spellId);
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
    viewModel.initSignals(linkKey: widget.spellId);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '首阶法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.firstSpellIdController,
                  placeholder: 'first_spell_id',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '当前法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.spellIdController,
                  placeholder: 'spell_id',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '法术等阶',
                child: FoxyNumberInput<int>(
                  controller: viewModel.rankController,
                  placeholder: 'rank',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefSpellRankEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.flex(
            label: '首阶法术',
            cell: (_, item) {
              final firstDisplay = item.firstSpellSubtext.isNotEmpty
                  ? '${item.firstSpellName} - ${item.firstSpellSubtext}'
                  : item.firstSpellName;
              return FoxyIconText(
                iconPath: item.firstSpellTextureFilename,
                name: firstDisplay,
              );
            },
          ),
          FoxyTableColumn.flex(
            label: '当前法术',
            cell: (_, item) {
              final spellDisplay = item.spellSubtext.isNotEmpty
                  ? '${item.spellName} - ${item.spellSubtext}'
                  : item.spellName;
              return FoxyIconText(
                iconPath: item.textureFilename,
                name: spellDisplay,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: '法术等阶',
            width: 120,
            cell: (_, item) => Text(item.rank.toString()),
          ),
        ],
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          viewModel.selectedKey.value = item.key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(viewModel.selectedKey.value!),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(SpellRankKey key) async {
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

  Future<void> _destroy(SpellRankKey key) async {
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

  Future<bool> _load(SpellRankKey key) async {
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
        title: '新增法术等阶',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '编辑法术等阶',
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
