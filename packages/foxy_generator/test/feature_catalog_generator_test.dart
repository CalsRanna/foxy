import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('reads translated filters and tabs without resolving Flutter', () async {
    final assets = _assets(filters: '(entry: FoxyConstMessages.filtersEntry,)');
    const detail =
        '$_creature/page/creature_template/creature_template_detail_page.dart';
    assets[detail] = assets[detail]!.replaceFirst(
      "Text('模板补充')",
      "Text(context.t.tabs.addon)",
    );
    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      assets,
      isInput: (id) => id == _catalogInputAsset,
      outputs: {
        _catalogOutputAsset: decodedMatches(
          allOf(
            contains('filters: [FoxyConstMessages.filtersEntry]'),
            contains('label: FoxyConstMessages.tabsAddon'),
          ),
        ),
      },
    );
  });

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
              contains(
                "filters: [\n        FoxyMessage.literal('编号（entry）'),\n"
                "        FoxyMessage.literal('名称（name）'),\n      ]",
              ),
              isNot(contains('unrelated')),
              contains("label: FoxyMessage.literal('模板补充')"),
              contains("table: 'creature_template_addon'"),
              contains('kind: FoxyFeatureTabKind.form'),
              contains("label: FoxyMessage.literal('商人')"),
              contains("table: 'npc_vendor'"),
              contains('kind: FoxyFeatureTabKind.table'),
              contains("label: FoxyMessage.literal('文本内容')"),
              contains("table: 'foxy.dbc_emotes_text_data'"),
              contains("label: FoxyMessage.literal('关联任务')"),
              contains("'creatureLootTemplate': FoxyFeatureModule("),
              contains("primaryTable: 'creature_loot_template'"),
              contains("filters: [FoxyMessage.literal('掉落组编号（Entry）')]"),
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

  test(
    'uses declaration order even when widgets and navigation change',
    () async {
      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        _assets(filters: "(name: '名称（name）', entry: '编号（entry）')"),
        isInput: (id) => id == _catalogInputAsset,
        outputs: {
          _catalogOutputAsset: decodedMatches(
            allOf(
              contains(
                "filters: [\n        FoxyMessage.literal('名称（name）'),\n"
                "        FoxyMessage.literal('编号（entry）'),\n      ]",
              ),
              isNot(
                contains(
                  "filters: [\n        FoxyMessage.literal('编号（entry）')",
                ),
              ),
              isNot(contains('unrelated')),
            ),
          ),
        },
      );
    },
  );

  test('a sub-view with no resolvable form model reports its tab', () async {
    const view =
        '$_creature/page/creature_template/creature_template_addon_view.dart';
    final assets = _assets();
    assets[view] = assets[view]!.replaceFirst(
      'CreatureTemplateAddonLinkedDetailViewModel',
      'EntityQuestRelationViewModel',
    );
    final logs = <String>[];
    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _catalogInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(logContains(logs, 'contents[1]'), isTrue);
    expect(logContains(logs, 'CreatureTemplateAddonView'), isTrue);
  });

  for (final (before, after, diagnostic) in [
    ("Text('模板补充')", 'Text(addonLabel)', 'tabs[1]'),
    ('CreatureTemplateAddonView(),', 'buildAddon(),', 'contents[1]'),
    ('CreatureTemplateAddonView(),', 'addon,', 'contents[1]'),
    ('CreatureTemplateAddonView(),', '', 'same length'),
    ('tabs: tabs,', 'tabs: buildTabs(),', 'list literals'),
  ]) {
    test('rejects replacing $before with $after in a detail tab', () async {
      const page =
          '$_creature/page/creature_template/creature_template_detail_page.dart';
      final assets = _assets();
      assets[page] =
          "const addonLabel = '模板补充';\n"
          "${assets[page]!.replaceFirst(before, after)}";
      final logs = <String>[];
      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        assets,
        isInput: (assetId) => assetId == _catalogInputAsset,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(logContains(logs, diagnostic), isTrue);
      expect(logContains(logs, 'creature_template_detail_page.dart'), isTrue);
    });
  }

  for (final (reason, filters) in [
    ('external declaration', 'external.filters'),
    ('positional field', "('编号（entry）',)"),
    ('dynamic label', '(name: label)'),
    ('empty label', "(name: ' ')"),
  ]) {
    test('rejects module filters with $reason', () async {
      final logs = <String>[];
      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        _assets(filters: filters),
        isInput: (assetId) => assetId == _catalogInputAsset,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(logContains(logs, 'FoxyListModule.filters'), isTrue);
      expect(logContains(logs, 'creature_template_list_page.dart'), isTrue);
    });
  }

  test(
    'missing module metadata fails even with recognizable navigation',
    () async {
      final logs = <String>[];
      await testBuilder(
        foxyFeatureCatalogBuilder(BuilderOptions.empty),
        {
          ..._assets(),
          '$_creature/page/orphan/orphan_list_page.dart': '''
class OrphanListPage {
  void open() => facade.navigateToDetail(
    route: OrphanDetailRoute(),
    parentMenu: RouterMenu.orphan,
  );
}
''',
        },
        isInput: (id) => id == _catalogInputAsset,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(logContains(logs, 'FoxyListModule'), isTrue);
      expect(logContains(logs, 'orphan_list_page.dart'), isTrue);
    },
  );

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
const _module = FoxyListModule(menu: RouterMenu.orphan, entity: OrphanEntity, filters: ());
class OrphanListPage {}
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
      logContains(logs, 'Cannot resolve OrphanEntity for OrphanListPage'),
      isTrue,
    );
  });

  test('fails when two list pages claim the same RouterMenu', () async {
    final assets = {
      ..._assets(),
      '$_creature/page/creature_template/dup_list_page.dart': '''
const _module = FoxyListModule(menu: RouterMenu.creatureTemplate, entity: CreatureTemplateEntity, filters: ());
class DupListPage {}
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
  String filters = "(entry: '编号（entry）', name: '名称（name）')",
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
  '$_creature/view_model/creature_template_addon_linked_detail_view_model.dart':
      '''
@FoxyLinkedDetailViewModel()
class CreatureTemplateAddonLinkedDetailViewModel {}
''',
  '$_creature/view_model/npc_vendor_linked_list_view_model.dart': '''
@FoxyLinkedListViewModel()
class NpcVendorLinkedListViewModel {}
''',
  '$_creature/page/creature_template/creature_template_list_page.dart':
      '''
const _module = FoxyListModule(
  menu: RouterMenu.creatureTemplate,
  entity: CreatureTemplateEntity,
  filters: $filters,
);
class CreatureTemplateListPage {
  final other = GetIt.instance.get<NpcVendorLinkedListViewModel>();
  Widget build() => FoxyListPageLayout(filters: external.filters());
  void openOther() => router.navigateToDetail(
    route: UnrelatedDetailRoute(),
    parentMenu: RouterMenu.unrelated,
  );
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
  '$_gameData/quest/view_model/entity_quest_relation_view_model.dart': '''
class EntityQuestRelationViewModel {}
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
const _module = FoxyListModule(
  menu: RouterMenu.creatureLootTemplate,
  entity: CreatureLootTemplateEntity,
  filters: (entry: '掉落组编号（Entry）'),
);
class CreatureLootTemplateListPage extends StatefulWidget {}
''',
};
