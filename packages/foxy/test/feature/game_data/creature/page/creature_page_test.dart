import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_detail_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_list_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  late _Creatures repository;
  late RouterFacade router;

  setUp(() {
    repository = _Creatures();
    router = RouterFacade();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(router)
      ..registerSingleton<CreatureRepository>(repository)
      ..registerSingleton<CreatureAddonRepository>(_Addons())
      ..registerFactory(CreatureListViewModel.new)
      ..registerFactory(CreatureDetailViewModel.new)
      ..registerFactory(CreatureAddonLinkedDetailViewModel.new);
  });

  tearDown(() => GetIt.instance.reset());

  test(
    'Nullable spawn text preserves blanks until a saved value is cleared',
    () async {
      final editor = CreatureDetailViewModel();
      addTearDown(editor.dispose);
      await editor.initSignals(key: 80);
      await editor.persist();
      expect(repository.saved!.scriptName, isNull);
      expect(repository.saved!.spawnComment, '');

      editor.scriptNameController.controller.text = 'npc_example';
      editor.spawnCommentController.controller.text = '  text  ';
      await editor.persist();
      expect(repository.saved!.scriptName, 'npc_example');
      expect(repository.saved!.spawnComment, '  text  ');

      editor.spawnCommentController.controller.clear();
      await editor.persist();
      expect(repository.saved!.spawnComment, isNull);
    },
  );

  testWidgets('standalone list filters only by GUID and template ID', (
    tester,
  ) async {
    await _pump(tester, const CreatureListPage());
    expect(find.text('模板编号'), findsOneWidget);
    final inputs = find.byType(FoxyIntFilterInput);
    expect(inputs, findsNWidgets(2));
    await tester.enterText(inputs.first, '80');
    await tester.enterText(inputs.last, '42');
    await tester.tap(find.text('查询'));
    await tester.pumpAndSettle();
    expect(repository.filter.toJson(), {'guid': 80, 'id': 42});
    await tester.tap(find.text('重置'));
    await tester.pumpAndSettle();
    expect(repository.filter.toJson(), {'guid': 0, 'id': 0});
    await tester.tap(find.text('新增'));
    final route = router.path.value.last.route as CreatureDetailRoute;
    expect(route.args!.creatureKey, isNull);
    expect(find.byType(FoxyFormDialog), findsNothing);
  });

  testWidgets('template tab creates a spawn in place and refreshes the list', (
    tester,
  ) async {
    await _pump(tester, const CreatureListView(templateId: 42));
    final path = router.path.value;
    expect(repository.filter.id, 42);
    expect(find.byType(FoxyIntFilterInput), findsNothing);
    expect(find.text('模板编号'), findsNothing);
    expect(find.text('42'), findsNothing);
    await tester.tap(find.text('新增'));
    await tester.pumpAndSettle();
    expect(find.byType(FoxyFormDialog), findsOneWidget);
    expect(find.text('新增生物实例'), findsOneWidget);
    _expectThreeColumnDialog(tester);
    expect(find.text('生物模板'), findsNothing);
    expect(find.text('NULL'), findsNothing);
    final script = find.byWidgetPredicate(
      (w) => w is FoxyStringInput && w.placeholder == 'ScriptName',
    );
    await tester.ensureVisible(script);
    await tester.enterText(script, 'npc_example');
    expect(router.path.value, path);
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(repository.saved?.guid, 81);
    expect(repository.saved!.scriptName, 'npc_example');
    expect(repository.saved!.spawnComment, isNull);
    expect(repository.saved?.id, 42);
    expect(repository.queries, 2);
    expect(repository.filter.id, 42);
    expect(find.byType(FoxyFormDialog), findsNothing);
  });

  testWidgets('template double click and context menu edit the same spawn', (
    tester,
  ) async {
    await _pump(tester, const CreatureListView(templateId: 42));
    final path = router.path.value;
    final row = find.text('80');
    await tester.tap(row);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.text('编辑生物实例'), findsOneWidget);
    _expectThreeColumnDialog(tester);
    expect(find.text('更新'), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(repository.saved, isNull);
    expect(repository.queries, 1);

    await tester.tap(row, buttons: kSecondaryMouseButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    expect(find.byType(FoxyFormDialog), findsOneWidget);
    expect(router.path.value, path);
    await tester.enterText(_guidInput, '81');
    final respawn = find.byWidgetPredicate(
      (widget) =>
          widget is FoxyNumberInput<int> &&
          widget.placeholder == 'spawntimesecs',
    );
    await tester.ensureVisible(respawn);
    await tester.enterText(respawn, '300');
    await tester.tap(find.text('更新'));
    await tester.pumpAndSettle();
    expect(repository.originalKey, 80);
    expect(repository.saved?.guid, 81);
    expect(repository.saved?.id, 42);
    expect(repository.saved?.spawnTimeSecs, 300);
    expect(repository.queries, 2);
    expect(find.byType(FoxyFormDialog), findsNothing);
  });

  testWidgets('standalone spawn allows editing its GUID', (tester) async {
    await _pump(tester, const CreatureDetailPage(creatureKey: 80));
    await tester.enterText(_guidInput, '81');
    final editor = tester
        .widget<CreatureView>(find.byType(CreatureView))
        .viewModel;
    await editor.persist();
    await tester.pumpAndSettle();
    expect(repository.originalKey, 80);
    expect(repository.saved?.guid, 81);
    expect(editor.persistedKey.value, 81);
  });

  testWidgets(
    'standalone spawn fields always occupy one of four equal columns',
    (tester) async {
      await _pump(tester, const CreatureDetailPage(creatureKey: 80));
      final fields = find.descendant(
        of: find.byType(CreatureView),
        matching: find.byType(FoxyFormItem),
      );
      expect(fields, findsNWidgets(24));
      final first = tester.getRect(fields.first);
      final columns = <int>{};
      for (final field in tester.widgetList<FoxyFormItem>(fields)) {
        final cell = tester.getRect(find.byWidget(field));
        expect(cell.width, closeTo(first.width, 0.1), reason: field.label);
        columns.add(cell.left.round());
      }
      expect(columns, hasLength(4));
    },
  );

  testWidgets('unsaved standalone spawn keeps its addon tab disabled', (
    tester,
  ) async {
    await _pump(tester, const CreatureDetailPage());
    await tester.tap(find.text('附加属性'));
    await tester.pumpAndSettle();
    expect(find.text('光环列表'), findsNothing);
  });

  testWidgets('saved spawn opens the addon for its GUID, not the template ID', (
    tester,
  ) async {
    const resolver = RouteResolver();
    for (final table in ['creature', 'creature_addon']) {
      final resolved = resolver.resolveDetail(table, {'guid': 80});
      expect((resolved!.route as CreatureDetailRoute).args!.creatureKey, 80);
    }
    await _pump(tester, const CreatureDetailPage(creatureKey: 80));
    final editor = tester
        .widget<CreatureView>(find.byType(CreatureView))
        .viewModel;
    expect(editor.idController.collect(), 42);
    await tester.tap(find.text('附加属性'));
    await tester.pumpAndSettle();
    expect(find.text('删除附加属性'), findsNothing);
    expect(find.text('800'), findsOneWidget);
  });
}

