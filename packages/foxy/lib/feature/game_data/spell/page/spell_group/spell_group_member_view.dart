import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_group_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_group_linked_list_view_model.dart';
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

/// Spell group members tab (`spell_group`).
class SpellGroupMemberView extends StatefulWidget {
  final int groupId;

  const SpellGroupMemberView({super.key, required this.groupId});

  @override
  State<SpellGroupMemberView> createState() => _SpellGroupMemberViewState();
}

class _SpellGroupMemberViewState extends State<SpellGroupMemberView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellGroupLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant SpellGroupMemberView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.groupId != widget.groupId && widget.groupId > 0) {
      viewModel.setLinkKey(widget.groupId);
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
    if (widget.groupId > 0) {
      viewModel.initSignals(linkKey: widget.groupId);
    }
  }

  Widget _buildDialogForm() {
    return FoxyFormRow.dialog(
      children: [
        FoxyFormItem(
          label: context.t.modules.spellGroup.fields.id,
          child: FoxyNumberInput<int>(
            controller: viewModel.idController,
            placeholder: 'id',
          ),
        ),
        FoxyFormItem(
          label: context.t.modules.spellGroup.fields.spellId,
          child: FoxyEntityPicker(
            delegate: SpellEntityPickerDelegates.spell,
            controller: viewModel.spellIdController,
            placeholder: 'spell_id',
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
      table: FoxyDataTable<BriefSpellGroupEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.spellGroup.columns.memberId,
            width: 140,
            cell: (_, item) => Text(item.spellId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spellGroup.columns.type,
            width: 120,
            cell: (_, item) => Text(
              item.isSubGroup
                  ? context.t.modules.spellGroup.subTechnologyGroup
                  : context.t.modules.spellGroup.spell,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.name,
            cell: (_, item) => item.isSubGroup
                ? Text(item.displayNameFor(context.t))
                : FoxyIconText(
                    iconPath: item.textureFilename,
                    name: item.displayNameFor(context.t),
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

  Future<void> _destroy(SpellGroupKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(SpellGroupKey key) async {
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
        title: context.t.modules.spellGroup.titles.addNewGroupMembers,
        description: context.t.modules.spellGroup.showCreateDialogDescription,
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
        title: context.t.modules.spellGroup.titles.editorialGroupMembers,
        description: context.t.modules.spellGroup.showEditDialogDescription,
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
