import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_list_view_model.dart';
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
  menu: RouterMenu.mailLootTemplate,
  entity: MailLootTemplateEntity,
  filters: (
    entry: FoxyFilterMessages.creatureLootTemplateEntry,
    subject: FoxyFilterMessages.mailLootTemplateSubjectLangZhCN,
    name: FoxyFilterMessages.itemExtendedCostName,
  ),
);

@RoutePage()
class MailLootTemplateListPage extends StatefulWidget {
  const MailLootTemplateListPage({super.key});

  @override
  State<MailLootTemplateListPage> createState() =>
      _MailLootTemplateListPageState();
}

class _MailLootTemplateListPageState extends State<MailLootTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<MailLootTemplateListViewModel>();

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
        controller: viewModel.subjectController,
        placeholder: context.t.resolve(_module.filters.subject),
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
      table: FoxyDataTable<BriefMailLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.mailLootTemplate.columns.mailTheme,
            width: 180,
            cell: (_, template) => Text(
              template.subject.isNotEmpty
                  ? '${template.subject} (${template.entry})'
                  : template.entry.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.mailLootTemplate.columns.itemLineMarking,
            cell: (context, template) {
              if (template.reference > 0) {
                return Text(
                  context.t.modules.mailLootTemplate.rQuoteFallingTemplate(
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
            label:
                context.t.modules.mailLootTemplate.columns.referenceTemplates,
            width: 120,
            cell: (_, template) => template.reference > 0
                ? Text(template.reference.toString())
                : const SizedBox.shrink(),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.mailLootTemplate.columns.chance,
            width: 120,
            cell: (_, template) =>
                Text('${template.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.mailLootTemplate.columns.minCount,
            width: 120,
            cell: (_, template) => Text(template.minCount.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.mailLootTemplate.columns.maxCount,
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

  Future<void> _copy(MailLootTemplateKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(MailLootTemplateKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({MailLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: MailLootTemplateDetailRoute(mailLootTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
