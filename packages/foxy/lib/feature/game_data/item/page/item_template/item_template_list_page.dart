import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_helpers.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_list_view_model.dart';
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
  menu: RouterMenu.itemTemplate,
  entity: ItemTemplateEntity,
  filters: (
    entry: FoxyFilterMessages.creatureTemplateEntry,
    name: FoxyFilterMessages.creatureTemplateName,
  ),
);

@RoutePage()
class ItemTemplateListPage extends StatefulWidget {
  const ItemTemplateListPage({super.key});

  @override
  State<ItemTemplateListPage> createState() => _ItemTemplateListPageState();
}

class _ItemTemplateListPageState extends State<ItemTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ItemTemplateListViewModel>();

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
      table: FoxyDataTable<BriefItemTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.name,
            cell: (context, item) {
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                item.quality,
              );
              return FoxyIconText(
                iconPath: item.inventoryIcon,
                name: item.displayName,
                nameColor: qualityColor,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemTemplate.columns.labelClass,
            width: 120,
            cell: (_, item) => Text(
              context.t.resolve(ItemHelpers.getItemClassName(item.classId)),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemTemplate.columns.subclass,
            width: 120,
            cell: (_, item) => Text(
              context.t.resolve(
                ItemHelpers.getItemSubclassName(item.classId, item.subclass),
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemTemplate.columns.slot,
            width: 120,
            cell: (_, item) => Text(
              context.t.resolve(
                ItemHelpers.getItemInventoryTypeName(item.inventoryType),
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemTemplate.columns.itemLevel,
            width: 120,
            cell: (_, item) => Text(item.itemLevel.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemTemplate.columns.reqLevel,
            width: 120,
            cell: (_, item) => Text(item.requiredLevel.toString()),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(int key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ItemTemplateDetailRoute(itemTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
