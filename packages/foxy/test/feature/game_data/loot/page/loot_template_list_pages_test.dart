import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/page/disenchant_loot_template/disenchant_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/page/fishing_loot_template/fishing_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/page/mail_loot_template/mail_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/page/reference_loot_template/reference_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/fishing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/mail_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/reference_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/disenchant_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/reference_loot_template_list_view_model.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  void setDesktopViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets(
    'Disenchant loot list renders reference label in muted color and keeps zero reference column blank',
    (tester) async {
      setDesktopViewport(tester);
      GetIt.instance.registerSingleton<DisenchantLootTemplateRepository>(
        _FakeDisenchantLootTemplateRepository(),
      );
      GetIt.instance.registerFactory(DisenchantLootTemplateListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: DisenchantLootTemplateListPage())),
      );
      await tester.pumpAndSettle();

      final refFinder = find.text('(R) 引用掉落模板 #90001');
      expect(refFinder, findsOneWidget);
      final context = tester.element(refFinder);
      final mutedColor = FoxyTheme.colorsOf(context).mutedForeground;
      final epicColor = FoxyTheme.itemQualityColorOf(context, 4);
      final legendaryColor = FoxyTheme.itemQualityColorOf(context, 5);
      final rareColor = FoxyTheme.itemQualityColorOf(context, 3);

      final refText = tester.widget<Text>(refFinder);
      expect(refText.style?.color, mutedColor);
      expect(refText.style?.color, isNot(epicColor));

      expect(find.text('90001'), findsOneWidget);
      expect(find.text('0'), findsNothing);
      expect(find.text('-'), findsNothing);

      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.name, '雷霆之怒');
      expect(iconText.nameColor, legendaryColor);

      final unnamedItemText = tester.widget<Text>(find.text('501'));
      expect(unnamedItemText.style?.color, rareColor);
    },
  );

  testWidgets(
    'Fishing loot list renders reference label in muted color and keeps real item quality',
    (tester) async {
      setDesktopViewport(tester);
      GetIt.instance.registerSingleton<FishingLootTemplateRepository>(
        _FakeFishingLootTemplateRepository(),
      );
      GetIt.instance.registerFactory(FishingLootTemplateListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: FishingLootTemplateListPage())),
      );
      await tester.pumpAndSettle();

      final refFinder = find.text('(R) 引用掉落模板 #90002');
      expect(refFinder, findsOneWidget);
      final context = tester.element(refFinder);
      final mutedColor = FoxyTheme.colorsOf(context).mutedForeground;
      final epicColor = FoxyTheme.itemQualityColorOf(context, 4);

      final refText = tester.widget<Text>(refFinder);
      expect(refText.style?.color, mutedColor);
      expect(refText.style?.color, isNot(epicColor));

      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.name, '海龟坐骑');
      expect(iconText.nameColor, FoxyTheme.itemQualityColorOf(context, 3));
    },
  );

  testWidgets(
    'Mail loot list renders reference label in muted color and keeps zero reference column blank',
    (tester) async {
      setDesktopViewport(tester);
      GetIt.instance.registerSingleton<MailLootTemplateRepository>(
        _FakeMailLootTemplateRepository(),
      );
      GetIt.instance.registerFactory(MailLootTemplateListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: MailLootTemplateListPage())),
      );
      await tester.pumpAndSettle();

      final refFinder = find.text('(R) 引用掉落模板 #90003');
      expect(refFinder, findsOneWidget);
      final context = tester.element(refFinder);
      final mutedColor = FoxyTheme.colorsOf(context).mutedForeground;
      final epicColor = FoxyTheme.itemQualityColorOf(context, 4);

      final refText = tester.widget<Text>(refFinder);
      expect(refText.style?.color, mutedColor);
      expect(refText.style?.color, isNot(epicColor));

      expect(find.text('90003'), findsOneWidget);
      expect(find.text('0'), findsNothing);
      expect(find.text('-'), findsNothing);

      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.name, '节日礼盒');
      expect(iconText.nameColor, FoxyTheme.itemQualityColorOf(context, 2));
    },
  );

  testWidgets(
    'Reference loot list renders nested reference label in muted color and keeps real item quality',
    (tester) async {
      setDesktopViewport(tester);
      GetIt.instance.registerSingleton<ReferenceLootTemplateRepository>(
        _FakeReferenceLootTemplateRepository(),
      );
      GetIt.instance.registerFactory(ReferenceLootTemplateListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: ReferenceLootTemplateListPage())),
      );
      await tester.pumpAndSettle();

      final refFinder = find.text('(R) 引用掉落模板 #90004');
      expect(refFinder, findsOneWidget);
      final context = tester.element(refFinder);
      final mutedColor = FoxyTheme.colorsOf(context).mutedForeground;
      final epicColor = FoxyTheme.itemQualityColorOf(context, 4);

      final refText = tester.widget<Text>(refFinder);
      expect(refText.style?.color, mutedColor);
      expect(refText.style?.color, isNot(epicColor));

      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.name, '泰坦精钢锭');
      expect(iconText.nameColor, FoxyTheme.itemQualityColorOf(context, 4));
    },
  );
}

