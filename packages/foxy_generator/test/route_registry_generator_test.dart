import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

void main() {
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
            contains(
              "'playercreateinfo_item': GeneratedCompositeParentFallbackSpec(",
            ),
            contains("parentTable: 'playercreateinfo',"),
            contains("keyColumns: ['race', 'class'],"),
            contains("'playercreateinfo_skills': RouterMenu.playerCreateInfo,"),
            contains('static const routeTargetsByRouteName'),
            contains("'CreatureTemplateDetailRoute': GeneratedRouteTarget("),
            contains("'DisableDetailRoute': GeneratedRouteTarget("),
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
  'foxy|lib/feature/game_data/creature/view_model/creature_template_list_view_model.dart':
      '''
@FoxyListViewModel()
class CreatureTemplateListViewModel {}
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
class CreatureTemplateListPage extends StatefulWidget {
  void open() {
    GetIt.instance.get<CreatureTemplateListViewModel>();
    router.navigateToDetail(
      route: CreatureTemplateDetailRoute(creatureTemplateKey: 1),
      parentMenu: RouterMenu.creatureTemplate,
    );
  }
}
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
  'foxy|lib/feature/game_data/rule/view_model/disable_list_view_model.dart': '''
@FoxyListViewModel()
class DisableListViewModel {}
''',
  'foxy|lib/feature/game_data/rule/page/disable/disable_list_page.dart': '''
class DisableListPage extends StatefulWidget {
  void open() {
    GetIt.instance.get<DisableListViewModel>();
    router.navigateToDetail(
      route: DisableDetailRoute(),
      parentMenu: RouterMenu.disable,
    );
  }
}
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
  'foxy|lib/feature/game_data/world/view_model/player_create_info_list_view_model.dart':
      '''
@FoxyListViewModel()
class PlayerCreateInfoListViewModel {}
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
class PlayerCreateInfoListPage extends StatefulWidget {
  void open() {
    GetIt.instance.get<PlayerCreateInfoListViewModel>();
    router.navigateToDetail(
      route: PlayerCreateInfoDetailRoute(),
      parentMenu: RouterMenu.playerCreateInfo,
    );
  }
}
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
