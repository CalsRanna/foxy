import 'package:flutter/material.dart';
import 'package:foxy/entity/game_object_loot_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/theme/item_quality_color.dart';
import 'package:foxy/view_model/game_object_loot_template_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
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
    return SignalBuilder(builder: (_) => _buildContent(context));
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

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        spacing: 16,
        children: [
          Row(
            children: [
              ShadButton(onPressed: _showCreateDialog, child: Text('新增')),
              const Spacer(),
              FoxyPagination(
                page: viewModel.page.value,
                pageSize: 50,
                total: viewModel.total.value,
                onChange: viewModel.paginate,
              ),
            ],
          ),
          FoxyDataTable<BriefGameObjectLootTemplateEntity>(
            queryVersion: viewModel.queryVersion.value,
            loading: viewModel.loading.value,
            shrinkWrap: true,
            rows: items,
            onRowDoubleTap: (item) async {
              viewModel.selectedKey.value = item.key;
              await _showEditDialog();
            },
            onRowSecondaryTapDownWithDetails: (item, details) {
              FoxyContextMenu.show(
                context: context,
                position: details.globalPosition,
                items: [
                  ShadContextMenuItem(
                    leading: Icon(LucideIcons.squarePen, size: 16),
                    onPressed: () async {
                      viewModel.selectedKey.value = item.key;
                      await _showEditDialog();
                    },
                    child: Text('编辑'),
                  ),
                  ShadContextMenuItem(
                    enabled: !viewModel.submitting.value,
                    leading: Icon(LucideIcons.trash, size: 16),
                    onPressed: () => _destroy(item.key),
                    child: Text('删除'),
                  ),
                ],
              );
            },
            columns: [
              FoxyTableColumn.fixed(
                label: '物品ID',
                width: 120,
                cell: (_, item) => Text(item.item.toString()),
              ),
              FoxyTableColumn.flex(
                label: '物品名称',
                cell: (context, item) {
                  final qualityColor = ItemQualityColor.ofContext(
                    context,
                    item.itemQuality,
                  );
                  if (item.reference != 0) {
                    return Text(
                      '[${item.displayName}]',
                      style: TextStyle(color: qualityColor),
                    );
                  }
                  return FoxyIconText(
                    iconPath: item.itemIcon,
                    name: item.displayName,
                    nameColor: qualityColor,
                  );
                },
              ),
              FoxyTableColumn.fixed(
                label: '几率',
                width: 120,
                cell: (_, item) => Text(item.chance.toString()),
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
        ],
      ),
    );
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
                  label: '掉落模板 ID',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.entryController,
                    placeholder: 'Entry',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '物品 ID',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.itemTemplate,
                    controller: viewModel.itemController,
                    placeholder: 'Item',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '引用掉落模板',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.referenceLoot,
                    controller: viewModel.referenceController,
                    placeholder: 'Reference',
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
            spacing: 8,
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
            spacing: 8,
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
      ),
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
        description: '新增一条掉落记录',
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
        description: '编辑选中的掉落记录',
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
