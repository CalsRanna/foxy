import 'package:flutter/material.dart';
import 'package:foxy/app/theme/item_quality_color.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/game_object_loot_template_linked_list_view_model.dart';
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

class GameObjectLootTemplateView extends StatefulWidget {
  final int linkKey;

  const GameObjectLootTemplateView({super.key, required this.linkKey});

  @override
  State<GameObjectLootTemplateView> createState() =>
      _GameObjectLootTemplateViewState();
}

class _GameObjectLootTemplateViewState extends State<GameObjectLootTemplateView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameObjectLootTemplateLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final sharedCount = viewModel.sharedOwnerCount.value;
        if (sharedCount <= 1) return _buildContent(context);
        return Column(
          spacing: FoxySpacing.sm,
          children: [
            FoxySharedWarningBanner(
              message: FoxySharedWarningBanner.sharedLootMessage(
                lootId: widget.linkKey,
                ownerCount: sharedCount,
                lootLabel: '物品掉落',
                ownerLabel: '游戏对象',
              ),
            ),
            Expanded(child: _buildContent(context)),
          ],
        );
      },
    );
  }

  @override
  void didUpdateWidget(covariant GameObjectLootTemplateView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.linkKey != widget.linkKey && widget.linkKey > 0) {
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
    if (widget.linkKey > 0) {
      viewModel.initSignals(linkKey: widget.linkKey);
    }
  }

  Widget _buildContent(BuildContext context) {
    final items = viewModel.items.value;

    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGameObjectLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          await _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = item.key;
              await _showEditDialog();
            },
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
        columns: [
          FoxyTableColumn.fixed(
            label: '物品ID',
            width: 120,
            cell: (_, item) => Text(
              item.reference != 0 ? '${item.item} (R)' : item.item.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: '物品名称',
            cell: (context, item) {
              final qualityColor = ItemQualityColor.ofContext(
                context,
                item.itemQuality,
              );
              return item.reference != 0
                  ? Text(
                      '关联掉落',
                      style: TextStyle(
                        color: ShadTheme.of(context)
                            .colorScheme
                            .mutedForeground,
                      ),
                    )
                  : FoxyIconText(
                      iconPath: item.itemIcon,
                      name: item.displayName,
                      nameColor: qualityColor,
                    );
            },
          ),
          FoxyTableColumn.fixed(
            label: '几率',
            width: 120,
            cell: (_, item) => Text('${item.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: '数量',
            width: 120,
            cell: (_, item) => Text('${item.minCount}-${item.maxCount}'),
          ),
          FoxyTableColumn.fixed(
            label: '任务',
            width: 120,
            cell: (_, item) => Text(item.questRequired ? '是' : '否'),
          ),
          FoxyTableColumn.fixed(
            label: '组',
            width: 120,
            cell: (_, item) => Text(item.groupId.toString()),
          ),
        ],
      ),
    );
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
                label: '掉落模板 ID',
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
                    label: hasReference ? '引用行标识' : '物品 ID',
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
                label: '引用掉落模板',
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
                label: '组 ID',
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

  Future<void> _destroy(GameObjectLootTemplateKey key) async {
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

  Future<bool> _load(GameObjectLootTemplateKey key) async {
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

  Future<void> _showEditDialog() async {
    if (!await _load(viewModel.selectedKey.value!)) return;
    if (!mounted) return;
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
