import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/fishing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/area_table/area_table_fishing_loot_view.dart';
import 'package:foxy/feature/game_data/world/page/dbc_faction/dbc_faction_template_sub_view.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_template_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_template_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _CapturingRouterFacade router;
  late _FakeFishingLootTemplateRepository fishingRepo;
  late _FakeDbcFactionTemplateRepository factionTemplateRepo;

  setUp(() {
    router = _CapturingRouterFacade();
    fishingRepo = _FakeFishingLootTemplateRepository();
    factionTemplateRepo = _FakeDbcFactionTemplateRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton<RouterFacade>(router)
      ..registerSingleton<FishingLootTemplateRepository>(fishingRepo)
      ..registerSingleton<DbcFactionTemplateRepository>(factionTemplateRepo)
      ..registerFactory(FishingLootTemplateListViewModel.new)
      ..registerFactory(DbcFactionTemplateListViewModel.new);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'AreaTableFishingLootView preserves current page when returning from detail',
    (tester) async {
      await _pump(tester, const AreaTableFishingLootView(areaId: 12));
      expect(fishingRepo.requestedPages, [1]);

      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();
      expect(fishingRepo.requestedPages, [1, 2]);
      expect(find.text('海龟坐骑'), findsOneWidget);

      await tester.tap(find.text('海龟坐骑'));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tap(find.text('海龟坐骑'));
      await tester.pumpAndSettle();

      router.triggerPop();
      await tester.pumpAndSettle();

      expect(fishingRepo.requestedPages, [1, 2, 2]);
    },
  );

  testWidgets(
    'DbcFactionTemplateSubView preserves current page when returning from detail',
    (tester) async {
      await _pump(tester, const DbcFactionTemplateSubView(factionId: 72));
      expect(factionTemplateRepo.requestedPages, [1]);

      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();
      expect(factionTemplateRepo.requestedPages, [1, 2]);
      expect(find.text('2002'), findsOneWidget);

      await tester.tap(find.text('2002'));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tap(find.text('2002'));
      await tester.pumpAndSettle();

      router.triggerPop();
      await tester.pumpAndSettle();

      expect(factionTemplateRepo.requestedPages, [1, 2, 2]);
    },
  );
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

class _CapturingRouterFacade extends RouterFacade {
  VoidCallback? _lastOnPopped;

  @override
  void pushDetail({
    required PageRouteInfo route,
    required RouterMenu menu,
    VoidCallback? onPopped,
  }) {
    _lastOnPopped = onPopped;
    super.pushDetail(route: route, menu: menu, onPopped: onPopped);
  }

  void triggerPop() {
    _lastOnPopped?.call();
  }
}

class _FakeDbcFactionTemplateRepository extends DbcFactionTemplateRepository {
  final requestedPages = <int>[];

  @override
  Future<int> countDbcFactionTemplates({
    DbcFactionTemplateFilter? filter,
  }) async => 100;

  @override
  Future<List<BriefDbcFactionTemplateEntity>> getBriefDbcFactionTemplates({
    int page = 1,
    DbcFactionTemplateFilter? filter,
  }) async {
    requestedPages.add(page);
    return page == 2
        ? const [BriefDbcFactionTemplateEntity(id: 2002, faction: 72)]
        : const [BriefDbcFactionTemplateEntity(id: 1001, faction: 72)];
  }
}

class _FakeFishingLootTemplateRepository extends FishingLootTemplateRepository {
  final requestedPages = <int>[];

  @override
  Future<int> countFishingLootTemplates({
    FishingLootTemplateFilter? filter,
  }) async => 100;

  @override
  Future<List<BriefFishingLootTemplateEntity>> getBriefFishingLootTemplates({
    int page = 1,
    FishingLootTemplateFilter? filter,
  }) async {
    requestedPages.add(page);
    return page == 2
        ? const [
            BriefFishingLootTemplateEntity(
              entry: 12,
              item: 46109,
              itemName: 'Sea Turtle',
              itemLocaleName: '海龟坐骑',
              chance: 1,
            ),
          ]
        : const [
            BriefFishingLootTemplateEntity(
              entry: 12,
              item: 6291,
              itemName: 'Raw Brilliant Smallfish',
              itemLocaleName: '美味小鱼',
              chance: 50,
            ),
          ];
  }
}
