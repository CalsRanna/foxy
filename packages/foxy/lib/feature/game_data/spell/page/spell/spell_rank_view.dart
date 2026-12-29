import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_rank_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_rank_linked_list_view_model.dart';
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

class SpellRankView extends StatefulWidget {
  final int spellId;

  const SpellRankView({super.key, required this.spellId});

  @override
  State<SpellRankView> createState() => _SpellRankViewState();
}

class _SpellRankViewState extends State<SpellRankView> with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellRankLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return _buildTable();
      },
    );
  }

  @override
  void didUpdateWidget(covariant SpellRankView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spellId != widget.spellId) {
      viewModel.setLinkKey(widget.spellId);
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
    viewModel.initSignals(linkKey: widget.spellId);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.spell.fields.firstSpellId,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.firstSpellIdController,
                placeholder: 'first_spell_id',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.spellId3,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.spellIdController,
                placeholder: 'spell_id',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.rank,
              child: FoxyNumberInput<int>(
                controller: viewModel.rankController,
                placeholder: 'rank',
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
      table: FoxyDataTable<BriefSpellRankEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.flex(
            label: context.t.modules.spell.columns.firstSteps,
            cell: (_, item) {
              final firstDisplay = item.firstSpellSubtext.isNotEmpty
                  ? '${item.firstSpellName} - ${item.firstSpellSubtext}'
                  : item.firstSpellName;
              return FoxyIconText(
                iconPath: item.firstSpellTextureFilename,
                name: firstDisplay,
              );
            },
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.spell.columns.currentSpell,
            cell: (_, item) {
              final spellDisplay = item.spellSubtext.isNotEmpty
                  ? '${item.spellName} - ${item.spellSubtext}'
                  : item.spellName;
              return FoxyIconText(
                iconPath: item.textureFilename,
                name: spellDisplay,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.spellRanks,
            width: 120,
            cell: (_, item) => Text(item.rank.toString()),
          ),
        ],
        onRowDoubleTap: (item) async {
          final key = item.key;
          if (!await _load(key)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          final key = item.key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(key)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onDelete: () => _destroy(key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(SpellRankKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(SpellRankKey key) async {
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
        title: context.t.modules.spell.titles.addAnEquivalenceOfMagic,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.spell.titles.editLegalEquivalence,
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
