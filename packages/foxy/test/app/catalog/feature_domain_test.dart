import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_domain.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_detail_page.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/world/page/area_table/area_table_detail_page.dart';
import 'package:foxy/feature/game_data/world/page/dbc_faction/dbc_faction_detail_page.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy_widget/foxy_widget.dart';

void main() {
  final timestamp = DateTime(2026);

  test(
    'FeatureDomain maps every non-shell RouterMenu to a business domain',
    () {
      const shellMenus = {
        RouterMenu.dashboard,
        RouterMenu.agent,
        RouterMenu.more,
        RouterMenu.setting,
      };
      for (final menu in RouterMenu.values) {
        if (shellMenus.contains(menu)) {
          expect(FeatureDomain.ofMenu(menu), isNull);
        } else {
          expect(
            FeatureDomain.ofMenu(menu),
            isNotNull,
            reason: '${menu.name} must belong to a FeatureDomain',
          );
        }
      }
    },
  );

  test(
    'MoreReadViewModel filters by category and FeatureDomain groups modules',
    () async {
      final viewModel = MoreReadViewModel();
      addTearDown(viewModel.dispose);
      viewModel.setFeatures([
        FeatureEntity(
          id: 1,
          name: '生物',
          description: '生物模板',
          icon: 'pawPrint',
          routerMenu: 'creatureTemplate',
          category: 'database',
          createdAt: timestamp,
          updatedAt: timestamp,
        ),
        FeatureEntity(
          id: 2,
          name: 'NPC 商人',
          description: '售卖列表',
          icon: 'store',
          routerMenu: 'npcVendor',
          category: 'database',
          createdAt: timestamp,
          updatedAt: timestamp,
        ),
        FeatureEntity(
          id: 3,
          name: '法术',
          description: 'DBC 法术',
          icon: 'shell',
          routerMenu: 'spell',
          category: 'dbc',
          createdAt: timestamp,
          updatedAt: timestamp,
        ),
      ]);
      await viewModel.initSignals();

      final initialGroups = FeatureDomain.groupFeatures(
        viewModel.filteredModules.value,
      );
      expect(initialGroups.map((g) => g.domain), [
        FeatureDomain.creature,
        FeatureDomain.spell,
      ]);
      expect(initialGroups.first.features, hasLength(2));

      viewModel.setCategory('dbc');
      await viewModel.refresh();
      expect(
        FeatureDomain.groupFeatures(viewModel.filteredModules.value)
            .map((g) => g.domain),
        [FeatureDomain.spell],
      );

      viewModel.reset();
      await viewModel.refresh();
      expect(viewModel.selectedCategory.value, isNull);
      expect(viewModel.filteredModules.value, hasLength(3));
    },
  );

  test(
    'FoxySharedWarningBanner.isSharedBitmask detects zero and multi-bit masks',
    () {
      expect(FoxySharedWarningBanner.isSharedBitmask(0), isTrue);
      expect(FoxySharedWarningBanner.isSharedBitmask(1), isFalse);
      expect(FoxySharedWarningBanner.isSharedBitmask(2), isFalse);
      expect(FoxySharedWarningBanner.isSharedBitmask(16), isFalse);
      expect(FoxySharedWarningBanner.isSharedBitmask(3), isTrue);
      expect(FoxySharedWarningBanner.isSharedBitmask(1791), isTrue);
    },
  );

  test(
    'Merged detail pages disable secondary tabs until record is persisted',
    () {
      expect(EmoteTextDetailPage.disabledTabIndexes(null, 2), {1});
      expect(EmoteTextDetailPage.disabledTabIndexes(10, 2), isEmpty);
      expect(AreaTableDetailPage.disabledTabIndexes(null, 2), {1});
      expect(AreaTableDetailPage.disabledTabIndexes(12, 2), isEmpty);
      expect(DbcFactionDetailPage.disabledTabIndexes(null, 2), {1});
      expect(DbcFactionDetailPage.disabledTabIndexes(72, 2), isEmpty);
    },
  );

  test('EntityQuestRelation formats starter, ender, and combined roles', () {
    expect(
      const EntityQuestRelation(
        questId: 1,
        questTitle: 'A',
        isStarter: true,
        isEnder: false,
      ).roleLabel,
      '接取任务',
    );
    expect(
      const EntityQuestRelation(
        questId: 2,
        questTitle: 'B',
        isStarter: false,
        isEnder: true,
      ).roleLabel,
      '交付任务',
    );
    expect(
      const EntityQuestRelation(
        questId: 3,
        questTitle: 'C',
        isStarter: true,
        isEnder: true,
      ).roleLabel,
      '接取与交付',
    );
  });

  test('Every standalone list route has a matching detail route', () {
    final scaffoldRoute = FoxyRouter.router.routes.last;
    final routeNames = scaffoldRoute.children!
        .map((route) => route.page.name)
        .toSet();
    final listRoutes = routeNames
        .where((name) => name.endsWith('ListRoute'))
        .toList();

    expect(listRoutes, isNotEmpty);
    for (final listRoute in listRoutes) {
      final expectedDetail = listRoute.replaceFirst('ListRoute', 'DetailRoute');
      expect(
        routeNames,
        contains(expectedDetail),
        reason: '$listRoute must register matching $expectedDetail',
      );
    }
  });
}
