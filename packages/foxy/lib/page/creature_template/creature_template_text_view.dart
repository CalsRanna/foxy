import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_text_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/creature_text_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Creature text sub-tab (`creature_text`).
class CreatureTemplateTextView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateTextView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateTextView> createState() =>
      _CreatureTemplateTextViewState();
}

class _CreatureTemplateTextViewState extends State<CreatureTemplateTextView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureTextLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant CreatureTemplateTextView oldWidget) {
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
                    controller: viewModel.creatureIdController,
                    placeholder: 'CreatureID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '组 ID',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.groupIdController,
                    placeholder: 'GroupID',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: 'ID',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.idController,
                    placeholder: 'ID',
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
                  label: '聊天类型',
                  child: FoxyEnumPicker<int>(
                    title: '聊天类型',
                    controller: viewModel.typeController,
                    options: CreatureTextConstants.chatTypes,
                    placeholder: 'Type',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '语言',
                  child: FoxyEnumPicker<int>(
                    title: '语言',
                    controller: viewModel.languageController,
                    options: GossipMenuOptionConstants.npcTextLanguages,
                    placeholder: 'Language',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '几率',
                  child: FoxyNumberInput<double>(
                    controller: viewModel.probabilityController,
                    placeholder: 'Probability',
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
                  label: '台词文本',
                  child: SignalBuilder(
                    builder: (_) {
                      final selected = viewModel.selectedKey.value;
                      return FoxyLocalePicker(
                        entry: selected?.creatureId,
                        ownerKey: selected,
                        controller: viewModel.textController,
                        delegate: FoxyLocalePickerDelegates.creatureTextText,
                        placeholder: 'Text',
                        title: '台词文本',
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '广播文本',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.broadcastText,
                    controller: viewModel.broadcastTextIdController,
                    placeholder: 'BroadcastTextId',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '表情',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.dbcEmote,
                    controller: viewModel.emoteController,
                    placeholder: 'Emote',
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
                  label: '范围',
                  child: FoxyEnumPicker<int>(
                    title: '范围',
                    controller: viewModel.textRangeController,
                    options: CreatureTextConstants.textRanges,
                    placeholder: 'TextRange',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '持续时间',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.durationController,
                    placeholder: 'Duration',
                  ),
                ),
              ),
              Expanded(
                child: FoxyFormItem(
                  label: '音效',
                  child: FoxyNumberInput<int>(
                    controller: viewModel.soundController,
                    placeholder: 'Sound',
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
                    placeholder: 'comment',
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
    final table = FoxyDataTable<BriefCreatureTextEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
      rows: viewModel.items.value,
      columns: [
        FoxyTableColumn.fixed(
          label: '组 ID',
          width: 120,
          cell: (_, item) => Text(item.groupId.toString()),
        ),
        FoxyTableColumn.fixed(
          label: 'ID',
          width: 120,
          cell: (_, item) => Text(item.id.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '聊天类型',
          width: 140,
          cell: (_, item) => Text(
            CreatureTextConstants.chatTypes[item.type] ?? item.type.toString(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '几率',
          width: 120,
          cell: (_, item) => Text(item.probability.toString()),
        ),
        FoxyTableColumn.flex(
          label: '台词文本',
          cell: (_, item) => Text(
            item.displayText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '备注',
          width: 180,
          cell: (_, item) =>
              Text(item.comment, maxLines: 1, overflow: TextOverflow.ellipsis),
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

  Future<void> _copy(CreatureTextKey key) async {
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

  Future<void> _destroy(CreatureTextKey key) async {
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

  Future<bool> _load(CreatureTextKey key) async {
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
        title: '新增生物台词',
        description: '为生物新增一条台词记录',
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
        title: '编辑生物台词',
        description: '编辑选中的生物台词记录',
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
