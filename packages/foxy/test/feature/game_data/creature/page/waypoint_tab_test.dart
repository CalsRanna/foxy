import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_detail_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_detail_page.dart';
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_list_page.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_point_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  late _Addons addons;
  late _Points points;
  late RouterFacade router;

  setUp(() {
    addons = _Addons();
    points = _Points();
    router = RouterFacade();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(router)
      ..registerSingleton(FoxyStateViewModel())
      ..registerSingleton<CreatureRepository>(_Creatures())
      ..registerSingleton<CreatureAddonRepository>(addons)
      ..registerSingleton<CreatureTemplateRepository>(_Templates())
      ..registerSingleton<CreatureTemplateAddonRepository>(_TemplateAddons())
      ..registerSingleton<WaypointDataPointRepository>(points)
      ..registerFactory(CreatureDetailViewModel.new)
      ..registerFactory(CreatureAddonLinkedDetailViewModel.new)
      ..registerFactory(CreatureTemplateDetailViewModel.new)
      ..registerFactory(CreatureTemplateAddonLinkedDetailViewModel.new)
      ..registerFactory(WaypointDataPointListViewModel.new)
      ..registerFactory(WaypointDataPointDetailViewModel.new);
  });

  tearDown(() => GetIt.instance.reset());

  testWidgets('template opens its own path without visiting the addon first', (
    tester,
  ) async {
    await _pump(
      tester,
      const CreatureTemplateDetailPage(creatureTemplateKey: 42),
    );
    expect(points.paths, isEmpty);
    await _tap(tester, '路径点');
    expect(points.paths, [420]);
    expect(find.byType(FoxyIntFilterInput), findsNothing);
    expect(find.byType(FoxyTableSection), findsOneWidget);
    expect(find.text('点序号'), findsOneWidget);
    expect(find.text('路径 ID'), findsNothing);
  });

  testWidgets('a spawn without an addon does not inherit the template path', (
    tester,
  ) async {
    addons.row = null;
    await _pump(tester, const CreatureDetailPage(creatureKey: 80));
    expect(find.text('路径点'), findsOneWidget);
    expect(tester.widget<FoxyTab>(find.byType(FoxyTab)).disabledIndexes, {2});
    expect(points.paths, isEmpty);

    await _tap(tester, '附加属性');
    await tester.enterText(_pathInput, '801');
    expect(tester.widget<FoxyTab>(find.byType(FoxyTab)).disabledIndexes, {2});
    await _tap(tester, '保存');
    await _tap(tester, '路径点');
    expect(points.paths, [801]);

    await _tap(tester, '附加属性');
    await tester.enterText(_input('guid'), '81');
    await _tap(tester, '保存');
    expect(addons.row?.guid, 81);
    expect(tester.widget<FoxyTab>(find.byType(FoxyTab)).disabledIndexes, {2});
    expect(points.paths, [801]);
  });

  testWidgets('only saved path changes switch or disable the spawn tab', (
    tester,
  ) async {
    await _pump(tester, const CreatureDetailPage(creatureKey: 80));
    expect(points.paths, isEmpty);
    await _tap(tester, '路径点');
    expect(points.paths, [800]);
    await _tap(tester, '附加属性');
    await tester.enterText(_pathInput, '900');
    await _tap(tester, '路径点');
    expect(points.paths, [800]);
    await _tap(tester, '附加属性');
    await _tap(tester, '保存');
    await _tap(tester, '路径点');
    expect(points.paths, [800, 900]);
    expect(find.text('暂无数据'), findsOneWidget);
    await _tap(tester, '附加属性');
    await tester.enterText(_pathInput, '0');
    await _tap(tester, '保存');
    expect(tester.widget<FoxyTab>(find.byType(FoxyTab)).disabledIndexes, {2});
    expect(points.paths, [800, 900]);
  });

  testWidgets(
    'linked points open a prefilled editable dialog and stay on the parent',
    (tester) async {
      await _pump(tester, const CreatureDetailPage(creatureKey: 80));
      await _tap(tester, '路径点');
      await _tap(tester, '新增');
      expect(find.byType(FoxyFormDialog), findsOneWidget);
      expect(_value(tester, 'id'), 800);
      expect(_value(tester, 'point'), 8);
      await _tap(tester, '取消');
      expect(points.saved, isNull);
      await _tap(tester, '新增');
      await tester.enterText(_input('point'), '9');
      await _tap(tester, '保存');
      expect(points.saved?.id, 800);
      expect(points.saved?.point, 9);
      expect(points.paths, [800, 800]);
      await tester.tap(find.text('7'));
      await tester.pump(const Duration(milliseconds: 60));
      await _tap(tester, '7');
      expect(_value(tester, 'point'), 7);
      await tester.enterText(_input('id'), '901');
      await _tap(tester, '更新');
      expect(points.original, const WaypointDataPointKey(id: 800, point: 7));
      expect(points.saved?.id, 901);
      expect(points.paths, [800, 800, 800]);
      expect(find.byType(FoxyFormDialog), findsNothing);
    },
  );

  testWidgets('standalone waypoint list keeps filters and its detail route', (
    tester,
  ) async {
    await _pump(tester, const WaypointDataListPage());
    expect(points.paths, [0]);
    expect(find.byType(FoxyIntFilterInput), findsNWidgets(3));
    await _tap(tester, '新增');
    expect(router.path.value.last.route, isA<WaypointDataDetailRoute>());
    expect(find.byType(FoxyFormDialog), findsNothing);
  });
}

