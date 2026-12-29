import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_option_form_fields.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Tab 3: gossip_menu_option dual-mode (list / form)
class GossipMenuOptionView extends StatefulWidget {
  final int menuId;

  const GossipMenuOptionView({super.key, required this.menuId});

  @override
  State<GossipMenuOptionView> createState() => _GossipMenuOptionViewState();
}

class _GossipMenuOptionViewState extends State<GossipMenuOptionView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GossipMenuOptionLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildList());
  }

  @override
  void didUpdateWidget(covariant GossipMenuOptionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.menuId != widget.menuId) {
      viewModel.setLinkKey(widget.menuId);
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
    if (widget.menuId != 0) {
      viewModel.initSignals(linkKey: widget.menuId);
    }
  }

  Widget _buildDialogForm() {
    return GossipMenuOptionFormFields(
      selectedKey: viewModel.selectedKey.value,
      menuIdController: viewModel.menuIdController,
      optionIdController: viewModel.optionIdController,
      optionIconController: viewModel.optionIconController,
      optionTextController: viewModel.optionTextController,
      optionBroadcastTextIdController:
          viewModel.optionBroadcastTextIdController,
      optionTypeController: viewModel.optionTypeController,
      optionNpcFlagController: viewModel.optionNpcFlagController,
      actionMenuIdController: viewModel.actionMenuIdController,
      actionPoiIdController: viewModel.actionPoiIdController,
      boxCodedController: viewModel.boxCodedController,
      boxMoneyController: viewModel.boxMoneyController,
      boxTextController: viewModel.boxTextController,
      boxBroadcastTextIdController: viewModel.boxBroadcastTextIdController,
      verifiedBuildController: viewModel.verifiedBuildController,
    );
  }

  Widget _buildList() {
    final options = viewModel.items.value;
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGossipMenuOptionEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: options,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenu.columns.optionId,
            width: 120,
            cell: (_, o) => Text(o.optionId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenu.columns.icon,
            width: 120,
            cell: (context, o) => Text(
              context.t.definition(
                GossipMenuOptionConstants.gossipOptionIcons[o.optionIcon] ??
                    o.optionIcon.toString(),
              ),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gossipMenu.columns.text,
            cell: (_, o) => Text(
              o.displayText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenu.columns.type,
            width: 120,
            cell: (context, o) => Text(
              context.t.definition(
                GossipMenuOptionConstants.gossipOptionTypes[o.optionType] ??
                    o.optionType.toString(),
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenu.columns.requiredNpcLogo,
            width: 120,
            cell: (_, o) => Text(o.optionNpcFlagText(context.t)),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenu.columns.targetMenuId,
            width: 120,
            cell: (_, o) => Text(o.actionMenuId.toString()),
          ),
        ],
        onRowDoubleTap: (o) => _showEditDialog(o.key),
        onRowSecondaryTapDownWithDetails: (o, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _showEditDialog(o.key),
            onCopy: () => _copy(o.key),
            onDelete: () => _destroy(o.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(GossipMenuOptionKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(GossipMenuOptionKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create(showForm: false);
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
        title: context.t.modules.gossipMenu.titles.newOptions,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  Future<void> _showEditDialog(GossipMenuOptionKey key) async {
    try {
      await viewModel.edit(key, showForm: false);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.gossipMenu.titles.editOptions,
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
