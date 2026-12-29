import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_game_object_quest_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_game_object_quest_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// World event GameObject quest givers tab (`game_event_gameobject_quest`).
class GameEventGameObjectQuestView extends StatefulWidget {
  final int eventEntry;

  const GameEventGameObjectQuestView({super.key, required this.eventEntry});

  @override
  State<GameEventGameObjectQuestView> createState() =>
      _GameEventGameObjectQuestViewState();
}

class _GameEventGameObjectQuestViewState
    extends State<GameEventGameObjectQuestView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameEventGameObjectQuestLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant GameEventGameObjectQuestView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.eventEntry != widget.eventEntry && widget.eventEntry > 0) {
      viewModel.setLinkKey(widget.eventEntry);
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
    if (widget.eventEntry > 0) {
      viewModel.initSignals(linkKey: widget.eventEntry);
    }
  }

  Widget _buildDialogForm() {
    return FoxyFormRow.dialog(
      children: [
        FoxyFormItem(
          label: context.t.modules.gameEvent.fields.eventEntry,
          child: FoxyNumberInput<int>(
            controller: viewModel.eventEntryController,
            placeholder: 'eventEntry',
          ),
        ),
        FoxyFormItem(
          label: context.t.modules.gameEvent.fields.gameObjectId,
          child: FoxyEntityPicker(
            delegate: WorldEntityPickerDelegates.gameObjectTemplate,
            controller: viewModel.idController,
            placeholder: 'id',
          ),
        ),
        FoxyFormItem(
          label: context.t.modules.gameEvent.fields.quest,
          child: FoxyEntityPicker(
            delegate: QuestEntityPickerDelegates.questTemplate,
            controller: viewModel.questController,
            placeholder: 'quest',
          ),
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
      table: FoxyDataTable<BriefGameEventGameObjectQuestEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.objectTemplate,
            width: 240,
            cell: (_, item) => Text(
              item.gameObjectName.isNotEmpty
                  ? '${item.gameObjectName} (#${item.id})'
                  : '#${item.id}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.questId,
            width: 120,
            cell: (_, item) => Text(item.quest.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameEvent.columns.taskName,
            cell: (_, item) => Text(
              item.questTitle.isEmpty ? '-' : item.questTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) async {
          if (!await _load(item.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(item.key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(GameEventGameObjectQuestKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(GameEventGameObjectQuestKey key) async {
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
        title: context.t.modules.gameEvent.titles.newObjectTask,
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
        tableName: viewModel.formTableName,
        title: context.t.modules.gameEvent.titles.editObjectTasks,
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
