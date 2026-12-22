import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_skill_entity.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_skill_view.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_skill_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_skill_linked_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets('Initial skills show the skill name and leave zero slots empty', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    GetIt.instance.registerSingleton<PlayerCreateInfoSkillRepository>(
      _FakePlayerCreateInfoSkillRepository(),
    );
    GetIt.instance.registerFactory(
      () => PlayerCreateInfoSkillLinkedListViewModel(),
    );

    await tester.pumpWidget(
      const ShadApp(
        home: Scaffold(
          body: PlayerCreateInfoSkillView(race: 1, playerClass: 1),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('裁缝'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);
  });
}

class _FakePlayerCreateInfoSkillRepository
    extends PlayerCreateInfoSkillRepository {
  @override
  Future<int> countPlayerCreateInfoSkills(int raceMask, int classMask) async =>
      2;

  @override
  Future<List<BriefPlayerCreateInfoSkillEntity>> getBriefPlayerCreateInfoSkills(
    int raceMask,
    int classMask, {
    int page = 1,
  }) async => const [
    BriefPlayerCreateInfoSkillEntity(
      raceMask: 1,
      classMask: 1,
      skill: 197,
      rank: 1,
      skillName: '裁缝',
      comment: 'profession',
    ),
    BriefPlayerCreateInfoSkillEntity(
      raceMask: 1,
      classMask: 1,
      comment: 'empty slot',
    ),
  ];
}
