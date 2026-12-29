import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_game_object_linked_list_view_model.dart';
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

/// World event GameObject spawns tab (`game_event_gameobject`).
class GameEventGameObjectView extends StatefulWidget {
  final int eventEntry;

  const GameEventGameObjectView({super.key, required this.eventEntry});

  @override
  State<GameEventGameObjectView> createState() =>
      _GameEventGameObjectViewState();
}

class _GameEventGameObjectViewState extends State<GameEventGameObjectView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameEventGameObjectLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant GameEventGameObjectView oldWidget) {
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
          label: context.t.modules.gameEvent.fields.guid2,
          child: FoxyEntityPicker(
            delegate: WorldEntityPickerDelegates.gameObject,
            controller: viewModel.guidController,
            placeholder: 'guid',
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
      table: FoxyDataTable<BriefGameEventGameObjectEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.objectGuid,
            width: 130,
            cell: (_, item) => Text(item.guid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.triggerBehavior,
            width: 150,
            cell: (_, item) => Text(
              item.eventEntry >= 0
                  ? context.t.modules.gameEvent.periodUpdate(
                      '${item.eventEntry}',
                    )
                  : context.t.modules.gameEvent.periodHide(
                      '${item.eventEntry}',
                    ),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameEvent.columns.objectTemplate,
            cell: (_, item) => Text(
              item.gameObjectName.isEmpty ? '-' : item.gameObjectName,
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

  Future<void> _destroy(GameEventGameObjectKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(GameEventGameObjectKey key) async {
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
        title: context.t.modules.gameEvent.titles.addAnEventObject,
        description: context.t.modules.gameEvent.showCreateDialogDescription2(
          '${widget.eventEntry}',
        ),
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
        title: context.t.modules.gameEvent.titles.editEventObject,
        description: context.t.modules.gameEvent.showEditDialogDescription2(
          '${widget.eventEntry}',
        ),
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
