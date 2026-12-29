import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_formation_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';

class CreatureFormationView extends StatefulWidget {
  final int guid;

  const CreatureFormationView({super.key, required this.guid});

  @override
  State<CreatureFormationView> createState() => _CreatureFormationViewState();
}

class _CreatureFormationViewState extends State<CreatureFormationView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureFormationLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) => SignalBuilder(
    builder: (_) {
      if (viewModel.refreshError.value != null) {
        return Center(
          child: FoxyButton.outline(
            onPressed: viewModel.refresh,
            child: Text(context.t.modules.creature.reload),
          ),
        );
      }
      return _buildTable(viewModel.members.value);
    },
  );

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    viewModel.initSignals(widget.guid);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creature.fields.leaderGuid,
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.formationLeader,
                controller: viewModel.leaderGuidController,
                placeholder: 'leaderGUID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creature.fields.memberGuid,
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.creature,
                controller: viewModel.memberGuidController,
                placeholder: 'memberGUID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creature.fields.groupAI,
              child: FoxyFlagPicker(
                controller: viewModel.groupAIController,
                flags: CreatureFlags.formationOptions,
                title: context.t.modules.creature.fields.groupAI,
                placeholder: 'groupAI',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creature.fields.dist,
              child: FoxyNumberInput<double>(
                controller: viewModel.distController,
                placeholder: 'dist',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creature.fields.angle,
              child: FoxyNumberInput<double>(
                controller: viewModel.angleController,
                placeholder: 'angle',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creature.fields.point1,
              child: FoxyNumberInput<int>(
                controller: viewModel.point1Controller,
                placeholder: 'point_1',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creature.fields.point2,
              child: FoxyNumberInput<int>(
                controller: viewModel.point2Controller,
                placeholder: 'point_2',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable(List<CreatureFormationRow> members) {
    final first = members.firstOrNull?.member;
    final leaderGuid = first?.leaderGuid ?? widget.guid;
    final page = viewModel.page.value;
    final size = viewModel.pageSize;
    final busy = viewModel.submitting.value || viewModel.loading.value;
    return FoxyTableSection(
      card: false,
      createEnabled: !busy,
      onCreate: () => _openEditor(
        CreatureFormationEntity(
          leaderGuid: leaderGuid,
          memberGuid: first?.isLeader == true ? 0 : leaderGuid,
        ),
      ),
      page: page,
      pageSize: size,
      total: members.length,
      onPageChange: (page) => viewModel.page.value = page,
      table: FoxyDataTable<CreatureFormationRow>(
        queryVersion: page,
        loading: viewModel.loading.value,
        rows: members.skip((page - 1) * size).take(size).toList(),
        columns: [
          FoxyTableColumn.fixed(
            label: 'GUID',
            width: 120,
            cell: (_, row) => Text(row.member.memberGuid.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creature.columns.templateName,
            cell: (_, row) =>
                Text(row.templateName.isEmpty ? '-' : row.templateName),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.followDistance,
            width: 120,
            cell: (_, row) => Text(row.member.dist.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.angle,
            width: 120,
            cell: (_, row) => Text(row.member.angle.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creature.columns.lineUp,
            cell: (_, row) => Text(row.member.groupAI.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.firstTurnPoint,
            width: 120,
            cell: (_, row) => Text(row.member.point1.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.secondTurnPoint,
            width: 120,
            cell: (_, row) => Text(row.member.point2.toString()),
          ),
        ],
        onRowDoubleTap: (row) => _openEditor(row.member, editing: true),
        onRowSecondaryTapDownWithDetails: (row, details) {
          final color = FoxyTheme.colorsOf(context).destructive;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            busy: busy,
            onEdit: () => _openEditor(row.member, editing: true),
            extraItems: [
              ShadContextMenuItem(
                enabled: !busy,
                leading: Icon(
                  HugeIcons.strokeRoundedDelete02,
                  size: FoxyTheme.iconSizeMd,
                  color: color,
                ),
                onPressed: () => _remove(row.member),
                child: Text(
                  row.member.isLeader
                      ? context.t.modules.creature.dismissingFormations
                      : context.t.modules.creature.removeMember,
                  style: TextStyle(color: color),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openEditor(CreatureFormationEntity row, {bool editing = false}) {
    if (viewModel.submitting.value || viewModel.loading.value) return;
    viewModel.prepare(row);
    DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: editing
            ? context.t.modules.creature.titles.editCreatureFormation
            : context.t.modules.creature.titles.addCreatureFormation,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: () => viewModel.persist(row, editing: editing),
          editing: editing,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  Future<void> _remove(CreatureFormationEntity row) async {
    final action = row.isLeader
        ? context.t.modules.creature.dismissingFormations
        : context.t.modules.creature.removeMember;
    // Explain whether the whole formation or only one membership is removed.
    // ignore: foxy_lint/table_standard_confirm_copy
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: action,
      description: row.isLeader
          ? context.t.modules.creature.removeDescription('${row.leaderGuid}')
          : context.t.modules.creature.removeFromFormationDescription(
              '${row.memberGuid}',
            ),
      confirmText: action,
      destructive: true,
    );
    if (!mounted || !confirmed) return;
    try {
      if (row.isLeader) {
        await viewModel.disband(row);
      } else {
        await viewModel.remove(row);
      }
      if (mounted) {
        DialogUtil.instance.successMessage(
          FoxyTexts.msg.modules.creature.succeeded(action),
        );
      }
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.modules.creature.failed(
            action: action,
            reason: FoxyExceptions.describe(error),
          ),
        );
      }
    }
  }
}
