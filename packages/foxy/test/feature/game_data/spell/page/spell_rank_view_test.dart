import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_rank_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_rank_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_rank_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_rank_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Context menu omits copy and supports editing and deleting spell ranks',
    (tester) async {
      final repo = _FakeSpellRankRepository();
      final vm = await _pumpSpellRankView(tester, repo);
      const rankKey = SpellRankKey(firstSpellId: 133, rank: 2);

      await _secondaryTapText(tester, '火球术 - 等级 2');
      expect(find.text('编辑'), findsOneWidget);
      expect(find.text('删除'), findsOneWidget);
      expect(find.text('复制'), findsNothing);

      vm.selectedKey.value = null;
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();

      expect(repo.loadedKeys, [rankKey]);
      expect(find.text('编辑法术等阶'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();

      await _secondaryTapText(tester, '火球术 - 等级 2');
      vm.selectedKey.value = null;
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, [rankKey]);
    },
  );
}

Future<SpellRankLinkedListViewModel> _pumpSpellRankView(
  WidgetTester tester,
  _FakeSpellRankRepository repo,
) async {
  tester.view.physicalSize = const Size(1600, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  GetIt.instance.registerSingleton(FoxyStateViewModel());
  GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
  GetIt.instance.registerSingleton<SpellRankRepository>(repo);
  final vm = SpellRankLinkedListViewModel();
  GetIt.instance.registerFactory(() => vm);

  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: const Scaffold(body: SpellRankView(spellId: 133)),
    ),
  );
  await tester.pumpAndSettle();
  return vm;
}

Future<void> _secondaryTapText(WidgetTester tester, String text) async {
  final center = tester.getCenter(find.text(text));
  await tester.tapAt(center, buttons: kSecondaryMouseButton);
  await tester.pumpAndSettle();
}

class _FakeSpellRankRepository extends SpellRankRepository {
  final destroyedKeys = <SpellRankKey>[];
  final loadedKeys = <SpellRankKey>[];

  @override
  Future<int> countSpellRanks(int firstSpellId) async => 2;

  @override
  Future<void> destroySpellRank(SpellRankKey key) async {
    destroyedKeys.add(key);
  }

  @override
  Future<List<BriefSpellRankEntity>> getBriefSpellRanks(
    int firstSpellId, {
    int page = 1,
  }) async => const [
    BriefSpellRankEntity(
      firstSpellId: 133,
      spellId: 133,
      rank: 1,
      firstSpellName: '火球术',
      firstSpellSubtext: '等级 1',
      firstSpellTextureFilename: 'icon.tga',
      spellName: '火球术',
      spellSubtext: '等级 1',
      textureFilename: 'icon.tga',
    ),
    BriefSpellRankEntity(
      firstSpellId: 133,
      spellId: 143,
      rank: 2,
      firstSpellName: '火球术',
      firstSpellSubtext: '等级 1',
      firstSpellTextureFilename: 'icon.tga',
      spellName: '火球术',
      spellSubtext: '等级 2',
      textureFilename: 'icon.tga',
    ),
  ];

  @override
  Future<SpellRankEntity?> getSpellRank(SpellRankKey key) async {
    loadedKeys.add(key);
    return SpellRankEntity(
      firstSpellId: key.firstSpellId,
      spellId: key.rank == 1 ? 133 : 143,
      rank: key.rank,
    );
  }
}
