import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_addon_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_object/game_object_detail_page.dart';
import 'package:foxy/feature/game_data/world/page/game_object/game_object_list_page.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_detail_page.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_addon_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  late _GameObjects repository;
  late _Addons addons;
  late RouterFacade router;

  setUp(() {
    repository = _GameObjects();
    addons = _Addons();
    router = RouterFacade();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(router)
      ..registerSingleton(FoxyStateViewModel())
      ..registerSingleton<GameObjectRepository>(repository)
      ..registerSingleton<GameObjectAddonRepository>(addons)
      ..registerSingleton<GameObjectTemplateRepository>(_Templates())
      ..registerFactory(GameObjectTemplateDetailViewModel.new)
      ..registerFactory(GameObjectListViewModel.new)
      ..registerFactory(GameObjectDetailViewModel.new)
      ..registerFactory(GameObjectAddonLinkedDetailViewModel.new);
  });

  tearDown(() => GetIt.instance.reset());

  testWidgets(
    'standalone list filters by GUID and template name, resets and opens details',
    (tester) async {
      await _pump(tester, const GameObjectListPage());
      expect(find.text('铁宝箱'), findsOneWidget);
      await tester.enterText(find.byType(FoxyIntFilterInput), '80');
      await tester.enterText(find.byType(FoxyStringInput), '宝箱');
      await _tap(tester, '查询');
      expect(repository.filter.guid, 80);
      expect(repository.filter.templateName, '宝箱');
      await _tap(tester, '重置');
      expect(repository.filter.guid, 0);
      expect(repository.filter.templateName, isEmpty);
      await tester.tap(find.text('80'));
      await tester.pump(const Duration(milliseconds: 60));
      await _tap(tester, '80');
      final route = router.path.value.last.route as GameObjectDetailRoute;
      expect(route.args!.gameObjectKey, 80);
    },
  );

  testWidgets(
    'template creates a spawn in place and reloads the same template',
    (tester) async {
      await _pump(
        tester,
        const GameObjectTemplateDetailPage(gameObjectTemplateKey: 42),
      );
      await _tap(tester, '刷新实例');
      expect(repository.filter.id, 42);
      final path = router.path.value;
      await _tap(tester, '新增');
      await tester.enterText(_number<double>('rotation2'), '-0.5');
      await _tap(tester, '保存');
      expect(repository.saved?.id, 42);
      expect(repository.saved?.guid, 81);
      expect(repository.saved?.rotation2, -0.5);
      expect(repository.queries, 2);
      expect(repository.filter.id, 42);
      expect(router.path.value, path);
      expect(find.byType(FoxyFormDialog), findsNothing);
    },
  );

  testWidgets(
    'template edit updates the original spawn and keeps signed respawn times',
    (tester) async {
      await _pump(tester, const GameObjectListView(templateId: 42));
      await tester.tap(find.text('80'), buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      await _tap(tester, '编辑');
      await tester.enterText(_number<int>('guid'), '82');
      final respawn = _number<int>('spawntimesecs');
      await tester.ensureVisible(respawn);
      await tester.enterText(respawn, '-120');
      await _tap(tester, '更新');
      expect(repository.originalKey, 80);
      expect(repository.saved?.guid, 82);
      expect(repository.saved?.id, 42);
      expect(repository.saved?.spawnTimeSecs, -120);
    },
  );

  testWidgets(
    'addon is available after the first save and uses the saved GUID',
    (tester) async {
      await _pump(tester, const GameObjectDetailPage());
      await _tap(tester, '附加属性');
      expect(_number<int>('animprogress').hitTestable(), findsOneWidget);
      await tester.enterText(_number<int>('guid'), '82');
      await _tap(tester, '保存');
      await _tap(tester, '附加属性');
      await tester.enterText(_number<int>('invisibilityValue'), '750');
      await _tap(tester, '保存');
      expect(addons.saved?.guid, 82);
      expect(addons.saved?.invisibilityValue, 750);
      expect(addons.saved?.parentRotation3, 1);
    },
  );

  testWidgets('game object scripts open by the GUID from the first save', (
    tester,
  ) async {
    GetIt.instance
      ..registerSingleton<SmartScriptRepository>(_Scripts())
      ..registerFactory(SmartScriptListViewModel.new);
    await _pump(tester, const GameObjectDetailPage());
    await _tap(tester, 'SmartAI 脚本');
    expect(_number<int>('guid').hitTestable(), findsOneWidget);
    await tester.enterText(_number<int>('guid'), '82');
    await _tap(tester, '保存');
    await _tap(tester, 'SmartAI 脚本');
    await tester.tap(find.text('打开宝箱'));
    await tester.pump(const Duration(milliseconds: 60));
    await _tap(tester, '打开宝箱');
    final route = router.path.value.last.route as SmartScriptDetailRoute;
    expect(route.args!.scriptKey, _Scripts.row.key);
  });

  test('both tables resolve to the instance by GUID', () {
    for (final table in ['gameobject', 'gameobject_addon']) {
      final result = const RouteResolver().resolveDetail(table, {'guid': 80});
      expect((result!.route as GameObjectDetailRoute).args!.gameObjectKey, 80);
    }
  });

  testWidgets('detail page never renders #null while entity is absent', (
    tester,
  ) async {
    late GameObjectDetailViewModel capturedVm;
    GetIt.instance.unregister<GameObjectDetailViewModel>();
    GetIt.instance.registerFactory(() {
      capturedVm = GameObjectDetailViewModel();
      return capturedVm;
    });

    await _pump(tester, const GameObjectDetailPage(gameObjectKey: 80));
    expect(find.text('模板 #42'), findsOneWidget);
    expect(find.textContaining('#null'), findsNothing);

    capturedVm.entity.value = null;
    await tester.pump();
    expect(find.textContaining('#null'), findsNothing);
    expect(find.text('模板 #42'), findsNothing);
  });
}

