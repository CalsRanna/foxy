import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/npc_vendor_form_fields.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// NPC vendor tab
class NpcVendorView extends StatefulWidget {
  final int creatureId;

  const NpcVendorView({super.key, required this.creatureId});

  @override
  State<NpcVendorView> createState() => _NpcVendorViewState();
}

class _NpcVendorViewState extends State<NpcVendorView> with DialogErrorState {
  final viewModel = GetIt.instance.get<NpcVendorLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant NpcVendorView oldWidget) {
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
    return NpcVendorFormFields(
      entryController: viewModel.entryController,
      slotController: viewModel.slotController,
      itemController: viewModel.itemController,
      maxcountController: viewModel.maxcountController,
      incrtimeController: viewModel.incrtimeController,
      extendedCostController: viewModel.extendedCostController,
      verifiedBuildController: viewModel.verifiedBuildController,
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
      table: FoxyDataTable<BriefNpcVendorEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label:
                context.t.modules.creatureTemplate.columns.sortingCommodities,
            width: 120,
            cell: (_, vendor) => Text(vendor.slot.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.itemOrList,
            cell: (context, vendor) {
              if (vendor.item < 0) {
                return Text(vendor.displayNameFor(context.t));
              }
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                vendor.itemQuality,
              );
              return FoxyIconText(
                iconPath: vendor.itemIcon,
                name: vendor.displayName,
                nameColor: qualityColor,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.inventoryCeiling,
            width: 120,
            cell: (_, vendor) => Text(
              vendor.maxcount == 0
                  ? context.t.modules.creatureTemplate.unlimited
                  : vendor.maxcount.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.value,
            width: 120,
            cell: (_, vendor) =>
                Text(vendor.incrtime == 0 ? '-' : '${vendor.incrtime}s'),
          ),
          FoxyTableColumn.fixed(
            label: context
                .t
                .modules
                .creatureTemplate
                .columns
                .conditionsOfPurchaseId,
            width: 120,
            cell: (_, vendor) => Text(
              vendor.extendedCost == 0 ? '-' : vendor.extendedCost.toString(),
            ),
          ),
        ],
        onRowDoubleTap: (vendor) async {
          final key = vendor.key;
          if (!await _load(key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (vendor, details) {
          final key = vendor.key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onDelete: () => _destroy(key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(NpcVendorKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(NpcVendorKey key) async {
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
        title: context.t.modules.creatureTemplate.titles.newCommodities,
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
        title: context.t.modules.creatureTemplate.titles.editCommodities,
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
