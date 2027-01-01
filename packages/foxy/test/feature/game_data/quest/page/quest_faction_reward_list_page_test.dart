import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy/feature/game_data/quest/page/quest_faction_reward/quest_faction_reward_list_page.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_faction_reward_repository.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_list_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'QuestFactionRewardListPage gates create and copy by full-table capacity across filtering and deletion',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repo = _FakeRewardRepository();
      final bus = EventBus(sync: true);
      addTearDown(bus.destroy);
      GetIt.instance
        ..registerSingleton<EventBus>(bus)
        ..registerSingleton<RouterFacade>(RouterFacade())
        ..registerSingleton<QuestFactionRewardRepository>(repo)
        ..registerFactory(QuestFactionRewardListViewModel.new);

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: const Scaffold(body: QuestFactionRewardListPage()),
        ),
      );
      await tester.pumpAndSettle();

      ShadButton createButton() =>
          tester.widget<ShadButton>(find.widgetWithText(ShadButton, '新增'));

      // Full table (ID 1 and 2): create disabled, context menu omits copy.
      expect(createButton().enabled, isFalse);
      await tester.tapAt(
        tester.getCenter(find.text('110')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      expect(find.text('编辑'), findsOneWidget);
      expect(find.text('复制'), findsNothing);
      expect(find.text('删除'), findsOneWidget);
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      final idInput = find.descendant(
        of: find.byType(FoxyIntFilterInput),
        matching: find.byType(EditableText),
      );

      // Filtering down to 1 row still keeps create disabled and omits copy.
      await tester.enterText(idInput, '2');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(find.text('220'), findsOneWidget);
      expect(createButton().enabled, isFalse);

      await tester.tapAt(
        tester.getCenter(find.text('220')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      expect(find.text('复制'), findsNothing);
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      // Filtering down to 0 rows still keeps create disabled.
      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      await tester.enterText(idInput, '3');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(find.text('暂无数据'), findsOneWidget);
      expect(createButton().enabled, isFalse);

      // Reset and delete row 1: capacity reopens create and row copy menu.
      await tester.tap(find.text('编号 3'));
      await tester.pumpAndSettle();
      await tester.tapAt(
        tester.getCenter(find.text('110')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(repo.ids, {2});
      expect(createButton().enabled, isTrue);

      // Right-clicking remaining row now offers copy, and copying fills capacity again.
      await tester.tapAt(
        tester.getCenter(find.text('220')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      expect(find.text('复制'), findsOneWidget);
      await tester.tap(find.text('复制'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '复制'));
      await tester.pumpAndSettle();

      expect(repo.ids, {1, 2});
      expect(createButton().enabled, isFalse);
      await tester.tapAt(
        tester.getCenter(find.text('220')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      expect(find.text('复制'), findsNothing);
    },
  );
}

class _FakeRewardRepository extends QuestFactionRewardRepository {
  final ids = <int>{1, 2};

  @override
  Future<void> destroyQuestFactionReward(int key) async {
    ids.remove(key);
  }

  @override
  Future<QuestFactionRewardEntity?> getQuestFactionReward(int key) async =>
      ids.contains(key)
      ? QuestFactionRewardEntity(id: key, difficulty0: key * 110)
      : null;

  @override
  Future<List<QuestFactionRewardEntity>> getQuestFactionRewards() async => ids
      .map((id) => QuestFactionRewardEntity(id: id, difficulty0: id * 110))
      .toList();

  @override
  Future<int> storeQuestFactionReward(QuestFactionRewardEntity row) async {
    ids.add(row.id);
    return row.id;
  }
}
