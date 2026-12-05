import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test(
    'aggregates module primary tables, list filters, and detail sub-tabs',
    () async {
      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        _assets(),
        isInput: (assetId) => assetId == _catalogInputAsset,
        outputs: {
          'foxy|lib/router/foxy_feature_catalog.foxy_feature_catalog.g.part':
              decodedMatches(
                allOf(<Matcher>[
                  contains('abstract final class FoxyFeatureCatalog'),
                  contains('static const modules'),
                  contains("'creatureTemplate': FoxyFeatureModule("),
                  contains("primaryTable: 'creature_template'"),
                  contains("filters: ['编号（entry）', '名称（name）']"),
                  contains("label: '模板补充'"),
                  contains("table: 'creature_template_addon'"),
                  contains('kind: FoxyFeatureTabKind.form'),
                  contains("label: '商人'"),
                  contains("table: 'npc_vendor'"),
                  contains('kind: FoxyFeatureTabKind.table'),
                  contains("label: '文本内容'"),
                  contains("table: 'foxy.dbc_emotes_text_data'"),
                  contains(
                    "FoxyFeatureTab(label: '关联任务', kind: FoxyFeatureTabKind.table)",
                  ),
                  contains("'creatureLootTemplate': FoxyFeatureModule("),
                  contains("primaryTable: 'creature_loot_template'"),
                  contains("filters: ['掉落组编号（Entry）']"),
                ]),
              ),
        },
      );
    },
  );

  test(
    'attaches localeTable only for locale entities wired into delegates',
    () async {
      final assets = {
        ..._assets(),
        'foxy|lib/entity/creature_template_locale_entity.dart': '''
@FoxyFullEntity(table: 'creature_template_locale')
class CreatureTemplateLocaleEntity {}
''',
        'foxy|lib/entity/creature_template_addon_locale_entity.dart': '''
@FoxyFullEntity(table: 'creature_template_addon_locale')
class CreatureTemplateAddonLocaleEntity {}
''',
        'foxy|lib/entity/npc_vendor_locale_entity.dart': '''
@FoxyFullEntity(table: 'npc_vendor_locale')
class NpcVendorLocaleEntity {}
''',
        'foxy|lib/widget/picker/delegate/foxy_locale_picker_delegates.dart': '''
class FoxyLocalePickerDelegates {
  Object buildPrimary() => CreatureTemplateLocaleEntity();
  Object buildTab() => CreatureTemplateAddonLocaleEntity();
}
''',
      };

      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        assets,
        isInput: (assetId) => assetId == _catalogInputAsset,
        outputs: {
          'foxy|lib/router/foxy_feature_catalog.foxy_feature_catalog.g.part':
              decodedMatches(
                allOf(<Matcher>[
                  contains("localeTable: 'creature_template_locale'"),
                  contains("localeTable: 'creature_template_addon_locale'"),
                  isNot(contains('npc_vendor_locale')),
                ]),
              ),
        },
      );
    },
  );

  test('fails when a list page primary table cannot be resolved', () async {
    final assets = {
      ..._assets(),
      'foxy|lib/page/orphan/orphan_list_page.dart': '''
class OrphanListPage {
  void _go() {
    facade.navigateToDetail(
      route: OrphanDetailRoute(),
      parentMenu: RouterMenu.orphan,
    );
  }
}
''',
    };
    final logs = <String>[];

    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _catalogInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );

    expect(
      logContains(logs, 'Cannot resolve primary table for OrphanListPage'),
      isTrue,
    );
  });

  test('fails when two list pages claim the same RouterMenu', () async {
    final assets = {
      ..._assets(),
      'foxy|lib/page/creature_template/dup_list_page.dart': '''
class DupListPage {
  final viewModel = GetIt.instance.get<CreatureTemplateListViewModel>();
  void _go() {
    facade.navigateToDetail(
      route: CreatureTemplateDetailRoute(),
      parentMenu: RouterMenu.creatureTemplate,
    );
  }
}
''',
    };
    final logs = <String>[];

    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _catalogInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );

    expect(logContains(logs, 'Duplicate RouterMenu.creatureTemplate'), isTrue);
  });
}

const _catalogInputAsset = 'foxy|lib/router/foxy_feature_catalog.dart';

const _catalogInputSource = '''
part 'foxy_feature_catalog.g.dart';
''';