Finder get _pathInput => find.byWidgetPredicate(
  (w) => w is FoxyEntityPicker && w.placeholder == 'path_id',
);

Finder _input(String column) => find.byWidgetPredicate(
  (w) => w is FoxyNumberInput<int> && w.placeholder == column,
);

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1600, 960);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

int _value(WidgetTester tester, String column) =>
    tester.widget<FoxyNumberInput<int>>(_input(column)).controller.collect();

class _Addons extends CreatureAddonRepository {
  CreatureAddonEntity? row = const CreatureAddonEntity(guid: 80, pathId: 800);

  @override
  Future<CreatureAddonEntity?> getCreatureAddon(int key) async =>
      row?.guid == key ? row : null;

  @override
  Future<int> storeCreatureAddon(CreatureAddonEntity creatureAddon) async {
    row = creatureAddon;
    return creatureAddon.guid;
  }

  @override
  Future<void> updateCreatureAddon(
    int originalKey,
    CreatureAddonEntity creatureAddon,
  ) async {
    row = creatureAddon;
  }
}

class _Creatures extends CreatureRepository {
  @override
  Future<CreatureEntity?> getCreature(int key) async =>
      CreatureEntity(guid: key, id: 42);
}

class _Points extends WaypointDataPointRepository {
  final paths = <int>[];
  WaypointDataPointEntity? saved;
  WaypointDataPointKey? original;

  @override
  Future<int> countWaypointDataPoints({
    WaypointDataPointFilter? filter,
  }) async => filter?.id == 900 ? 0 : 1;

  @override
  Future<List<BriefWaypointDataPointEntity>> getBriefWaypointDataPoints({
    int page = 1,
    WaypointDataPointFilter? filter,
  }) async {
    final id = filter!.id;
    paths.add(id);
    return id == 900 ? [] : [BriefWaypointDataPointEntity(id: id, point: 7)];
  }

  @override
  Future<WaypointDataPointEntity?> getWaypointDataPoint(
    WaypointDataPointKey key,
  ) async => WaypointDataPointEntity(id: key.id, point: key.point);

  @override
  Future<int> nextMaxPlusOne(
    String table,
    String column, {
    Map<String, Object?> where = const {},
    int firstValue = 1,
  }) async {
    expect(table, 'waypoint_data');
    expect(column, 'point');
    expect(where, {'id': 800});
    return 8;
  }

  @override
  Future<void> storeWaypointDataPoint(
    WaypointDataPointEntity waypointDataPoint,
  ) async {
    saved = waypointDataPoint;
  }

  @override
  Future<void> updateWaypointDataPoint(
    WaypointDataPointKey originalKey,
    WaypointDataPointEntity waypointDataPoint,
  ) async {
    original = originalKey;
    saved = waypointDataPoint;
  }
}

class _TemplateAddons extends CreatureTemplateAddonRepository {
  @override
  Future<CreatureTemplateAddonEntity?> getCreatureTemplateAddon(
    int key,
  ) async => CreatureTemplateAddonEntity(entry: key, pathId: 420);
}

class _Templates extends CreatureTemplateRepository {
  @override
  Future<CreatureTemplateEntity?> getCreatureTemplate(int key) async =>
      CreatureTemplateEntity(entry: key);
}
