import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('both builders resolve the same entities but classify tabs independently', () async {
    const catalog = 'foxy|lib/app/catalog/foxy_feature_catalog.dart';
    const creature = 'foxy|lib/feature/game_data/creature';
    const pages = '$creature/page/creature_template';
    final assets = {
      ..._assets(),
      catalog: "part 'foxy_feature_catalog.g.dart';",
      '$creature/view_model/search_view_model.dart': '''
@FoxyListViewModel(entity: CreatureTemplateEntity)
class SearchViewModel {}
''',
      '$pages/creature_template_list_page.dart': '''
const _module = FoxyListModule(
  menu: RouterMenu.creatureTemplate,
  entity: CreatureTemplateEntity,
  filters: (),
);
class SearchListPage {
  final other = GetIt.instance.get<CreatureTemplateAddonLinkedDetailViewModel>();
  void openOther() => router.navigateToDetail(
    route: UnrelatedDetailRoute(),
    parentMenu: RouterMenu.unrelated,
  );
}
''',
      '$pages/search_detail_page.dart': '''
class SearchDetailPage {
  final int? id;
  const SearchDetailPage({this.id});
  Widget build() => FoxyTab(
    tabs: [Text('基本信息'), Text('模板补充')],
    contents: [CreatureTemplateView(), CreatureTemplateAddonView()],
  );
}
''',
      '$pages/creature_template_addon_view.dart': '''
class CreatureTemplateAddonView extends StatefulWidget {
  final SearchViewModel parent;
}
class _AddonState extends State<CreatureTemplateAddonView> {
  final model = GetIt.instance.get<CreatureTemplateAddonLinkedDetailViewModel>();
}
''',
    };

    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      assets,
      isInput: (id) => id == catalog,
      outputs: {
        'foxy|lib/app/catalog/foxy_feature_catalog.foxy_feature_catalog.g.part':
            decodedMatches(
              allOf(
                contains("primaryTable: 'creature_template'"),
                contains("table: 'creature_template_addon'"),
                contains('kind: FoxyFeatureTabKind.form'),
              ),
            ),
      },
    );
    await testBuilder(
      foxyRoutesBuilder(BuilderOptions.empty),
      assets,
      isInput: (id) => id == _resolverInputAssetId,
      outputs: {
        'foxy|lib/app/router/route_resolver.routes.g.dart': decodedMatches(
          allOf(
            contains("'creature_template': GeneratedSingleKeyRouteSpec("),
            contains('SearchDetailRoute(id: id)'),
            contains("'creature_template_addon': RouterMenu.creatureTemplate,"),
          ),
        ),
      },
    );
  });

  test('fails instead of silently dropping a parent fallback', () async {
    const page =
        'foxy|lib/feature/game_data/creature/page/creature_template/'
        'creature_template_detail_page.dart';
    final assets = _assets();
    final source = assets[page]! as String;
    assets[page] =
        "const spellLabel = '技能';\n"
        "${source.replaceFirst("Text('技能')", 'Text(spellLabel)')}";
    final logs = <String>[];
    await testBuilder(
      foxyRoutesBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _resolverInputAssetId,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(logContains(logs, 'tabs[2]'), isTrue);
    expect(logContains(logs, 'creature_template_detail_page.dart'), isTrue);
  });

  test(
    'a wrapper cannot silently hide the spell tab parent fallback',
    () async {
      const page =
          'foxy|lib/feature/game_data/creature/page/creature_template/'
          'creature_template_detail_page.dart';
      final assets = _assets();
      final source = assets[page]! as String;
      assets[page] =
          '''
${source.replaceFirst('CreatureTemplateSpellView(),', 'SpellSection(),')}
class SpellSection extends StatelessWidget {
  Widget build(BuildContext context) => CreatureTemplateSpellView();
}
''';
      final logs = <String>[];
      await testBuilder(
        foxyRoutesBuilder(BuilderOptions.empty),
        assets,
        isInput: (assetId) => assetId == _resolverInputAssetId,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(logContains(logs, 'contents[2]'), isTrue);
      expect(logContains(logs, 'SpellSection'), isTrue);
      expect(logContains(logs, 'creature_template_detail_page.dart'), isTrue);
    },
  );

  test('generates single-key, composite-key, and sub-table route registrations', () async {
    await testBuilder(
      foxyRoutesBuilder(BuilderOptions.empty),
      _assets(),
      isInput: (assetId) => assetId == _resolverInputAssetId,
      outputs: {
        'foxy|lib/app/router/route_resolver.routes.g.dart': decodedMatches(
          allOf(<Matcher>[
            contains('abstract final class RouteRegistry'),
            contains(
              "import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';",
            ),
            contains(
              "import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart';",
            ),
            contains("'creature_template': GeneratedSingleKeyRouteSpec("),
            contains('menu: RouterMenu.creatureTemplate,'),
            contains("keyColumn: 'entry',"),
            contains('CreatureTemplateDetailRoute(creatureTemplateKey: id)'),
            contains("'disables': GeneratedCompositeKeyRouteSpec("),
            contains('menu: RouterMenu.disable,'),
            contains("keyColumns: const ['sourceType', 'entry'],"),
            contains('DisableKey(sourceType: sourceType, entry: entry)'),
            contains(
              "'creature_template_addon': GeneratedSingleParentFallbackSpec(",
            ),
            contains("parentTable: 'creature_template',"),
            contains("parentColumn: 'entry',"),
            contains(
              "'creature_template_spell': GeneratedSingleParentFallbackSpec(",
            ),
            contains("parentColumn: 'CreatureID',"),
            contains('signedParent: true,'),
            contains(
              "'playercreateinfo_item': GeneratedCompositeParentFallbackSpec(",
            ),
            contains("parentTable: 'playercreateinfo',"),
            contains("keyColumns: ['race', 'class'],"),
            contains("'playercreateinfo_skills': RouterMenu.playerCreateInfo,"),
            contains('static const routeTargetsByRouteName'),
            contains("'CreatureTemplateDetailRoute': GeneratedRouteTarget("),
            contains("'DisableDetailRoute': GeneratedRouteTarget("),
            contains("('playercreateinfo', PlayerCreateInfoKey key)"),
            contains("'class': key.class_"),
          ]),
        ),
      },
    );
  });
}

const _resolverInputAssetId = 'foxy|lib/app/router/route_resolver.dart';

Map<String, Object> _assets() => {
  'foxy|lib/app/router/route_resolver.dart': '''
final class RouteResolver {}
''',
  'foxy|lib/feature/game_data/creature/entity/creature_template_entity.dart':
      '''
@FoxyFullEntity()
class CreatureTemplateEntity {
  @FoxyFullField('entry', key: true)
  final int entry;
}
''',
  'foxy|lib/feature/game_data/creature/entity/creature_template_addon_entity.dart':
      '''
@FoxyFullEntity()
class CreatureTemplateAddonEntity {
  @FoxyFullField('entry', key: true)
  final int entry;
}
''',
  'foxy|lib/feature/game_data/creature/entity/creature_template_spell_entity.dart':
      '''
@FoxyFullEntity()
class CreatureTemplateSpellEntity {
  @FoxyFieldMeaning.reference('Owner', table: 'creature_template', column: 'entry', negativeMeaning: 'Negative owner ID')
  @FoxyFullField('CreatureID', key: true)
  final int creatureID;

  @FoxyFullField('Index', key: true)
  final int index;
}
''',
  'foxy|lib/feature/game_data/creature/repository/creature_template_spell_repository.dart':
      '''
@FoxyRepository(linkKey: ['creatureID'])
class CreatureTemplateSpellRepository {}
''',
  'foxy|lib/feature/game_data/creature/view_model/creature_template_addon_linked_detail_view_model.dart':
      '''
@FoxyLinkedDetailViewModel()
class CreatureTemplateAddonLinkedDetailViewModel {}
''',
  'foxy|lib/feature/game_data/creature/view_model/creature_template_spell_linked_list_view_model.dart':
      '''
@FoxyLinkedListViewModel()
class CreatureTemplateSpellLinkedListViewModel {}
''',
  'foxy|lib/feature/game_data/creature/page/creature_template/creature_template_list_page.dart':
      '''
const _module = FoxyListModule(
  menu: RouterMenu.creatureTemplate,
  entity: CreatureTemplateEntity,
  filters: dynamicFilters,
);
class CreatureTemplateListPage extends StatefulWidget {}
''',
  'foxy|lib/feature/game_data/creature/page/creature_template/creature_template_detail_page.dart':
      '''
class CreatureTemplateDetailPage extends StatefulWidget {
  final int? creatureTemplateKey;
  const CreatureTemplateDetailPage({super.key, this.creatureTemplateKey});
  Widget build() => FoxyTab(
    tabs: [Text('基本信息'), Text('模板补充'), Text('技能')],
    contents: [
      CreatureTemplateView(),
      CreatureTemplateAddonView(),
      CreatureTemplateSpellView(),
    ],
  );
}
''',
  'foxy|lib/feature/game_data/creature/page/creature_template/creature_template_addon_view.dart':
      '''
class CreatureTemplateAddonView extends StatefulWidget {
  void init() {
    GetIt.instance.get<CreatureTemplateAddonLinkedDetailViewModel>();
  }
}
''',
  'foxy|lib/feature/game_data/creature/page/creature_template/creature_template_spell_view.dart':
      '''
class CreatureTemplateSpellView extends StatefulWidget {
  void init() {
    GetIt.instance.get<CreatureTemplateSpellLinkedListViewModel>();
  }
}
''',
  'foxy|lib/feature/game_data/rule/entity/disable_entity.dart': '''
@FoxyFullEntity(table: 'disables')
class DisableEntity {
  @FoxyFullField('sourceType', key: true)
  final int sourceType;

  @FoxyFullField('entry', key: true)
  final int entry;
}
''',
  'foxy|lib/feature/game_data/rule/page/disable/disable_list_page.dart': '''
const _module = FoxyListModule(
  menu: RouterMenu.disable,
  entity: DisableEntity,
  filters: (),
);
class DisableListPage extends StatefulWidget {}
''',
  'foxy|lib/feature/game_data/rule/page/disable/disable_detail_page.dart': '''
class DisableDetailPage extends StatefulWidget {
  final DisableKey? disableKey;
  const DisableDetailPage({super.key, this.disableKey});
}
''',
  'foxy|lib/feature/game_data/world/entity/player_create_info_entity.dart': '''
@FoxyFullEntity(table: 'playercreateinfo')
class PlayerCreateInfoEntity {
  @FoxyFullField('race', key: true)
  final int race;

  @FoxyFullField('class', key: true)
  final int class_;
}
''',
  'foxy|lib/feature/game_data/world/entity/player_create_info_item_entity.dart':
      '''
@FoxyFullEntity(table: 'playercreateinfo_item')
class PlayerCreateInfoItemEntity {
  @FoxyFullField('race', key: true)
  final int race;

  @FoxyFullField('class', key: true)
  final int class_;
}
''',
  'foxy|lib/feature/game_data/world/entity/player_create_info_skill_entity.dart':
      '''
@FoxyFullEntity(table: 'playercreateinfo_skills')
class PlayerCreateInfoSkillEntity {
  @FoxyFullField('raceMask', key: true)
  final int raceMask;

  @FoxyFullField('classMask', key: true)
  final int classMask;
}
''',
  'foxy|lib/feature/game_data/world/repository/player_create_info_item_repository.dart':
      '''
@FoxyRepository(linkKey: ['race', 'class_'])
class PlayerCreateInfoItemRepository {}
''',
  'foxy|lib/feature/game_data/world/repository/player_create_info_skill_repository.dart':
      '''
@FoxyRepository(linkKey: ['raceMask', 'classMask'])
class PlayerCreateInfoSkillRepository {}
''',
  'foxy|lib/feature/game_data/world/view_model/player_create_info_item_linked_list_view_model.dart':
      '''
@FoxyLinkedListViewModel()
class PlayerCreateInfoItemLinkedListViewModel {}
''',
  'foxy|lib/feature/game_data/world/view_model/player_create_info_skill_linked_list_view_model.dart':
      '''
@FoxyLinkedListViewModel()
class PlayerCreateInfoSkillLinkedListViewModel {}
''',
  'foxy|lib/feature/game_data/world/page/player_create_info/player_create_info_list_page.dart':
      '''
const _module = FoxyListModule(
  menu: RouterMenu.playerCreateInfo,
  entity: PlayerCreateInfoEntity,
  filters: (),
);
class PlayerCreateInfoListPage extends StatefulWidget {}
''',
  'foxy|lib/feature/game_data/world/page/player_create_info/player_create_info_detail_page.dart':
      '''
class PlayerCreateInfoDetailPage extends StatefulWidget {
  final PlayerCreateInfoKey? playerCreateInfoKey;
  const PlayerCreateInfoDetailPage({super.key, this.playerCreateInfoKey});
  Widget build() => FoxyTab(
    tabs: [Text('基本信息'), Text('起始物品'), Text('初始技能')],
    contents: [
      PlayerCreateInfoView(),
      PlayerCreateInfoItemView(),
      PlayerCreateInfoSkillView(),
    ],
  );
}
''',
  'foxy|lib/feature/game_data/world/page/player_create_info/player_create_info_item_view.dart':
      '''
class PlayerCreateInfoItemView extends StatefulWidget {
  void init() {
    GetIt.instance.get<PlayerCreateInfoItemLinkedListViewModel>();
  }
}
''',
  'foxy|lib/feature/game_data/world/page/player_create_info/player_create_info_skill_view.dart':
      '''
class PlayerCreateInfoSkillView extends StatefulWidget {
  void init() {
    GetIt.instance.get<PlayerCreateInfoSkillLinkedListViewModel>();
  }
}
''',
};
