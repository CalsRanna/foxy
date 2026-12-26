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
          _catalogOutputAsset: decodedMatches(
            allOf(<Matcher>[
              contains('abstract final class FoxyFeatureCatalog'),
              contains('static const modules'),
              contains("'creatureTemplate': FoxyFeatureModule("),
              contains("primaryTable: 'creature_template'"),
              contains("filters: ['编号（entry）', '名称（name）']"),
              isNot(contains('unrelated')),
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
        '$_creature/entity/creature_template_locale_entity.dart': '''
@FoxyFullEntity(table: 'creature_template_locale')
class CreatureTemplateLocaleEntity {}
''',
        '$_creature/entity/creature_template_addon_locale_entity.dart': '''
@FoxyFullEntity(table: 'creature_template_addon_locale')
class CreatureTemplateAddonLocaleEntity {}
''',
        '$_creature/entity/npc_vendor_locale_entity.dart': '''
@FoxyFullEntity(table: 'npc_vendor_locale')
class NpcVendorLocaleEntity {}
''',
        '$_creature/picker/creature_locale_picker_delegates.dart': '''
class CreatureLocalePickerDelegates {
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
          _catalogOutputAsset: decodedMatches(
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

  test('reads inline filters and ignores unconnected helpers', () async {
    final assets = _assets(
      layout: """const FoxyListPageLayout(filters: [
        FoxyStringInput(placeholder: '名称（name）'),
        FoxyIntFilterInput(placeholder: '编号（entry）'),
      ])""",
    );
    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _catalogInputAsset,
      outputs: {
        _catalogOutputAsset: decodedMatches(
          allOf(
            contains("filters: ['名称（name）', '编号（entry）']"),
            isNot(contains("filters: ['编号（entry）'")),
            isNot(contains('unrelated')),
          ),
        ),
      },
    );
  });

  for (final (reason, filters) in [
    ('external builder', 'external.filters()'),
    ('conditional returns', '_conditionalFields()'),
    ('dynamic placeholder', '[FoxyStringInput(placeholder: label)]'),
    (
      'missing placeholder',
      "[FoxyStringInput(placeholder: '名称（name）'), FoxyIntFilterInput()]",
    ),
    ('spread element', '[...otherFields]'),
  ]) {
    test('rejects list filters with $reason', () async {
      final logs = <String>[];
      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        _assets(layout: 'FoxyListPageLayout(filters: $filters)'),
        isInput: (assetId) => assetId == _catalogInputAsset,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(
        logContains(
          logs,
          'Cannot extract filters for CreatureTemplateListPage',
        ),
        isTrue,
      );
      expect(logContains(logs, 'creature_template_list_page.dart'), isTrue);
      expect(logContains(logs, 'FoxyListPageLayout.filters'), isTrue);
    });
  }

  test('the catalog ignores flat entry points and pages', () async {
    const flatCatalog = 'foxy|lib/router/foxy_feature_catalog.dart';
    final assets = _assets();
    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      {
        ...assets,
        flatCatalog: _catalogInputSource,
        'foxy|lib/page/creature_template_list_page.dart':
            assets['$_creature/page/creature_template/creature_template_list_page.dart']!,
      },
      isInput: (id) => id == _catalogInputAsset || id == flatCatalog,
      outputs: {
        _catalogOutputAsset: decodedMatches(
          contains("primaryTable: 'creature_template'"),
        ),
      },
    );
  });

  test('fails when a list page primary table cannot be resolved', () async {
    final assets = {
      ..._assets(),
      '$_creature/page/orphan/orphan_list_page.dart': '''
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
      '$_creature/page/creature_template/dup_list_page.dart': '''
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

const _catalogInputAsset = 'foxy|lib/app/catalog/foxy_feature_catalog.dart';

const _catalogInputSource = '''
part 'foxy_feature_catalog.g.dart';
''';

const _catalogOutputAsset =
    'foxy|lib/app/catalog/foxy_feature_catalog.foxy_feature_catalog.g.part';

const _creature = '$_gameData/creature';

const _gameData = 'foxy|lib/feature/game_data';

Map<String, String> _assets({
  String layout = 'FoxyListPageLayout(filters: _searchFields())',
}) => {
  annotationAsset: annotationSource,
  _catalogInputAsset: _catalogInputSource,
  '$_creature/entity/creature_template_entity.dart': '''
@FoxyFullEntity()
class CreatureTemplateEntity {}
''',
  '$_creature/entity/creature_template_addon_entity.dart': '''
@FoxyFullEntity(table: 'creature_template_addon')
class CreatureTemplateAddonEntity {}
''',
  '$_creature/entity/npc_vendor_entity.dart': '''
@FoxyFullEntity()
class NpcVendorEntity {}
''',
  '$_gameData/loot/entity/creature_loot_template_entity.dart': '''
@FoxyFullEntity()
class CreatureLootTemplateEntity {}
''',
  '$_gameData/reference/entity/emote_text_data_entity.dart': '''
@FoxyFullEntity(table: 'foxy.dbc_emotes_text_data')
class EmoteTextDataEntity {}
''',
  '$_creature/view_model/creature_template_detail_view_model.dart': '''
@FoxyDetailViewModel()
class CreatureTemplateDetailViewModel {}
''',
  '$_gameData/reference/view_model/emote_text_data_detail_view_model.dart': '''
@FoxyDetailViewModel()
class EmoteTextDataDetailViewModel {}
''',
  '$_creature/view_model/creature_template_list_view_model.dart': '''
@FoxyListViewModel()
class CreatureTemplateListViewModel {}
''',
  '$_creature/view_model/creature_template_addon_linked_detail_view_model.dart':
      '''
@FoxyLinkedDetailViewModel()
class CreatureTemplateAddonLinkedDetailViewModel {}
''',
  '$_creature/view_model/npc_vendor_linked_list_view_model.dart': '''
@FoxyLinkedListViewModel()
class NpcVendorLinkedListViewModel {}
''',
  '$_gameData/loot/view_model/shared_loot_global_list_view_model.dart': '''
class SharedLootGlobalListViewModel {}
''',
  '$_creature/page/creature_template/creature_template_list_page.dart':
      '''
class CreatureTemplateListPage extends StatefulWidget {}
class _CreatureTemplateListPageState extends State<CreatureTemplateListPage> {
  final viewModel = GetIt.instance.get<CreatureTemplateListViewModel>();
  Widget build() => $layout;
  List<Widget> _buildFilters() => [FoxyStringInput(placeholder: 'unrelated')];
  List<Widget> _conditionalFields() {
    if (compact) return [];
    return [FoxyStringInput(placeholder: '名称（name）')];
  }
  List<Widget> _searchFields() {
    return [
      FoxyIntFilterInput(controller: viewModel.entry, placeholder: '编号（entry）',
          onSubmitted: (_) => log(placeholder: 'unrelated')),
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
class Other {
  List<Widget> _searchFields() => [FoxyStringInput(placeholder: 'unrelated')];
}
''',
  '$_creature/page/creature_template/creature_template_detail_page.dart': '''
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
  '$_creature/page/creature_template/creature_template_addon_view.dart': '''
class CreatureTemplateAddonView extends StatefulWidget {}
class _CreatureTemplateAddonViewState extends State<CreatureTemplateAddonView> {
  final viewModel = GetIt.instance.get<CreatureTemplateAddonLinkedDetailViewModel>();
}
''',
  '$_creature/page/creature_template/npc_vendor_view.dart': '''
class NpcVendorView extends StatefulWidget {}
class _NpcVendorViewState extends State<NpcVendorView> {
  final viewModel = GetIt.instance.get<NpcVendorLinkedListViewModel>();
}
''',
  '$_gameData/reference/page/emote_text/emote_text_data_sub_view.dart': '''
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
  '$_gameData/quest/page/quest/entity_quest_relation_view.dart': '''
class EntityQuestRelationView extends StatefulWidget {}
class _EntityQuestRelationViewState extends State<EntityQuestRelationView> {
  final viewModel = GetIt.instance.get<EntityQuestRelationViewModel>();
  Widget build() => FoxyTableSection();
}
''',
  '$_gameData/loot/page/creature_loot_template/creature_loot_template_list_page.dart':
      '''
class CreatureLootTemplateListPage extends StatefulWidget {}
class _CreatureLootTemplateListPageState extends State<CreatureLootTemplateListPage> {
  final viewModel = GetIt.instance.get<SharedLootGlobalListViewModel>();
  List<Widget> _lootFilters() => [
    FoxyStringInput(placeholder: '掉落组编号（Entry）'),
  ];
  Widget build() => FoxyListPageLayout(filters: _lootFilters());
  void _navigateToDetail() {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: CreatureLootTemplateDetailRoute(),
      parentMenu: RouterMenu.creatureLootTemplate,
    );
  }
}
''',
};
