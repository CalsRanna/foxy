import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_movement_override_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_detail_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_list_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_override_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/use_case/edit_creature_formation_use_case.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_formation_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_movement_override_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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

  testWidgets('standalone list filters by GUID and template name', (
    tester,
  ) async {
    await _pump(tester, const CreatureListPage());
    expect(find.text('城市卫兵'), findsOneWidget);
    await _tap(tester, '筛选');
    await tester.enterText(find.byType(FoxyIntFilterInput), '80');
    await tester.enterText(find.byType(FoxyStringInput), '卫兵');
    await _tap(tester, '查询');
    expect(repository.filter.guid, 80);
    expect(repository.filter.templateName, '卫兵');
    await tester.tap(find.text('新增'));
    final route = router.path.value.last.route as CreatureDetailRoute;
    expect(route.args!.creatureKey, isNull);
  });

  testWidgets(
    'Filter drafts are isolated and each full badge removes one condition',
    (tester) async {
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: const Scaffold(body: CreatureListPage()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(FoxyIntFilterInput), findsNothing);
      final create = find.widgetWithText(ShadButton, '新增');
      final filter = find.widgetWithText(ShadButton, '筛选');
      expect(tester.getTopLeft(filter).dy, tester.getTopLeft(create).dy);
      expect(
        tester.getBottomLeft(find.byType(FoxyHeader)).dy,
        lessThan(tester.getTopLeft(filter).dy),
      );
      expect(
        tester.widget<ShadButton>(filter).variant,
        ShadButtonVariant.outline,
      );
      final modifier = Platform.isMacOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsOneWidget);
      expect(find.widgetWithText(FoxyFormItem, '模板名称'), findsOneWidget);
      await tester.enterText(find.byType(FoxyIntFilterInput), '80');
      await tester.enterText(find.byType(FoxyStringInput), '卫兵');
      await _tap(tester, '查询');
      await _tap(tester, '筛选');
      await tester.enterText(find.byType(FoxyStringInput), 'other');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsNothing);
      expect(repository.filter.guid, 80);
      expect(repository.filter.templateName, '卫兵');
      final guid = find.widgetWithText(ShadButton, 'GUID 80');
      final name = find.widgetWithText(ShadButton, '模板名称 卫兵');
      expect(tester.getSize(guid).height, tester.getSize(filter).height);
      expect(tester.widget<ShadButton>(guid).variant, ShadButtonVariant.ghost);
      Finder closeIcon(Finder badge) => find.descendant(
        of: badge,
        matching: find.byIcon(HugeIcons.strokeRoundedCancel01),
      );
      final icon = tester.getRect(closeIcon(guid));
      expect(
        find.ancestor(of: guid, matching: find.byType(ShadTooltip)),
        findsNothing,
      );
      final label = tester.getRect(find.text('GUID 80'));
      expect(label.left - tester.getRect(guid).left, FoxyTheme.spacingLg);
      expect(icon.left, greaterThan(label.right));
      expect(tester.getRect(guid).right - icon.right, FoxyTheme.spacingLg);

      final colors = FoxyTheme.colorsOf(tester.element(guid));
      BoxDecoration surface(Color color) => tester
          .widgetList<DecoratedBox>(
            find.descendant(of: guid, matching: find.byType(DecoratedBox)),
          )
          .map((box) => box.decoration)
          .whereType<BoxDecoration>()
          .firstWhere((decoration) => decoration.color == color);
      final rest = surface(colors.secondary);
      expect(rest.borderRadius, BorderRadius.circular(FoxyTheme.radiusMd));
      expect(rest.border, isNull);
      final pointer = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(pointer.removePointer);
      await pointer.addPointer(location: Offset.zero);
      await tester.pump();
      await pointer.moveTo(tester.getCenter(guid));
      await tester.pumpAndSettle();
      expect(
        RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
        SystemMouseCursors.click,
      );
      expect(surface(colors.accent).borderRadius, rest.borderRadius);
      await pointer.moveTo(Offset.zero);
      await tester.pumpAndSettle();
      expect(surface(colors.secondary), rest);
      await tester.tapAt(tester.getRect(guid).centerLeft + const Offset(2, 0));
      await tester.pumpAndSettle();
      expect(repository.filter.guid, 0);
      expect(repository.filter.templateName, '卫兵');
      expect(guid, findsNothing);
      expect(find.byType(FoxyDialog), findsNothing);
      await tester.tapAt(tester.getCenter(closeIcon(name)));
      await tester.pumpAndSettle();
      expect(repository.filter.templateName, isEmpty);
      expect(name, findsNothing);
    },
  );

  testWidgets('template tab creates a spawn in place and refreshes the list', (
    tester,
  ) async {
    await _pump(tester, const CreatureListView(templateId: 42));
    final path = router.path.value;
    expect(repository.filter.id, 42);
    await _tap(tester, '新增');
    final script = find.byWidgetPredicate(
      (w) => w is FoxyStringInput && w.placeholder == 'ScriptName',
    );
    await tester.ensureVisible(script);
    await tester.enterText(script, 'npc_example');
    expect(router.path.value, path);
    await _tap(tester, '保存');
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
    await _tap(tester, '取消');
    expect(repository.saved, isNull);
    expect(repository.queries, 1);

    await tester.tap(row, buttons: kSecondaryMouseButton);
    await tester.pumpAndSettle();
    await _tap(tester, '编辑');
    expect(router.path.value, path);
    await tester.enterText(_guidInput, '81');
    final respawn = find.byWidgetPredicate(
      (widget) =>
          widget is FoxyNumberInput<int> &&
          widget.placeholder == 'spawntimesecs',
    );
    await tester.ensureVisible(respawn);
    await tester.enterText(respawn, '300');
    await _tap(tester, '更新');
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

  testWidgets('Unsaved spawns cannot open linked tabs', (tester) async {
    await _pump(tester, const CreatureDetailPage());
    for (final tab in ['附加属性', '移动覆盖', '生物编队', 'SmartAI 脚本']) {
      await _tap(tester, tab);
      expect(_guidInput.hitTestable(), findsOneWidget);
    }
    expect(formations.queries, isEmpty);
  });

  testWidgets(
    'movement overrides save only selected fields for the saved GUID',
    (tester) async {
      final movement = _MovementOverrides();
      GetIt.instance
        ..registerSingleton<CreatureMovementOverrideRepository>(movement)
        ..registerFactory(CreatureMovementOverrideLinkedDetailViewModel.new);
      final resolved = const RouteResolver().resolveDetail(
        'creature_movement_override',
        {'SpawnId': 81},
      );
      expect(resolved!.route, CreatureDetailRoute(creatureKey: 81));

      await _pump(tester, const CreatureDetailPage(creatureKey: 81));
      await tester.enterText(_guidInput, '82');
      await _tap(tester, '移动覆盖');
      expect(movement.saved, isNull);
      final swim = find.byWidgetPredicate(
        (w) => w is FoxyEnumPicker<int> && w.placeholder == 'Swim',
      );
      await tester.tap(swim);
      await tester.pumpAndSettle();
      await _tap(tester, '否');
      await _tap(tester, '确定');
      await tester.tap(swim);
      await tester.pumpAndSettle();
      await _tap(tester, '是');
      await _tap(tester, '取消');
      await _tap(tester, '保存');
      expect(
        movement.saved,
        const CreatureMovementOverrideEntity(spawnId: 81, swim: 0),
      );
    },
  );

  testWidgets(
    'movement overrides can clear all six nullable enums back to null while preserving explicit zero and cancel',
    (tester) async {
      final movement = _MovementOverrides()
        ..saved = const CreatureMovementOverrideEntity(
          spawnId: 81,
          ground: 1,
          swim: 0,
          flight: 2,
          rooted: 1,
          chase: 1,
          random: 1,
        );
      GetIt.instance
        ..registerSingleton<CreatureMovementOverrideRepository>(movement)
        ..registerFactory(CreatureMovementOverrideLinkedDetailViewModel.new);

      await _pump(tester, const CreatureDetailPage(creatureKey: 81));
      await _tap(tester, '移动覆盖');

      Finder pickerFor(String placeholder) => find.byWidgetPredicate(
        (w) => w is FoxyEnumPicker<int> && w.placeholder == placeholder,
      );

      // Cancel on Swim keeps explicit 0.
      await tester.tap(pickerFor('Swim'));
      await tester.pumpAndSettle();
      await _tap(tester, '是');
      await _tap(tester, '取消');

      // Clear all six fields through the dialog Clear action without extra field icons.
      expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsNothing);
      for (final field in [
        'Ground',
        'Swim',
        'Flight',
        'Rooted',
        'Chase',
        'Random',
      ]) {
        await tester.tap(pickerFor(field));
        await tester.pumpAndSettle();
        await _tap(tester, '清空');
      }

      await _tap(tester, '保存');
      expect(movement.saved, const CreatureMovementOverrideEntity(spawnId: 81));

      // Explicit 0 can still be saved independently from null.
      await tester.tap(pickerFor('Ground'));
      await tester.pumpAndSettle();
      await _tap(tester, '无');
      await _tap(tester, '确定');
      await _tap(tester, '保存');
      expect(
        movement.saved,
        const CreatureMovementOverrideEntity(spawnId: 81, ground: 0),
      );
    },
  );

  testWidgets('creature scripts follow GUID changes only after saving', (
    tester,
  ) async {
    final scripts = _Scripts();
    GetIt.instance
      ..registerSingleton<SmartScriptRepository>(scripts)
      ..registerFactory(SmartScriptListViewModel.new);
    await _pump(tester, const CreatureDetailPage(creatureKey: 80));
    await tester.enterText(_guidInput, '81');
    await _tap(tester, 'SmartAI 脚本');
    expect(scripts.filter.entryOrGuid, -80);
    expect(scripts.filter.sourceType, 0);

    await _tap(tester, '基本信息');
    await _tap(tester, '保存');
    await _tap(tester, 'SmartAI 脚本');
    expect(scripts.filter.entryOrGuid, -81);
    await _tap(tester, '新增');
    final route = router.path.value.last.route as SmartScriptDetailRoute;
    expect(route.args!.initialEntryOrGuid, -81);
    expect(route.args!.initialSourceType, 0);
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
      expect(find.text('暂无数据'), findsOneWidget);
      await _tap(tester, '新增');
      await _tap(tester, '取消');
      expect(formations.rows, isEmpty);
      await _tap(tester, '新增');
      await _tap(tester, '保存');
      final leader = formations.rows.single;
      expect(leader.isLeader, isTrue);
      expect(leader.leaderGuid, 80);
      expect(leader.dist, 0);
      expect(leader.angle, 0);
      expect(leader.groupAI, 0);
      expect(leader.point1, 0);
      expect(leader.point2, 0);
      await tester.tap(find.text('80'), buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      await _tap(tester, '编辑');
      expect(_formationGuid('leaderGUID'), findsOneWidget);
      await _tap(tester, '取消');
      await _tap(tester, '新增');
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
    },
  );

  testWidgets(
    'Changing the leader GUID preserves editable fields and shows the whole team',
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
      expect(find.text('城市卫兵'), findsOneWidget);
      expect(find.text('-'), findsOneWidget);
      expect(find.text('4.25'), findsOneWidget);
      expect(find.text('90.5'), findsOneWidget);
      expect(find.text('515'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('34'), findsOneWidget);
      await tester.tap(find.text('80'));
      await tester.pump(const Duration(milliseconds: 60));
      await _tap(tester, '80');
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
  expect(
    tester.widgetList<FoxyFormItem>(fields).map((field) => field.label),
    containsAll(['队长实例', '成员实例', '编队行为', '跟随距离', '角度（°）', '折返点 1', '折返点 2']),
  );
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
    return const [BriefCreatureEntity(guid: 80, id: 42, templateName: '城市卫兵')];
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
  Future<List<CreatureFormationRow>> formationFor(int guid) async {
    queries.add(guid);
    final current = rows.where((row) => row.memberGuid == guid).firstOrNull;
    return rows
        .where((row) => row.leaderGuid == (current?.leaderGuid ?? guid))
        .map((row) => (member: row, templateName: row.isLeader ? '城市卫兵' : ''))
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

class _MovementOverrides extends CreatureMovementOverrideRepository {
  CreatureMovementOverrideEntity? saved;

  @override
  Future<CreatureMovementOverrideEntity?> getCreatureMovementOverride(
    int key,
  ) async => saved?.spawnId == key ? saved : null;

  @override
  Future<int> storeCreatureMovementOverride(
    CreatureMovementOverrideEntity row,
  ) async {
    saved = row;
    return row.spawnId;
  }

  @override
  Future<void> updateCreatureMovementOverride(
    int originalKey,
    CreatureMovementOverrideEntity row,
  ) async {
    saved = row;
  }
}

class _Scripts extends SmartScriptRepository {
  late SmartScriptFilter filter;

  @override
  Future<int> countSmartScripts({SmartScriptFilter? filter}) async => 0;

  @override
  Future<List<BriefSmartScriptEntity>> getBriefSmartScripts({
    int page = 1,
    SmartScriptFilter? filter,
  }) async {
    this.filter = filter!;
    return const [];
  }
}

class _Transaction extends DatabaseTransaction {
  @override
  Future<T> runTransaction<T>(Future<T> Function() action) => action();
}
