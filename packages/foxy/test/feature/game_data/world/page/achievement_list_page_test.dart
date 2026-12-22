import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_entity.dart';
import 'package:foxy/feature/game_data/world/page/achievement/achievement_list_page.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/achievement_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets('The achievement list shows the localized title', (tester) async {
    tester.view.physicalSize = const Size(1600, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    GetIt.instance.registerSingleton<AchievementRepository>(
      _FakeAchievementRepository(),
    );
    GetIt.instance.registerFactory(() => AchievementListViewModel());

    await tester.pumpWidget(
      const ShadApp(home: Scaffold(body: AchievementListPage())),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('干掉拉格纳罗斯'), findsOneWidget);
  });
}

class _FakeAchievementRepository extends AchievementRepository {
  @override
  Future<int> countAchievements({AchievementFilter? filter}) async => 1;

  @override
  Future<List<BriefAchievementEntity>> getBriefAchievements({
    int page = 1,
    AchievementFilter? filter,
  }) async => const [
    BriefAchievementEntity(
      id: 100,
      titleLangZhCN: '干掉拉格纳罗斯',
      textureFilename: 'Interface\\Icons\\Achievement_Boss_Ragnaros',
    ),
  ];
}
