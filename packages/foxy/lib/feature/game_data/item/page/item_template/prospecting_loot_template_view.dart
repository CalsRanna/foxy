import 'package:flutter/material.dart';
import 'package:foxy/app/theme/item_quality_color.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/entity/prospecting_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/prospecting_loot_template_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Prospecting loot tab
class ProspectingLootTemplateView extends StatefulWidget {
  final int linkKey;

  const ProspectingLootTemplateView({super.key, required this.linkKey});

  @override
  State<ProspectingLootTemplateView> createState() =>
      _ProspectingLootTemplateViewState();
}

class _ProspectingLootTemplateViewState
    extends State<ProspectingLootTemplateView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<ProspectingLootTemplateLinkedListViewModel>();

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
  void didUpdateWidget(covariant ProspectingLootTemplateView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.linkKey != widget.linkKey) {
      viewModel.setLinkKey(widget.linkKey);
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
    viewModel.initSignals(linkKey: widget.linkKey);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxySpacing.md,
      children: [
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '物品ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.entryController,
                  placeholder: 'Entry',
                ),
              ),
            ),
            Expanded(
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: viewModel.referenceController.controller,
                builder: (_, value, _) {
                  final hasReference =
                      (int.tryParse(value.text.trim()) ?? 0) > 0;
                  return FoxyFormItem(
                    label: hasReference ? '引用行标识' : '掉落物品',
                    child: hasReference
                        ? FoxyNumberInput<int>(
                            controller: viewModel.itemController,
                            placeholder: 'Item',
                          )
                        : FoxyEntityPicker(
                            delegate: ItemEntityPickerDelegates.itemTemplate,
                            controller: viewModel.itemController,
                            placeholder: 'Item',
                          ),
                  );
                },
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '关联ID',
                child: FoxyEntityPicker(
                  delegate: LootEntityPickerDelegates.referenceLoot,
                  controller: viewModel.referenceController,
                  placeholder: 'Reference',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '掉落几率',
                child: FoxyNumberInput<double>(
                  controller: viewModel.chanceController,
                  placeholder: 'Chance',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '需要任务',
                child: FoxyEnumPicker<int>(
                  title: '需要任务',
                  controller: viewModel.questRequiredController,
                  options: CreatureEnums.booleanOptions,
                  placeholder: 'QuestRequired',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '掉落模式',
                child: FoxyFlagPicker(
                  controller: viewModel.lootModeController,
                  flags: CreatureFlags.lootModeFlagOptions,
                  title: '掉落模式',
                  placeholder: 'LootMode',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '组ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.groupIdController,
                  placeholder: 'GroupId',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '最小数量',
                child: FoxyNumberInput<int>(
                  controller: viewModel.minCountController,
                  placeholder: 'MinCount',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '最大数量',
                child: FoxyNumberInput<int>(
                  controller: viewModel.maxCountController,
                  placeholder: 'MaxCount',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '备注',
                child: FoxyStringInput(
                  controller: viewModel.commentController,
                  placeholder: 'Comment',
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
      table: FoxyDataTable<BriefProspectingLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '物品ID',
            width: 120,
            cell: (_, loot) => Text(
              loot.reference != 0 ? '${loot.item} (R)' : loot.item.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: '物品名称',
            cell: (context, loot) {
              final qualityColor = ItemQualityColor.ofContext(
                context,
                loot.itemQuality,
              );
              return loot.reference != 0
                  ? Text(
                      '关联掉落',
                      style: TextStyle(
                        color: ShadTheme.of(context)
                            .colorScheme
                            .mutedForeground,
                      ),
                    )
                  : FoxyIconText(
                      iconPath: loot.itemIcon,
                      name: loot.displayName,
                      nameColor: qualityColor,
                    );
            },
          ),
          FoxyTableColumn.fixed(
            label: '几率',
            width: 120,
            cell: (_, loot) => Text('${loot.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: '数量',
            width: 120,
            cell: (_, loot) => Text('${loot.minCount}-${loot.maxCount}'),
          ),
          FoxyTableColumn.fixed(
            label: '任务',
            width: 120,
            cell: (_, loot) => Text(loot.questRequired ? '是' : '否'),
          ),
          FoxyTableColumn.fixed(
            label: '组',
            width: 120,
            cell: (_, loot) => Text(loot.groupId.toString()),
          ),
        ],
        onRowDoubleTap: (loot) async {
          viewModel.selectedKey.value = loot.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (loot, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = loot.key;
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onDelete: () {
              viewModel.selectedKey.value = loot.key;
              _destroy(loot.key);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(ProspectingLootTemplateKey key) async {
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

  Future<bool> _load(ProspectingLootTemplateKey key) async {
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
        title: '新增掉落',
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
        title: '编辑掉落',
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