Finder get _guidInput => find.byWidgetPredicate(
  (widget) => widget is FoxyNumberInput<int> && widget.placeholder == 'guid',
);

void _expectThreeColumnDialog(WidgetTester tester) {
  final fields = find.descendant(
    of: find.byType(FoxyFormDialog),
    matching: find.byType(FoxyFormItem),
  );
  expect(fields, findsNWidgets(23));
  final columns = <int>{};
  final width = tester.getSize(fields.first).width;
  for (final field in tester.widgetList<FoxyFormItem>(fields)) {
    final cell = find.byWidget(field);
    final label = find.descendant(of: cell, matching: find.text(field.label!));
    final input = find.byWidget(field.child);
    columns.add(tester.getTopLeft(cell).dx.round());
    expect(tester.getSize(cell).width, closeTo(width, 0.1));
    expect(tester.getCenter(label).dy, closeTo(tester.getCenter(input).dy, 1));
    expect(tester.getTopRight(label).dx, lessThan(tester.getTopLeft(input).dx));
  }
  expect(columns, hasLength(3));
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

class _Addons extends CreatureAddonRepository {
  @override
  Future<CreatureAddonEntity?> getCreatureAddon(int key) async =>
      key == 80 ? const CreatureAddonEntity(guid: 80, pathId: 800) : null;
}

class _Creatures extends CreatureRepository {
  CreatureFilter filter = const CreatureFilter();
  int queries = 0;
  int? originalKey;
  CreatureEntity? saved;

  @override
  Future<int> countCreatures({CreatureFilter? filter}) async => 1;

  @override
  Future<CreatureEntity> createCreature() async =>
      const CreatureEntity(guid: 81);

  @override
  Future<List<BriefCreatureEntity>> getBriefCreatures({
    int page = 1,
    CreatureFilter? filter,
  }) async {
    queries++;
    this.filter = filter!;
    return const [BriefCreatureEntity(guid: 80, id: 42)];
  }

  @override
  Future<CreatureEntity?> getCreature(int key) async =>
      CreatureEntity(guid: key, id: 42, spawnComment: '');

  @override
  Future<int> storeCreature(CreatureEntity creature) async {
    saved = creature;
    return creature.guid;
  }

  @override
  Future<void> updateCreature(int originalKey, CreatureEntity creature) async {
    this.originalKey = originalKey;
    saved = creature;
  }
}
