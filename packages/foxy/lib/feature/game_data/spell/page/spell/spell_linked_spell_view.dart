import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_linked_spell_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_linked_spell_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class SpellLinkedSpellView extends StatefulWidget {
  final int spellId;

  const SpellLinkedSpellView({super.key, required this.spellId});

  @override
  State<SpellLinkedSpellView> createState() => _SpellLinkedSpellViewState();
}

class _SpellLinkedSpellViewState extends State<SpellLinkedSpellView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellLinkedSpellLinkedListViewModel>();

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
  void didUpdateWidget(covariant SpellLinkedSpellView oldWidget) {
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
      spacing: FoxyTheme.spacingLg,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '触发法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.spellTriggerController,
                  placeholder: 'spell_trigger',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '效果法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.spellEffectController,
                  placeholder: 'spell_effect',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '类型',
                child: FoxyEnumPicker<int>(
                  title: '类型',
                  controller: viewModel.typeController,
                  options: SpellEnums.spellLinkedTypeOptions,
                  placeholder: 'type',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '备注',
                child: FoxyStringInput(
                  controller: viewModel.commentController,
                  placeholder: 'comment',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildEffectSpellCell(BriefSpellLinkedSpellEntity item) {
    final name = item.effectSpellName.trim();
    final iconPath = item.effectSpellTextureFilename.trim();
    if (item.spellEffect == 0 || (name.isEmpty && iconPath.isEmpty)) {
      return const SizedBox.shrink();
    }
    if (iconPath.isEmpty) {
      return Text(item.effectSpellName);
    }
    return FoxyIconText(
      iconPath: item.effectSpellTextureFilename,
      name: item.effectSpellName,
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
      table: FoxyDataTable<BriefSpellLinkedSpellEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '关联法术',
            width: 120,
            cell: (_, item) => Text(item.spellEffect.toString()),
          ),
          FoxyTableColumn.flex(
            label: '法术名称',
            cell: (_, item) => _buildEffectSpellCell(item),
          ),
          FoxyTableColumn.fixed(
            label: '类型',
            width: 120,
            cell: (_, item) => Text(item.typeLabel),
          ),
          FoxyTableColumn.flex(
            label: '备注',
            cell: (_, item) => Text(item.comment),
          ),
        ],
        onRowDoubleTap: (item) async {
          final key = item.key;
          viewModel.selectedKey.value = key;
          if (!await _load(key)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          final key = item.key;
          viewModel.selectedKey.value = key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(key)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () => _copy(key),
            onDelete: () => _destroy(key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(SpellLinkedSpellKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条记录吗？',
      confirmText: '复制',
    );
    if (!confirmed || !mounted) return;
    try {
      await viewModel.copy(key);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(SpellLinkedSpellKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<bool> _load(SpellLinkedSpellKey key) async {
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
        title: '新增关联法术',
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
        title: '编辑关联法术',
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
