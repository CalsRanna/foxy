import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_spell_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_spell_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Spells tab
class CreatureTemplateSpellView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateSpellView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateSpellView> createState() =>
      _CreatureTemplateSpellViewState();
}

class _CreatureTemplateSpellViewState extends State<CreatureTemplateSpellView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureTemplateSpellLinkedListViewModel>();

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
  void didUpdateWidget(covariant CreatureTemplateSpellView oldWidget) {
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

  /// Dialog form (vertical layout)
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
                label: '生物ID',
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
                  controller: viewModel.indexController,
                  placeholder: 'Index',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.spellController,
                  placeholder: 'Spell',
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
      table: FoxyDataTable<BriefCreatureTemplateSpellEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '索引',
            width: 120,
            cell: (_, spell) => Text(spell.index.toString()),
          ),
          FoxyTableColumn.flex(
            label: '法术名称',
            cell: (_, spell) => FoxyIconText(
              iconPath: spell.textureFilename,
              name: spell.displayName,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '验证版本',
            width: 120,
            cell: (_, spell) => Text(spell.verifiedBuild.toString()),
          ),
        ],
        onRowDoubleTap: (spell) async {
          final key = spell.key;
          viewModel.selectedKey.value = key;
          if (!await _load(key)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (spell, details) {
          final key = spell.key;
          viewModel.selectedKey.value = key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = key;
              if (!await _load(key)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () {
              viewModel.selectedKey.value = key;
              _copy(key);
            },
            onDelete: () {
              viewModel.selectedKey.value = key;
              _destroy(key);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureTemplateSpellKey key) async {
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

  Future<void> _destroy(CreatureTemplateSpellKey key) async {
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

  Future<bool> _load(CreatureTemplateSpellKey key) async {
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

  /// Shows the add dialog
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
        title: '新增生物法术',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  /// Shows the edit dialog
  void _showEditDialog(BuildContext context) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '编辑生物法术',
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
