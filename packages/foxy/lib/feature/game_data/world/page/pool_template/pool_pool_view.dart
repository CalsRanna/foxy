import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/entity/pool_pool_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_pool_linked_list_view_model.dart';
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

/// Child pools tab (`pool_pool`).
class PoolPoolView extends StatefulWidget {
  final int motherPool;

  const PoolPoolView({super.key, required this.motherPool});

  @override
  State<PoolPoolView> createState() => _PoolPoolViewState();
}

class _PoolPoolViewState extends State<PoolPoolView> with DialogErrorState {
  final viewModel = GetIt.instance.get<PoolPoolLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant PoolPoolView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.motherPool != widget.motherPool && widget.motherPool > 0) {
      viewModel.setLinkKey(widget.motherPool);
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
    if (widget.motherPool > 0) {
      viewModel.initSignals(linkKey: widget.motherPool);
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
              label: context.t.modules.poolTemplate.fields.poolId,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.poolTemplate,
                controller: viewModel.poolIdController,
                placeholder: 'pool_id',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.poolTemplate.fields.motherPool,
              child: FoxyNumberInput<int>(
                controller: viewModel.motherPoolController,
                placeholder: 'mother_pool',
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
      table: FoxyDataTable<BriefPoolPoolEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.poolTemplate.columns.iLlCleanUpThePool,
            width: 120,
            cell: (_, item) => Text(item.poolId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.poolTemplate.columns.koizumiDescription,
            width: 240,
            cell: (_, item) => Text(
              item.childPoolDescription.isEmpty
                  ? '-'
                  : item.childPoolDescription,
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
            label: context.t.modules.poolTemplate.columns.annotations,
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

  Future<void> _destroy(PoolPoolKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(PoolPoolKey key) async {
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
        title: context.t.modules.poolTemplate.titles.addASubPoolMember,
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
        title: context.t.modules.poolTemplate.titles.memberOfTheEditorSKoizumi,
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
