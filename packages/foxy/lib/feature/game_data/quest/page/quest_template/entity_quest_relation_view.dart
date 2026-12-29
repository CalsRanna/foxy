import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/entity_quest_relation_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Reverse quest relation sub-tab (`*_queststarter` + `*_questender`) shown on
/// [CreatureTemplateDetailPage] and [GameObjectTemplateDetailPage].
class EntityQuestRelationView extends StatefulWidget {
  final int entityId;
  final bool isGameObject;

  const EntityQuestRelationView({
    super.key,
    required this.entityId,
    required this.isGameObject,
  });

  @override
  State<EntityQuestRelationView> createState() =>
      _EntityQuestRelationViewState();
}

class _EntityQuestRelationViewState extends State<EntityQuestRelationView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<EntityQuestRelationViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        return FoxyTableSection(
          card: false,
          onCreate: _showCreateDialog,
          createEnabled: widget.entityId > 0,
          page: viewModel.page.value,
          total: viewModel.total,
          onPageChange: viewModel.paginate,
          table: FoxyDataTable<EntityQuestRelation>(
            queryVersion: viewModel.queryVersion.value,
            loading: viewModel.loading.value,
            rows: viewModel.pageItems.value,
            columns: [
              FoxyTableColumn.fixed(
                label: context.t.modules.questTemplate.columns.questId,
                width: 120,
                cell: (_, row) => Text(row.questId.toString()),
              ),
              FoxyTableColumn.flex(
                label: context.t.modules.questTemplate.columns.taskTitle,
                cell: (_, row) => Text(
                  row.questTitle.isNotEmpty ? row.questTitle : '-',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              FoxyTableColumn.fixed(
                label: context.t.modules.questTemplate.columns.linkage,
                width: 140,
                cell: (_, row) => Text(context.t.metadata(row.roleLabel)),
              ),
            ],
            onRowDoubleTap: (row) => _openQuest(row.questId),
            onRowSecondaryTapDownWithDetails: (row, details) {
              FoxyContextMenu.showRecordActions(
                context: context,
                position: details.globalPosition,
                onEdit: () => _openQuest(row.questId),
                onDelete: () => _remove(row),
                busy: viewModel.submitting.value,
              );
            },
          ),
        );
      },
    );
  }

  @override
  void didUpdateWidget(covariant EntityQuestRelationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entityId != widget.entityId ||
        oldWidget.isGameObject != widget.isGameObject) {
      viewModel.initSignals(
        entityId: widget.entityId,
        isGameObject: widget.isGameObject,
      );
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
    viewModel.initSignals(
      entityId: widget.entityId,
      isGameObject: widget.isGameObject,
    );
  }

  void _openQuest(int questId) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: QuestTemplateDetailRoute(questTemplateKey: questId),
      menu: RouterMenu.questTemplate,
      onPopped: () {
        if (mounted) viewModel.refresh();
      },
    );
  }

  Future<void> _remove(EntityQuestRelation relation) => DialogUtil.instance
      .deleteRecord(context, () => viewModel.removeRelation(relation));

  void _showCreateDialog() {
    viewModel.prepareCreate();
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: context.t.modules.questTemplate.titles.addTaskAssociate,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.storeRelation,
        ),
        child: FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.questTemplate.fields.questId,
              child: FoxyEntityPicker(
                delegate: QuestEntityPickerDelegates.questTemplate,
                controller: viewModel.questIdController,
                placeholder: 'quest',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.questTemplate.fields.role,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.questTemplate.fields.role,
                controller: viewModel.roleController,
                options: EntityQuestRelationViewModel.roleOptions,
                placeholder: 'role',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
