import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Embedded SmartAI (`smart_scripts`) sub-tab for a creature (`sourceType = 0`)
/// or gameobject (`sourceType = 1`).
///
/// Reuses [SmartScriptListViewModel] and [SmartScriptDetailRoute] so the full
/// dynamic SmartAI editor stays in one place.
class EntitySmartScriptView extends StatefulWidget {
  final int entryOrGuid;
  final int sourceType;

  const EntitySmartScriptView({
    super.key,
    required this.entryOrGuid,
    required this.sourceType,
  });

  @override
  State<EntitySmartScriptView> createState() => _EntitySmartScriptViewState();
}

class _EntitySmartScriptViewState extends State<EntitySmartScriptView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SmartScriptListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) => FoxyTableSection(
        card: false,
        onCreate: () => _openDetail(),
        createEnabled: widget.entryOrGuid != 0,
        page: viewModel.page.value,
        total: viewModel.total.value,
        onPageChange: viewModel.paginate,
        table: FoxyDataTable<BriefSmartScriptEntity>(
          queryVersion: viewModel.queryVersion.value,
          loading: viewModel.loading.value,
          rows: viewModel.items.value,
          columns: [
            FoxyTableColumn.fixed(
              label: context.t.modules.smartScript.columns.serialNumber,
              width: 120,
              cell: (_, item) => Text('${item.id} (${item.link})'),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.smartScript.columns.events,
              cell: (context, item) => Text(
                context.t.definition(
                  SmartScriptConstants.eventTypes[item.eventType] ??
                      item.eventType.toString(),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.smartScript.columns.actions,
              cell: (context, item) => Text(
                context.t.definition(
                  SmartScriptConstants.actionTypes[item.actionType] ??
                      item.actionType.toString(),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.smartScript.columns.objective,
              cell: (context, item) => Text(
                context.t.definition(
                  SmartScriptConstants.targetTypes[item.targetType] ??
                      item.targetType.toString(),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.smartScript.columns.comment,
              cell: (_, item) => Text(
                item.comment.isNotEmpty ? item.comment : '-',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
          onRowDoubleTap: (item) => _openDetail(key: item.key),
          onRowSecondaryTapDownWithDetails: (item, details) {
            FoxyContextMenu.showRecordActions(
              context: context,
              position: details.globalPosition,
              onEdit: () => _openDetail(key: item.key),
              onCopy: () => _copy(item.key),
              onDelete: () => _destroy(item.key),
              busy: viewModel.submitting.value,
            );
          },
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant EntitySmartScriptView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entryOrGuid != widget.entryOrGuid ||
        oldWidget.sourceType != widget.sourceType) {
      _syncFilters();
      if (widget.entryOrGuid != 0) viewModel.search();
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
    _syncFilters();
    if (widget.entryOrGuid != 0) {
      viewModel.initSignals();
    }
  }

  Future<void> _copy(SmartScriptKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(SmartScriptKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _openDetail({SmartScriptKey? key}) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: SmartScriptDetailRoute(
        scriptKey: key,
        initialEntryOrGuid: key == null ? widget.entryOrGuid : null,
        initialSourceType: key == null ? widget.sourceType : null,
      ),
      menu: RouterMenu.smartScript,
      onPopped: () {
        if (mounted && widget.entryOrGuid != 0) viewModel.search();
      },
    );
  }

  void _syncFilters() {
    viewModel.entryOrGuidController.init(widget.entryOrGuid);
    viewModel.sourceTypeController.init(widget.sourceType);
  }
}