Map<String, String> _assets() => {
  annotationAsset: annotationSource,
  _catalogInputAsset: _catalogInputSource,
  'foxy|lib/entity/creature_template_entity.dart': '''
@FoxyFullEntity()
class CreatureTemplateEntity {}
''',
  'foxy|lib/entity/creature_template_addon_entity.dart': '''
@FoxyFullEntity(table: 'creature_template_addon')
class CreatureTemplateAddonEntity {}
''',
  'foxy|lib/entity/npc_vendor_entity.dart': '''
@FoxyFullEntity()
class NpcVendorEntity {}
''',
  'foxy|lib/entity/creature_loot_template_entity.dart': '''
@FoxyFullEntity()
class CreatureLootTemplateEntity {}
''',
  'foxy|lib/entity/emote_text_data_entity.dart': '''
@FoxyFullEntity(table: 'foxy.dbc_emotes_text_data')
class EmoteTextDataEntity {}
''',
  'foxy|lib/view_model/creature_template_detail_view_model.dart': '''
@FoxyDetailViewModel()
class CreatureTemplateDetailViewModel {}
''',
  'foxy|lib/view_model/emote_text_data_detail_view_model.dart': '''
@FoxyDetailViewModel()
class EmoteTextDataDetailViewModel {}
''',
  'foxy|lib/view_model/creature_template_list_view_model.dart': '''
@FoxyListViewModel()
class CreatureTemplateListViewModel {}
''',
  'foxy|lib/view_model/creature_template_addon_linked_detail_view_model.dart':
      '''
@FoxyLinkedDetailViewModel()
class CreatureTemplateAddonLinkedDetailViewModel {}
''',
  'foxy|lib/view_model/npc_vendor_linked_list_view_model.dart': '''
@FoxyLinkedListViewModel()
class NpcVendorLinkedListViewModel {}
''',
  'foxy|lib/view_model/shared_loot_global_list_view_model.dart': '''
class SharedLootGlobalListViewModel {}
''',
  'foxy|lib/page/creature_template/creature_template_list_page.dart': '''
class CreatureTemplateListPage extends StatefulWidget {}
class _CreatureTemplateListPageState extends State<CreatureTemplateListPage> {
  final viewModel = GetIt.instance.get<CreatureTemplateListViewModel>();
  List<Widget> _buildFilters() {
    return [
      FoxyStringInput(controller: viewModel.entry, placeholder: '编号（entry）'),
      FoxyStringInput(controller: viewModel.name, placeholder: '名称（name）'),
    ];
  }
  void _navigateToDetail() {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: CreatureTemplateDetailRoute(),
      parentMenu: RouterMenu.creatureTemplate,
    );
  }
}
''',
  'foxy|lib/page/creature_template/creature_template_detail_page.dart': '''
class CreatureTemplateDetailPage extends StatefulWidget {}
class _CreatureTemplateDetailPageState extends State<CreatureTemplateDetailPage> {
  Widget build() {
    const tabs = [
      Text('基本信息'),
      Text('模板补充'),
      Text('商人'),
      Text('文本内容'),
      Text('关联任务'),
    ];
    return FoxyTab(
      tabs: tabs,
      contents: [
        CreatureTemplateView(),
        CreatureTemplateAddonView(),
        NpcVendorView(),
        EmoteTextDataSubView(),
        EntityQuestRelationView(),
      ],
    );
  }
}
''',
  'foxy|lib/page/creature_template/creature_template_addon_view.dart': '''
class CreatureTemplateAddonView extends StatefulWidget {}
class _CreatureTemplateAddonViewState extends State<CreatureTemplateAddonView> {
  final viewModel = GetIt.instance.get<CreatureTemplateAddonLinkedDetailViewModel>();
}
''',
  'foxy|lib/page/creature_template/npc_vendor_view.dart': '''
class NpcVendorView extends StatefulWidget {}
class _NpcVendorViewState extends State<NpcVendorView> {
  final viewModel = GetIt.instance.get<NpcVendorLinkedListViewModel>();
}
''',
  'foxy|lib/page/emote_text/emote_text_data_sub_view.dart': '''
class EmoteTextDataSubView extends StatefulWidget {
  final CreatureTemplateDetailViewModel parentViewModel;
  const EmoteTextDataSubView(this.parentViewModel);
}
class _EmoteTextDataSubViewState extends State<EmoteTextDataSubView> {
  Widget build() => FoxyTableSection();
  void edit() {
    GetIt.instance.get<EmoteTextDataDetailViewModel>();
  }
}
''',
  'foxy|lib/page/quest/entity_quest_relation_view.dart': '''
class EntityQuestRelationView extends StatefulWidget {}
class _EntityQuestRelationViewState extends State<EntityQuestRelationView> {
  final viewModel = GetIt.instance.get<EntityQuestRelationViewModel>();
  Widget build() => FoxyTableSection();
}
''',
  'foxy|lib/page/creature_loot_template/creature_loot_template_list_page.dart':
      '''
class CreatureLootTemplateListPage extends StatefulWidget {}
class _CreatureLootTemplateListPageState extends State<CreatureLootTemplateListPage> {
  final viewModel = GetIt.instance.get<SharedLootGlobalListViewModel>();
  List<Widget> _buildFilters() => [
    FoxyStringInput(placeholder: '掉落组编号（Entry）'),
  ];
  void _navigateToDetail() {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: CreatureLootTemplateDetailRoute(),
      parentMenu: RouterMenu.creatureLootTemplate,
    );
  }
}
''',
};
