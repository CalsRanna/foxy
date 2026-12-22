import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_detail_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_list_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/use_case/edit_creature_formation_use_case.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_formation_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  late _Creatures repository;
  late _Formations formations;
  late RouterFacade router;

  setUp(() {
    repository = _Creatures();
    formations = _Formations();
    router = RouterFacade();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(router)
      ..registerSingleton<CreatureRepository>(repository)
      ..registerSingleton<CreatureAddonRepository>(_Addons())
      ..registerSingleton<CreatureFormationRepository>(formations)
      ..registerSingleton(
        EditCreatureFormationUseCase(formations, _Transaction()),
      )
      ..registerFactory(CreatureFormationLinkedListViewModel.new)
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
    await tester.tap(find.text('生物编队'));
    await tester.pumpAndSettle();
    expect(formations.queries, isEmpty);
    expect(find.byType(FoxyTableSection), findsNothing);
  });

  testWidgets(
    'formation stays in the instance tab and creates a leader only on save',
    (tester) async {
      final resolved = const RouteResolver().resolveDetail(
        'creature_formations',
        {'memberGUID': 80},
      );
      expect((resolved!.route as CreatureDetailRoute).args!.creatureKey, 80);
      await _pump(tester, const CreatureDetailPage(creatureKey: 80));
      expect(formations.queries, isEmpty);
      await _tap(tester, '生物编队');
      expect(formations.queries, [80]);
      expect(find.byType(FoxyTableSection), findsOneWidget);
      expect(find.byType(FoxyPagination), findsOneWidget);
      final table = tester.widget<FoxyDataTable<CreatureFormationEntity>>(
        find.byType(FoxyDataTable<CreatureFormationEntity>),
      );
      expect(table.columns.map((column) => column.label), [
        'GUID',
        '跟随距离',
        '角度',
        '编队行为',
        '折返点 1',
        '折返点 2',
      ]);
      expect(find.text('暂无数据'), findsOneWidget);
      expect(find.text('新增'), findsOneWidget);
      expect(find.text('创建编队'), findsNothing);
      expect(find.text('加入已有编队'), findsNothing);
      await _tap(tester, '新增');
      _expectFormationFields(tester);
      await _tap(tester, '取消');
      expect(formations.rows, isEmpty);
      await _tap(tester, '新增');
      await _tap(tester, '保存');
      expect(formations.rows.single.isLeader, isTrue);
      expect(formations.rows.single.leaderGuid, 80);
      expect(find.text('0.0'), findsNWidgets(2));
      expect(find.text('0'), findsNWidgets(3));
      await tester.tap(find.text('80'), buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      await _tap(tester, '编辑');
      _expectFormationFields(tester);
      await _tap(tester, '取消');
      await _tap(tester, '新增');
      _expectFormationFields(tester);
      await tester.enterText(_formationGuid('memberGUID'), '81');
      await tester.enterText(
        find.byType(FoxyNumberInput<double>).first,
        '4.25',
      );
      await _tap(tester, '保存');
      expect(formations.rows.last.memberGuid, 81);
      expect(formations.rows.last.dist, 4.25);
      expect(find.text('81'), findsOneWidget);
      await tester.tap(find.text('81'), buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      expect(find.text('解散编队'), findsNothing);
      await _tap(tester, '移出成员');
      await _tap(tester, '移出成员');
      expect(formations.rows.single.memberGuid, 80);
      await tester.tap(find.text('80'), buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      expect(find.text('移出成员'), findsNothing);
      await _tap(tester, '解散编队');
      await _tap(tester, '解散编队');
      expect(formations.rows, isEmpty);
      expect(find.text('暂无数据'), findsOneWidget);
      expect(find.text('新增'), findsOneWidget);
    },
  );

  testWidgets(
    'changing the leader GUID keeps the same fields and shows the whole team',
    (tester) async {
      formations.rows.add(
        const CreatureFormationEntity(
          leaderGuid: 87,
          memberGuid: 87,
          dist: 4.25,
          angle: 90.5,
          groupAI: 515,
          point1: 12,
          point2: 34,
        ),
      );
      await _pump(tester, const CreatureDetailPage(creatureKey: 80));
      await _tap(tester, '生物编队');
      await _tap(tester, '新增');
      _expectFormationFields(tester);
      await tester.enterText(_formationGuid('leaderGUID'), '87');
      await tester.pumpAndSettle();
      _expectFormationFields(tester);
      await _tap(tester, '保存');
      expect(formations.rows.last.leaderGuid, 87);
      expect(formations.rows.last.memberGuid, 80);
      expect(find.text('87'), findsOneWidget);
      expect(find.text('4.25'), findsOneWidget);
      expect(find.text('90.5'), findsOneWidget);
      expect(find.text('515'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('34'), findsOneWidget);
      await tester.tap(find.text('80'));
      await tester.pump(const Duration(milliseconds: 60));
      await _tap(tester, '80');
      expect(find.text('编辑生物编队'), findsOneWidget);
      _expectFormationFields(tester);
      await tester.enterText(find.byType(FoxyNumberInput<double>).last, '270');
      await _tap(tester, '更新');
      expect(formations.rows.last.angle, 270);
      expect(find.text('270.0'), findsOneWidget);
      expect(formations.rows.first.angle, 90.5);
    },
  );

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
    final guid = tester.widget<FoxyNumberInput<int>>(_guidInput).controller;
    expect(guid.collect(), 80);
    await tester.enterText(_guidInput, '81');
    expect(guid.collect(), 81);
    expect(editor.guidController.collect(), 80);
  });
}

Finder get _guidInput => find.byWidgetPredicate(
  (widget) => widget is FoxyNumberInput<int> && widget.placeholder == 'guid',
);

void _expectFormationFields(WidgetTester tester) {
  final fields = find.descendant(
    of: find.byType(FoxyFormDialog),
    matching: find.byType(FoxyFormItem),
  );
  expect(tester.widgetList<FoxyFormItem>(fields).map((field) => field.label), [
    '队长实例',
    '成员实例',
    '编队行为',
    '跟随距离',
    '角度（°）',
    '折返点 1',
    '折返点 2',
  ]);
}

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

Finder _formationGuid(String column) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyEntityPicker<BriefCreatureEntity> &&
      widget.placeholder == column,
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

class _Formations extends CreatureFormationRepository {
  final queries = <int>[];
  final rows = <CreatureFormationEntity>[];

  @override
  Future<void> destroyCreatureFormation(int key) async =>
      rows.removeWhere((row) => row.memberGuid == key);

  @override
  Future<List<CreatureFormationEntity>> formationFor(int guid) async {
    queries.add(guid);
    final current = rows.where((row) => row.memberGuid == guid).firstOrNull;
    return rows
        .where((row) => row.leaderGuid == (current?.leaderGuid ?? guid))
        .toList();
  }

  @override
  Future<List<int>> lockedMemberGuids(int leaderGuid) async => rows
      .where((row) => row.leaderGuid == leaderGuid)
      .map((row) => row.memberGuid)
      .toList();

  @override
  Future<void> removeMember(CreatureFormationEntity member) async =>
      rows.remove(member);

  @override
  Future<int> storeCreatureFormation(
    CreatureFormationEntity creatureFormation,
  ) async {
    rows.add(creatureFormation);
    return creatureFormation.memberGuid;
  }

  @override
  Future<void> updateCreatureFormation(
    int originalKey,
    CreatureFormationEntity creatureFormation,
  ) async {
    rows[rows.indexWhere((row) => row.memberGuid == originalKey)] =
        creatureFormation;
  }
}

class _Transaction extends DatabaseTransaction {
  @override
  Future<T> runTransaction<T>(Future<T> Function() action) => action();
}