Finder _number<T extends num>(String column) => find.byWidgetPredicate(
  (w) => w is FoxyNumberInput<T> && w.placeholder == column,
);

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1440, 900);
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

class _Addons extends GameObjectAddonRepository {
  GameObjectAddonEntity? saved;

  @override
  Future<GameObjectAddonEntity?> getGameObjectAddon(int key) async =>
      saved?.guid == key ? saved : null;

  @override
  Future<int> storeGameObjectAddon(GameObjectAddonEntity addon) async {
    saved = addon;
    return addon.guid;
  }
}

class _GameObjects extends GameObjectRepository {
  GameObjectFilter filter = const GameObjectFilter();
  int queries = 0;
  int? originalKey;
  GameObjectEntity? saved;

  @override
  Future<int> countGameObjects({GameObjectFilter? filter}) async => 1;

  @override
  Future<GameObjectEntity> createGameObject() async =>
      const GameObjectEntity(guid: 81, id: 43);

  @override
  Future<List<BriefGameObjectEntity>> getBriefGameObjects({
    int page = 1,
    GameObjectFilter? filter,
  }) async {
    queries++;
    this.filter = filter!;
    return const [BriefGameObjectEntity(guid: 80, id: 42, templateName: '铁宝箱')];
  }

  @override
  Future<GameObjectEntity?> getGameObject(int key) async =>
      GameObjectEntity(guid: key, id: 42, spawnComment: '');

  @override
  Future<int> storeGameObject(GameObjectEntity gameObject) async {
    saved = gameObject;
    return gameObject.guid;
  }

  @override
  Future<void> updateGameObject(
    int originalKey,
    GameObjectEntity gameObject,
  ) async {
    this.originalKey = originalKey;
    saved = gameObject;
  }
}

class _Scripts extends SmartScriptRepository {
  static const row = BriefSmartScriptEntity(
    entryOrGuid: -82,
    sourceType: 1,
    id: 3,
    link: 1,
    comment: '打开宝箱',
  );

  @override
  Future<int> countSmartScripts({SmartScriptFilter? filter}) async =>
      _matches(filter) ? 1 : 0;

  @override
  Future<List<BriefSmartScriptEntity>> getBriefSmartScripts({
    int page = 1,
    SmartScriptFilter? filter,
  }) async => _matches(filter) ? const [row] : const [];

  bool _matches(SmartScriptFilter? filter) =>
      filter?.entryOrGuid == row.entryOrGuid &&
      filter?.sourceType == row.sourceType;
}

class _Templates extends GameObjectTemplateRepository {
  @override
  Future<GameObjectTemplateEntity?> getGameObjectTemplate(int key) async =>
      GameObjectTemplateEntity(entry: key);
}
