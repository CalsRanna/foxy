import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_resistance_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_resistance_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Resistance tab
class CreatureTemplateResistanceView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateResistanceView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateResistanceView> createState() =>
      _CreatureTemplateResistanceViewState();
}

class _CreatureTemplateResistanceViewState
    extends State<CreatureTemplateResistanceView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureTemplateResistanceLinkedListViewModel>();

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
  void didUpdateWidget(covariant CreatureTemplateResistanceView oldWidget) {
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

  /// Dialog form (vertical layout)
  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.creatureId,
              child: FoxyNumberInput<int>(
                controller: viewModel.creatureIDController,
                placeholder: 'CreatureID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.school,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureTemplate.fields.school,
                controller: viewModel.schoolController,
                options: CreatureEnums.resistanceSchoolOptions,
                placeholder: 'School',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.resistance,
              child: FoxyNumberInput<int>(
                controller: viewModel.resistanceController,
                placeholder: 'Resistance',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.verifiedBuild,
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

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefCreatureTemplateResistanceEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.typeOfResistance,
            cell: (_, resistance) => Text(
              context.t.definition(
                CreatureEnums.resistanceSchoolOptions[resistance.school] ??
                    context.t.modules.creatureTemplate.unknown(
                      '${resistance.school}',
                    ),
              ),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.resistance,
            cell: (_, resistance) => Text(resistance.resistance.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.build,
            width: 120,
            cell: (_, resistance) => Text(resistance.verifiedBuild.toString()),
          ),
        ],
        onRowDoubleTap: (resistance) async {
          viewModel.selectedKey.value = resistance.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (resistance, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = resistance.key;
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () {
              viewModel.selectedKey.value = resistance.key;
              _copy(viewModel.selectedKey.value!);
            },
            onDelete: () {
              viewModel.selectedKey.value = resistance.key;
              _destroy(viewModel.selectedKey.value!);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureTemplateResistanceKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(CreatureTemplateResistanceKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(CreatureTemplateResistanceKey key) async {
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

  /// Shows the add dialog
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
        title: context.t.modules.creatureTemplate.titles.addResistance,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  /// Shows the edit dialog
  void _showEditDialog(BuildContext context) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.creatureTemplate.titles.editResistance,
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
