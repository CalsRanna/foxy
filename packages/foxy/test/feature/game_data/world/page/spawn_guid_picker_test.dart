import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_creature_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_creature_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_creature_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_game_object_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_npc_vendor_view.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_creature_view.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_game_object_view.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_creature_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_game_object_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_creature_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_game_object_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_creature_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_game_object_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_npc_vendor_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_creature_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_game_object_linked_list_view_model.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  for (final (view, guid) in const [
    (PoolCreatureView(poolEntry: 1), 801),
    (PoolGameObjectView(poolEntry: 1), 902),
    (GameEventCreatureView(eventEntry: 1), 801),
    (GameEventGameObjectView(eventEntry: 1), 902),
    (GameEventNpcVendorView(eventEntry: 1), 801),
  ]) {
    testWidgets('${view.runtimeType} accepts typed and picked spawn GUIDs', (
      tester,
    ) async {
      final objects = _GameObjects();
      GetIt.instance
        ..registerSingleton<CreatureRepository>(_Creatures())
        ..registerSingleton<GameObjectRepository>(objects)
        ..registerSingleton<PoolCreatureRepository>(_PoolCreature())
        ..registerSingleton<PoolGameObjectRepository>(_PoolGameObject())
        ..registerSingleton<GameEventCreatureRepository>(_GameEventCreature())
        ..registerSingleton<GameEventGameObjectRepository>(
          _GameEventGameObject(),
        )
        ..registerSingleton<GameEventNpcVendorRepository>(_GameEventNpcVendor())
        ..registerFactory(PoolCreatureLinkedListViewModel.new)
        ..registerFactory(PoolGameObjectLinkedListViewModel.new)
        ..registerFactory(GameEventCreatureLinkedListViewModel.new)
        ..registerFactory(GameEventGameObjectLinkedListViewModel.new)
        ..registerFactory(GameEventNpcVendorLinkedListViewModel.new);

      await tester.binding.setSurfaceSize(const Size(1200, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(ShadApp(home: Scaffold(body: view)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();

      final field = find.byWidgetPredicate(
        (w) => w is FoxyEntityPicker && w.placeholder == 'guid',
      );
      final search = find.descendant(
        of: field,
        matching: find.byType(FoxyIconButton),
      );
      await tester.enterText(field, '777');
      await tester.tap(search);
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消').last);
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: field, matching: find.text('777')),
        findsOneWidget,
      );

      await tester.tap(search);
      await tester.pumpAndSettle();
      if (view is GameEventGameObjectView || view is PoolGameObjectView) {
        // An existing GUID must not become a template ID when the picker opens.
        expect(objects.filter.id, 0);
        await tester.enterText(
          find.widgetWithText(ShadInput, '游戏对象模板 ID'),
          '42',
        );
        await tester.tap(find.text('查询'));
      } else {
        await tester.tap(find.text('重置'));
      }
      await tester.pumpAndSettle();
      await tester.tap(find.text('$guid'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: field, matching: find.text('$guid')),
        findsOneWidget,
      );
    });
  }
}

class _Creatures extends CreatureRepository {
  @override
  Future<int> countCreatures({CreatureFilter? filter}) async => 1;

  @override
  Future<List<BriefCreatureEntity>> getBriefCreatures({
    int page = 1,
    CreatureFilter? filter,
  }) async => const [BriefCreatureEntity(guid: 801, id: 42)];
}

class _GameEventCreature extends GameEventCreatureRepository {
  @override
  Future<int> countGameEventCreatures(int eventEntry) async => 0;

  @override
  Future<List<BriefGameEventCreatureEntity>> getBriefGameEventCreatures(
    int eventEntry, {
    int page = 1,
  }) async => const [];
}

class _GameEventGameObject extends GameEventGameObjectRepository {
  @override
  Future<int> countGameEventGameObjects(int eventEntry) async => 0;

  @override
  Future<List<BriefGameEventGameObjectEntity>> getBriefGameEventGameObjects(
    int eventEntry, {
    int page = 1,
  }) async => const [];
}

class _GameEventNpcVendor extends GameEventNpcVendorRepository {
  @override
  Future<int> countGameEventNpcVendors(int eventEntry) async => 0;

  @override
  Future<List<BriefGameEventNpcVendorEntity>> getBriefGameEventNpcVendors(
    int eventEntry, {
    int page = 1,
  }) async => const [];
}

class _GameObjects extends GameObjectRepository {
  GameObjectFilter filter = const GameObjectFilter();

  @override
  Future<int> countGameObjects({GameObjectFilter? filter}) async =>
      filter?.id == 42 ? 1 : 0;

  @override
  Future<List<BriefGameObjectEntity>> getBriefGameObjects({
    int page = 1,
    GameObjectFilter? filter,
  }) async {
    this.filter = filter!;
    return [
      if (filter.id == 42) const BriefGameObjectEntity(guid: 902, id: 42),
    ];
  }
}

class _PoolCreature extends PoolCreatureRepository {
  @override
  Future<int> countPoolCreatures(int poolEntry) async => 0;

  @override
  Future<List<BriefPoolCreatureEntity>> getBriefPoolCreatures(
    int poolEntry, {
    int page = 1,
  }) async => const [];
}

class _PoolGameObject extends PoolGameObjectRepository {
  @override
  Future<int> countPoolGameObjects(int poolEntry) async => 0;

  @override
  Future<List<BriefPoolGameObjectEntity>> getBriefPoolGameObjects(
    int poolEntry, {
    int page = 1,
  }) async => const [];
}