class _FakeDisenchantLootTemplateRepository
    extends DisenchantLootTemplateRepository {
  @override
  Future<int> countDisenchantLootTemplates({
    DisenchantLootTemplateFilter? filter,
  }) async => 3;

  @override
  Future<List<BriefDisenchantLootTemplateEntity>>
  getBriefDisenchantLootTemplates({
    int page = 1,
    DisenchantLootTemplateFilter? filter,
  }) async => const [
    BriefDisenchantLootTemplateEntity(
      entry: 10,
      item: 90001,
      reference: 90001,
      itemQuality: 4,
      chance: 100,
    ),
    BriefDisenchantLootTemplateEntity(
      entry: 10,
      item: 500,
      reference: 0,
      itemName: 'Thunderfury',
      itemLocaleName: '雷霆之怒',
      itemQuality: 5,
      itemIcon: 'Interface\\Icons\\INV_Sword_39',
      chance: 25,
    ),
    BriefDisenchantLootTemplateEntity(
      entry: 10,
      item: 501,
      reference: 0,
      itemQuality: 3,
      chance: 50,
    ),
  ];
}

class _FakeFishingLootTemplateRepository extends FishingLootTemplateRepository {
  @override
  Future<int> countFishingLootTemplates({
    FishingLootTemplateFilter? filter,
  }) async => 2;

  @override
  Future<List<BriefFishingLootTemplateEntity>> getBriefFishingLootTemplates({
    int page = 1,
    FishingLootTemplateFilter? filter,
  }) async => const [
    BriefFishingLootTemplateEntity(
      entry: 12,
      areaName: '艾尔文森林',
      item: 90002,
      reference: 90002,
      itemQuality: 4,
      chance: 100,
    ),
    BriefFishingLootTemplateEntity(
      entry: 12,
      areaName: '艾尔文森林',
      item: 46109,
      reference: 0,
      itemName: 'Sea Turtle',
      itemLocaleName: '海龟坐骑',
      itemQuality: 3,
      itemIcon: 'Interface\\Icons\\Ability_Hunter_Pet_Turtle',
      chance: 1,
    ),
  ];
}

class _FakeMailLootTemplateRepository extends MailLootTemplateRepository {
  @override
  Future<int> countMailLootTemplates({MailLootTemplateFilter? filter}) async =>
      2;

  @override
  Future<List<BriefMailLootTemplateEntity>> getBriefMailLootTemplates({
    int page = 1,
    MailLootTemplateFilter? filter,
  }) async => const [
    BriefMailLootTemplateEntity(
      entry: 20,
      subject: '测试邮件',
      item: 90003,
      reference: 90003,
      itemQuality: 4,
      chance: 100,
    ),
    BriefMailLootTemplateEntity(
      entry: 20,
      subject: '测试邮件',
      item: 600,
      reference: 0,
      itemName: 'Holiday Gift',
      itemLocaleName: '节日礼盒',
      itemQuality: 2,
      itemIcon: 'Interface\\Icons\\INV_Misc_Gift_01',
      chance: 100,
    ),
  ];
}

class _FakeReferenceLootTemplateRepository
    extends ReferenceLootTemplateRepository {
  @override
  Future<int> countReferenceLootTemplates({
    ReferenceLootTemplateFilter? filter,
  }) async => 2;

  @override
  Future<List<BriefReferenceLootTemplateEntity>>
  getBriefReferenceLootTemplates({
    int page = 1,
    ReferenceLootTemplateFilter? filter,
  }) async => const [
    BriefReferenceLootTemplateEntity(
      entry: 30,
      item: 90004,
      reference: 90004,
      itemQuality: 4,
      chance: 50,
    ),
    BriefReferenceLootTemplateEntity(
      entry: 30,
      item: 37663,
      reference: 0,
      itemName: 'Titansteel Bar',
      itemLocaleName: '泰坦精钢锭',
      itemQuality: 4,
      itemIcon: 'Interface\\Icons\\INV_Ingot_Titansteel_blue',
      chance: 50,
    ),
  ];
}
