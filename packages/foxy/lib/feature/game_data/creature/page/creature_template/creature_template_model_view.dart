import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_model_entity.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_model_linked_list_view_model.dart';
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

/// Creature display models sub-tab (`creature_template_model`).
class CreatureTemplateModelView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateModelView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateModelView> createState() =>
      _CreatureTemplateModelViewState();
}

class _CreatureTemplateModelViewState extends State<CreatureTemplateModelView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureTemplateModelLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant CreatureTemplateModelView oldWidget) {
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
              label: context.t.modules.creatureTemplate.fields.idx,
              child: FoxyNumberInput<int>(
                controller: viewModel.idxController,
                placeholder: 'Idx',
              ),
            ),
            FoxyFormItem(
              label:
                  context.t.modules.creatureTemplate.fields.creatureDisplayID,
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.creatureDisplayInfo,
                controller: viewModel.creatureDisplayIDController,
                placeholder: 'CreatureDisplayID',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.displayScale,
              child: FoxyNumberInput<double>(
                controller: viewModel.displayScaleController,
                placeholder: 'DisplayScale',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.probability,
              child: FoxyNumberInput<double>(
                controller: viewModel.probabilityController,
                placeholder: 'Probability',
              ),
            ),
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
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefCreatureTemplateModelEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.labelIndex,
            width: 120,
            cell: (_, item) => Text(item.idx.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.showId,
            width: 120,
            cell: (_, item) => Text(item.creatureDisplayID.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.modelName,
            cell: (_, item) => Text(
              item.modelName.isNotEmpty ? item.modelName : '-',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.scale,
            width: 120,
            cell: (_, item) => Text(item.displayScale.toString()),
          ),
          FoxyTableColumn.fixed(
            label:
                context.t.modules.creatureTemplate.columns.probabilityOfWeights,
            width: 120,
            cell: (_, item) => Text(item.probability.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.build,
            width: 120,
            cell: (_, item) => Text(item.verifiedBuild.toString()),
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
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureTemplateModelKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(CreatureTemplateModelKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(CreatureTemplateModelKey key) async {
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
        title: context.t.modules.creatureTemplate.titles.newAppearanceModel,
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
        title: context.t.modules.creatureTemplate.titles.editSkinModel,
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
