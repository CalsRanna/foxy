import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_action_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_action_view.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_detail_page.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_action_repository.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_action_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(RouterFacade())
      ..registerSingleton(FoxyStateViewModel())
      ..registerSingleton<PlayerCreateInfoRepository>(
        _FakePlayerCreateInfoRepository(),
      )
      ..registerSingleton<PlayerCreateInfoActionRepository>(
        _FakePlayerCreateInfoActionRepository(),
      )
      ..registerFactory(PlayerCreateInfoDetailViewModel.new)
      ..registerFactory(PlayerCreateInfoActionLinkedListViewModel.new);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets('PlayerCreateInfoDetailPage displays race and class recordName', (
    tester,
  ) async {
    await _pump(
      tester,
      const PlayerCreateInfoDetailPage(
        playerCreateInfoKey: PlayerCreateInfoKey(race: 1, class_: 1),
      ),
    );

    expect(find.text('#1:1'), findsOneWidget);
    expect(find.text('人类 · 战士'), findsOneWidget);
  });

  testWidgets(
    'PlayerCreateInfoActionView places type before action in both table and dialog',
    (tester) async {
      await _pump(
        tester,
        const PlayerCreateInfoActionView(race: 1, playerClass: 1),
      );

      final tableTypeX = tester.getTopLeft(find.text('类型')).dx;
      final tableActionX = tester.getTopLeft(find.text('动作')).dx;
      expect(tableTypeX, lessThan(tableActionX));

      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();

      final dialogTypeX = tester
          .getTopLeft(find.widgetWithText(FoxyFormItem, '类型'))
          .dx;
      final dialogActionX = tester
          .getTopLeft(find.widgetWithText(FoxyFormItem, '动作'))
          .dx;
      expect(dialogTypeX, lessThan(dialogActionX));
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

class _FakePlayerCreateInfoActionRepository
    extends PlayerCreateInfoActionRepository {
  @override
  Future<int> countPlayerCreateInfoActions(int race, int playerClass) async =>
      1;

  @override
  Future<PlayerCreateInfoActionEntity> createPlayerCreateInfoAction(
    int race,
    int class_,
  ) async => PlayerCreateInfoActionEntity(race: race, class_: class_, type: 0);

  @override
  Future<List<BriefPlayerCreateInfoActionEntity>>
  getBriefPlayerCreateInfoActions(
    int race,
    int playerClass, {
    int page = 1,
  }) async => const [
    BriefPlayerCreateInfoActionEntity(
      race: 1,
      class_: 1,
      button: 0,
      action: 6603,
      type: 0,
      spellName: '自动攻击',
    ),
  ];
}

class _FakePlayerCreateInfoRepository extends PlayerCreateInfoRepository {
  @override
  Future<PlayerCreateInfoEntity?> getPlayerCreateInfo(
    PlayerCreateInfoKey key,
  ) async => PlayerCreateInfoEntity(race: key.race, class_: key.class_);
}
