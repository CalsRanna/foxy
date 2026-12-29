import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_npc_vendor_linked_list_view_model.dart';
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

/// World event vendor items tab (`game_event_npc_vendor`).
class GameEventNpcVendorView extends StatefulWidget {
  final int eventEntry;

  const GameEventNpcVendorView({super.key, required this.eventEntry});

  @override
  State<GameEventNpcVendorView> createState() => _GameEventNpcVendorViewState();
}

class _GameEventNpcVendorViewState extends State<GameEventNpcVendorView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameEventNpcVendorLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant GameEventNpcVendorView oldWidget) {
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.eventEntry,
              child: FoxyNumberInput<int>(
                controller: viewModel.eventEntryController,
                placeholder: 'eventEntry',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.guid3,
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.creature,
                controller: viewModel.guidController,
                placeholder: 'guid',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.slot,
              child: FoxyNumberInput<int>(
                controller: viewModel.slotController,
                placeholder: 'slot',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.item,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
                controller: viewModel.itemController,
                placeholder: 'item',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.maxcount,
              child: FoxyNumberInput<int>(
                controller: viewModel.maxcountController,
                placeholder: 'maxcount',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.incrtime,
              child: FoxyNumberInput<int>(
                controller: viewModel.incrtimeController,
                placeholder: 'incrtime',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.extendedCost,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemExtendedCost,
                controller: viewModel.extendedCostController,
                placeholder: 'ExtendedCost',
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
      table: FoxyDataTable<BriefGameEventNpcVendorEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.businessmanGuid,
            width: 120,
            cell: (_, item) => Text(item.guid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.nameOfBusinessman,
            width: 180,
            cell: (_, item) => Text(
              item.creatureName.isEmpty ? '-' : item.creatureName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameEvent.columns.item,
            cell: (_, item) => Text(
              item.itemName.isNotEmpty
                  ? '${item.itemName} (#${item.item})'
                  : '#${item.item}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.inventoryCeiling,
            width: 120,
            cell: (_, item) => Text(
              item.maxcount == 0
                  ? context.t.modules.gameEvent.unlimited
                  : item.maxcount.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.conditionsOfPurchaseId,
            width: 120,
            cell: (_, item) => Text(
              item.extendedCost == 0 ? '-' : item.extendedCost.toString(),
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

  Future<void> _destroy(GameEventNpcVendorKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(GameEventNpcVendorKey key) async {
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
        title: context.t.modules.gameEvent.titles.newEventCommodity,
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
        title: context.t.modules.gameEvent.titles.editEventCommodities,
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
