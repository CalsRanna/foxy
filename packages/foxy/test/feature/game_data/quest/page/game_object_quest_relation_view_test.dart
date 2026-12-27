import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/game_object_quest_ender_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/game_object_quest_starter_view.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/view_model/game_object_quest_ender_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/game_object_quest_starter_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeGameObjectQuestStarterRepository starterRepo;
  late _FakeGameObjectQuestEnderRepository enderRepo;
  late _FakeGameObjectTemplateRepository goTemplateRepo;

  setUp(() {
    starterRepo = _FakeGameObjectQuestStarterRepository();
    enderRepo = _FakeGameObjectQuestEnderRepository();
    goTemplateRepo = _FakeGameObjectTemplateRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton<GameObjectQuestStarterRepository>(starterRepo)
      ..registerSingleton<GameObjectQuestEnderRepository>(enderRepo)
      ..registerSingleton<GameObjectTemplateRepository>(goTemplateRepo)
      ..registerFactory(GameObjectQuestStarterLinkedListViewModel.new)
      ..registerFactory(GameObjectQuestEnderLinkedListViewModel.new);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'GameObjectQuestStarterView uses gameObjectTemplate picker and persists selected ID after cancel',
    (tester) async {
      await _pump(tester, const GameObjectQuestStarterView(questId: 100));

      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate((w) => w is FoxyEntityPicker),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      await tester.tap(find.text('神秘宝箱'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      // Re-open picker and cancel on another row to ensure ID stays 201.
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('古老石碑'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();

      expect(starterRepo.stored?.id, 201);
      expect(starterRepo.stored?.quest, 100);
    },
  );

  testWidgets(
    'GameObjectQuestEnderView uses gameObjectTemplate picker and persists selected ID after cancel',
    (tester) async {
      await _pump(tester, const GameObjectQuestEnderView(questId: 100));

      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate((w) => w is FoxyEntityPicker),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      await tester.tap(find.text('古老石碑'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('神秘宝箱'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();

      expect(enderRepo.stored?.id, 202);
      expect(enderRepo.stored?.quest, 100);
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

class _FakeGameObjectQuestEnderRepository
    extends GameObjectQuestEnderRepository {
  GameObjectQuestEnderEntity? stored;

  @override
  Future<int> countGameObjectQuestEnders(int questId) async => 0;

  @override
  Future<GameObjectQuestEnderEntity> createGameObjectQuestEnder(
    int questId,
  ) async => GameObjectQuestEnderEntity(id: 0, quest: questId);

  @override
  Future<List<BriefGameObjectQuestEnderEntity>> getBriefGameObjectQuestEnders(
    int questId, {
    int page = 1,
  }) async => const [];

  @override
  Future<GameObjectQuestEnderKey> storeGameObjectQuestEnder(
    GameObjectQuestEnderEntity entity,
  ) async {
    stored = entity;
    return GameObjectQuestEnderKey.fromEntity(entity);
  }
}

class _FakeGameObjectQuestStarterRepository
    extends GameObjectQuestStarterRepository {
  GameObjectQuestStarterEntity? stored;

  @override
  Future<int> countGameObjectQuestStarters(int questId) async => 0;

  @override
  Future<GameObjectQuestStarterEntity> createGameObjectQuestStarter(
    int questId,
  ) async => GameObjectQuestStarterEntity(id: 0, quest: questId);

  @override
  Future<List<BriefGameObjectQuestStarterEntity>>
  getBriefGameObjectQuestStarters(int questId, {int page = 1}) async =>
      const [];

  @override
  Future<GameObjectQuestStarterKey> storeGameObjectQuestStarter(
    GameObjectQuestStarterEntity entity,
  ) async {
    stored = entity;
    return GameObjectQuestStarterKey.fromEntity(entity);
  }
}

class _FakeGameObjectTemplateRepository extends GameObjectTemplateRepository {
  static const _rows = <BriefGameObjectTemplateEntity>[
    BriefGameObjectTemplateEntity(
      entry: 201,
      name: 'Chest',
      localeName: '神秘宝箱',
    ),
    BriefGameObjectTemplateEntity(
      entry: 202,
      name: 'Obelisk',
      localeName: '古老石碑',
    ),
  ];

  @override
  Future<int> countGameObjectTemplates({
    GameObjectTemplateFilter? filter,
  }) async => _filtered(filter).length;

  @override
  Future<List<BriefGameObjectTemplateEntity>> getBriefGameObjectTemplates({
    int page = 1,
    GameObjectTemplateFilter? filter,
  }) async => _filtered(filter);

  List<BriefGameObjectTemplateEntity> _filtered(
    GameObjectTemplateFilter? filter,
  ) => _rows
      .where(
        (e) => filter == null || filter.entry == 0 || e.entry == filter.entry,
      )
      .toList();
}
