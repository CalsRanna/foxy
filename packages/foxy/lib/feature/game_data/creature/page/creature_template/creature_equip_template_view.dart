import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_equip_template_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_equip_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Equip-template tab
class CreatureEquipTemplateView extends StatefulWidget {
  final int creatureId;

  const CreatureEquipTemplateView({super.key, required this.creatureId});

  @override
  State<CreatureEquipTemplateView> createState() =>
      _CreatureEquipTemplateViewState();
}

class _CreatureEquipTemplateViewState extends State<CreatureEquipTemplateView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureEquipTemplateLinkedListViewModel>();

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
  void didUpdateWidget(covariant CreatureEquipTemplateView oldWidget) {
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
                label: '生物 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.creatureIDController,
                  placeholder: 'CreatureID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '模板 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'ID',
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
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '主手武器',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.handEquippableDbcItem,
                  controller: viewModel.itemID1Controller,
                  placeholder: 'ItemID1',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '副手武器',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.handEquippableDbcItem,
                  controller: viewModel.itemID2Controller,
                  placeholder: 'ItemID2',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '远程武器',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.handEquippableDbcItem,
                  controller: viewModel.itemID3Controller,
                  placeholder: 'ItemID3',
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
      table: FoxyDataTable<BriefCreatureEquipTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: 'ID',
            width: 120,
            cell: (_, equip) => Text(equip.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: '主手武器',
            cell: (context, equip) {
              if (equip.itemID1 == 0) return Text(equip.displayName1);
              return FoxyIconText(
                iconPath: equip.icon1,
                name: equip.displayName1,
                nameColor: FoxyTheme.itemQualityColorOf(
                  context,
                  equip.quality1,
                ),
              );
            },
          ),
          FoxyTableColumn.flex(
            label: '副手武器',
            cell: (context, equip) {
              if (equip.itemID2 == 0) return Text(equip.displayName2);
              return FoxyIconText(
                iconPath: equip.icon2,
                name: equip.displayName2,
                nameColor: FoxyTheme.itemQualityColorOf(
                  context,
                  equip.quality2,
                ),
              );
            },
          ),
          FoxyTableColumn.flex(
            label: '远程武器',
            cell: (context, equip) {
              if (equip.itemID3 == 0) return Text(equip.displayName3);
              return FoxyIconText(
                iconPath: equip.icon3,
                name: equip.displayName3,
                nameColor: FoxyTheme.itemQualityColorOf(
                  context,
                  equip.quality3,
                ),
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: '验证版本',
            width: 120,
            cell: (_, equip) => Text(equip.verifiedBuild.toString()),
          ),
        ],
        onRowDoubleTap: (equip) async {
          viewModel.selectedKey.value = equip.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (equip, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = equip.key;
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () {
              viewModel.selectedKey.value = equip.key;
              _copy(viewModel.selectedKey.value!);
            },
            onDelete: () {
              viewModel.selectedKey.value = equip.key;
              _destroy(viewModel.selectedKey.value!);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureEquipTemplateKey key) async {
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

  Future<void> _destroy(CreatureEquipTemplateKey key) async {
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

  Future<bool> _load(CreatureEquipTemplateKey key) async {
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
        title: '新增装备模板',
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
        title: '编辑装备模板',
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
