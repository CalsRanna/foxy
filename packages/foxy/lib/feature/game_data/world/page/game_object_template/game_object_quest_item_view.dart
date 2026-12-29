import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_quest_item_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_quest_item_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class GameObjectQuestItemView extends StatefulWidget {
  final int gameObjectId;

  const GameObjectQuestItemView({super.key, required this.gameObjectId});

  @override
  State<GameObjectQuestItemView> createState() =>
      _GameObjectQuestItemViewState();
}

class _GameObjectQuestItemViewState extends State<GameObjectQuestItemView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameObjectQuestItemLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildContent(context));
  }

  @override
  void didUpdateWidget(covariant GameObjectQuestItemView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.gameObjectId != widget.gameObjectId) {
      viewModel.setLinkKey(widget.gameObjectId);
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
    viewModel.initSignals(linkKey: widget.gameObjectId);
  }

  Widget _buildContent(BuildContext context) {
    final items = viewModel.items.value;

    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGameObjectQuestItemEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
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
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.labelIndex,
            width: 120,
            cell: (_, item) => Text(item.idx.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameObjectTemplate.columns.itemName,
            cell: (context, item) => FoxyIconText(
              iconPath: item.itemIcon,
              name: item.displayName,
              nameColor: FoxyTheme.itemQualityColorOf(
                context,
                item.itemQuality,
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.build,
            width: 120,
            cell: (_, item) => Text(item.verifiedBuild.toString()),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogForm({required bool isEditing}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label:
                  context.t.modules.gameObjectTemplate.fields.gameObjectEntry,
              child: FoxyNumberInput<int>(
                controller: viewModel.gameObjectEntryController,
                placeholder: 'GameObjectEntry',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.idx,
              child: FoxyNumberInput<int>(
                controller: viewModel.idxController,
                placeholder: 'Idx',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.itemId,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
                controller: viewModel.itemIdController,
                placeholder: 'ItemId',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.verifiedBuild,
              child: FoxyNumberInput<int>(
                controller: viewModel.verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _copy(GameObjectQuestItemKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(GameObjectQuestItemKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(GameObjectQuestItemKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
        );
      }
      return false;
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.createFailed(FoxyExceptions.describe(error)),
      );
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.gameObjectTemplate.titles.newTaskItems,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(isEditing: false),
      ),
    );
  }

  Future<void> _showEditDialog() async {
    if (!await _load(viewModel.selectedKey.value!)) return;
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.gameObjectTemplate.titles.editTaskItems,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: true,
        ),
        child: _buildDialogForm(isEditing: true),
      ),
    );
  }
}
