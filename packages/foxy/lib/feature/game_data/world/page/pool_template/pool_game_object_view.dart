import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/entity/pool_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_game_object_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// Pool GameObject spawn members tab (`pool_gameobject`).
class PoolGameObjectView extends StatefulWidget {
  final int poolEntry;

  const PoolGameObjectView({super.key, required this.poolEntry});

  @override
  State<PoolGameObjectView> createState() => _PoolGameObjectViewState();
}

class _PoolGameObjectViewState extends State<PoolGameObjectView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<PoolGameObjectLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant PoolGameObjectView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.poolEntry != widget.poolEntry && widget.poolEntry > 0) {
      viewModel.setLinkKey(widget.poolEntry);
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
    if (widget.poolEntry > 0) {
      viewModel.initSignals(linkKey: widget.poolEntry);
    }
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.poolTemplate.fields.gameObjectGuid,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.gameObject,
                controller: viewModel.guidController,
                placeholder: 'guid',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.poolTemplate.fields.poolEntry,
              child: FoxyNumberInput<int>(
                controller: viewModel.poolEntryController,
                placeholder: 'pool_entry',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.poolTemplate.fields.chance,
              child: FoxyNumberInput<double>(
                controller: viewModel.chanceController,
                placeholder: 'chance',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.poolTemplate.fields.description,
              child: FoxyStringInput(
                controller: viewModel.descriptionController,
                placeholder: 'description',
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
      table: FoxyDataTable<BriefPoolGameObjectEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.poolTemplate.columns.objectGuid,
            width: 120,
            cell: (_, item) => Text(item.guid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.poolTemplate.columns.objectTemplate,
            width: 220,
            cell: (_, item) => Text(
              item.gameObjectName.isEmpty ? '-' : item.gameObjectName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.poolTemplate.columns.strengthProbability,
            width: 120,
            cell: (_, item) => Text(
              item.chance == 0
                  ? context.t.modules.poolTemplate.value
                  : item.chance.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.description,
            cell: (_, item) => Text(
              item.description.isEmpty ? '-' : item.description,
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

  Future<void> _destroy(PoolGameObjectKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(PoolGameObjectKey key) async {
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
        title: context.t.modules.poolTemplate.titles.addGameObjectMember,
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
        title: context.t.modules.poolTemplate.titles.editObjectMembers,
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
