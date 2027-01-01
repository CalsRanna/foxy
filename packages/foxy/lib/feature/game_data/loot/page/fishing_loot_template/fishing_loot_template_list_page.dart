import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.fishingLootTemplate,
  entity: FishingLootTemplateEntity,
  filters: (
    entry: FoxyFilterMessages.creatureLootTemplateEntry,
    areaName: FoxyFilterMessages.fishingLootTemplateAreanameLangZhCN,
    name: FoxyFilterMessages.itemExtendedCostName,
  ),
);

@RoutePage()
class FishingLootTemplateListPage extends StatefulWidget {
  const FishingLootTemplateListPage({super.key});

  @override
  State<FishingLootTemplateListPage> createState() =>
      _FishingLootTemplateListPageState();
}

class _FishingLootTemplateListPageState
    extends State<FishingLootTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<FishingLootTemplateListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;
  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: _module.menu.listTitle(context.t),
      filters: _buildFilters(),
      onSearch: viewModel.search,
      child: SignalBuilder(builder: (_) => _buildTable()),
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    viewModel.initSignals();
  }

  List<FoxyStringInput> _buildFilters() {
    return [
      FoxyIntFilterInput(
        controller: viewModel.entryController,
        placeholder: context.t.resolve(_module.filters.entry),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.areaNameController,
        placeholder: context.t.resolve(_module.filters.areaName),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: context.t.resolve(_module.filters.name),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final templates = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefFishingLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.fishingLootTemplate.columns.area,
            width: 180,
            cell: (_, template) => Text(
              template.areaName.isNotEmpty
                  ? '${template.areaName} (${template.entry})'
                  : template.entry.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label:
                context.t.modules.fishingLootTemplate.columns.itemLineMarking,
            cell: (context, template) {
              if (template.reference > 0) {
                return Text(
                  context.t.modules.fishingLootTemplate.rQuoteFallingTemplate(
                    '${template.reference}',
                  ),
                  style: TextStyle(
                    color: FoxyTheme.colorsOf(context).mutedForeground,
                  ),
                );
              }
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                template.itemQuality,
              );
              if (template.displayName.isEmpty) {
                return Text(
                  template.item.toString(),
                  style: TextStyle(color: qualityColor),
                );
              }
              return FoxyIconText(
                iconPath: template.itemIcon,
                name: template.displayName,
                nameColor: qualityColor,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context
                .t
                .modules
                .fishingLootTemplate
                .columns
                .referenceTemplates,
            width: 120,
            cell: (_, template) => Text(
              template.reference > 0 ? template.reference.toString() : '-',
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.fishingLootTemplate.columns.chance,
            width: 120,
            cell: (_, template) =>
                Text('${template.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.fishingLootTemplate.columns.minCount,
            width: 120,
            cell: (_, template) => Text(template.minCount.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.fishingLootTemplate.columns.maxCount,
            width: 120,
            cell: (_, template) => Text(template.maxCount.toString()),
          ),
        ],
        onRowDoubleTap: (template) => _navigateToDetail(key: template.key),
        onRowSecondaryTapDownWithDetails: (template, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: template.key),
            onCopy: () => _copy(template.key),
            onDelete: () => _destroy(template.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(FishingLootTemplateKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(FishingLootTemplateKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({FishingLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: FishingLootTemplateDetailRoute(fishingLootTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
