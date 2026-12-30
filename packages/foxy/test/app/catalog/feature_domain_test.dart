import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_domain.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_detail_page.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/world/page/area_table/area_table_detail_page.dart';
import 'package:foxy/feature/game_data/world/page/dbc_faction/dbc_faction_detail_page.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:signals/signals.dart';

void main() {
  test('Sidebar menus use distinct HugeIcons glyphs even across aliases', () {
    final glyphs = <int>{};
    for (final menu in RouterMenu.values) {
      final icon = menu.icon;
      expect(icon.fontPackage, HugeIcons.fontPackage, reason: menu.name);
      expect(icon.fontFamily, HugeIcons.fontFamily, reason: menu.name);
      expect(glyphs.add(icon.codePoint), isTrue, reason: menu.name);
    }
  });

  test('Module menus, primary tables and page titles share a single name', () {
    expect(
      RouterMenu.modules.map((menu) => menu.name),
      unorderedEquals(FoxyFeatureCatalog.modules.keys),
    );
    for (final menu in RouterMenu.modules) {
      expect(menu.domain, isNotNull, reason: menu.name);
      final title = FoxyTexts.chinese.resolve(menu.title);
      expect(
        FoxyTexts.chinese.resolve(menu.description).trim(),
        isNotEmpty,
        reason: menu.name,
      );
      expect(
        TableDisplayNames.of(menu.primaryTable, texts: FoxyTexts.chinese),
        title,
        reason: menu.name,
      );
      expect(menu.listTitle(FoxyTexts.chinese), '$title列表');
      expect(menu.detailTitle(FoxyTexts.chinese), '$title详情');
    }
  });

  test('Original seed names follow the physical table display names', () {
    for (final (menu, oldName, title) in const [
      (RouterMenu.creatureLootTemplate, '击杀掉落', '生物击杀掉落'),
      (RouterMenu.gameObjectLootTemplate, '物体掉落', '游戏对象掉落'),
      (RouterMenu.itemEnchantmentTemplate, '随机附魔', '物品随机附魔'),
      (RouterMenu.itemTemplate, '物品', '物品模板'),
      (RouterMenu.questTemplate, '任务', '任务模板'),
      (RouterMenu.spellGroup, '法术组', '法术组叠加规则'),
    ]) {
      final feature = FeatureEntity.fromPreferences(menu, {
        'name': oldName,
        'description': '自定义说明',
        'is_pinned': 1,
      });
      expect(feature.displayName(FoxyTexts.chinese), title);
      expect(feature.displayDescription(FoxyTexts.chinese), '自定义说明');
      expect(feature.isPinned, isTrue);
      expect(
        TableDisplayNames.of(menu.primaryTable, texts: FoxyTexts.chinese),
        title,
      );
    }
    expect(
      TableDisplayNames.of('spell_group', texts: FoxyTexts.chinese),
      '法术分组',
    );
    expect(
      TableDisplayNames.of(
        'world.quest_template_locale',
        texts: FoxyTexts.chinese,
      ),
      '任务模板本地化',
    );
  });

  test(
    'MoreReadViewModel filters by category and FeatureDomain groups modules',
    () {
      final features = signal([
        FeatureEntity(menu: RouterMenu.creatureTemplate),
        FeatureEntity(menu: RouterMenu.npcVendor),
        FeatureEntity(menu: RouterMenu.spell),
      ]);
      final viewModel = MoreReadViewModel(features);
      addTearDown(viewModel.dispose);

      final initialGroups = FeatureDomain.groupFeatures(
        viewModel.filtered(FoxyTexts.chinese),
      );
      expect(initialGroups.map((g) => g.domain), [
        FeatureDomain.creature,
        FeatureDomain.spell,
      ]);
      expect(initialGroups.first.features, hasLength(2));

      viewModel.setCategory('dbc');
      expect(
        FeatureDomain.groupFeatures(viewModel.filtered(FoxyTexts.chinese))
            .map((g) => g.domain),
        [FeatureDomain.spell],
      );

      viewModel.reset();
      expect(viewModel.selectedCategory.value, isNull);
      expect(viewModel.filtered(FoxyTexts.chinese), hasLength(3));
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
    String label({required bool starter, required bool ender}) =>
        FoxyTexts.chinese.resolve(
          EntityQuestRelation(
            questId: 1,
            questTitle: 'A',
            isStarter: starter,
            isEnder: ender,
          ).roleLabel,
        );
    expect(label(starter: true, ender: false), '接取任务');
    expect(label(starter: false, ender: true), '交付任务');
    expect(label(starter: true, ender: true), '接取与交付');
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
