import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/area_trigger_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_list_page.dart';
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_template_list_page.dart';
import 'package:foxy/feature/game_data/world/repository/area_trigger_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_template_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_template_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() async => GetIt.instance.reset());

  for (final page in [
    const AreaTriggerListPage(),
    const DungeonAccessTemplateListPage(),
  ]) {
    testWidgets(
      '${page.runtimeType} shows a dash when the map name is missing',
      (tester) async {
        tester.view.physicalSize = const Size(1600, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        GetIt.instance
          ..registerSingleton<AreaTriggerRepository>(_Triggers())
          ..registerSingleton<DungeonAccessTemplateRepository>(_Templates())
          ..registerFactory(() => AreaTriggerListViewModel())
          ..registerFactory(() => DungeonAccessTemplateListViewModel());
        await tester.pumpWidget(ShadApp(home: Scaffold(body: page)));
        await tester.pumpAndSettle();
        expect(find.text('269'), findsNothing);
        expect(find.text('-'), findsOneWidget);
      },
    );
  }
}

class _Templates extends DungeonAccessTemplateRepository {
  @override
  Future<int> countDungeonAccessTemplates({
    DungeonAccessTemplateFilter? filter,
  }) async => 1;

  @override
  Future<List<BriefDungeonAccessTemplateEntity>>
  getBriefDungeonAccessTemplates({
    int page = 1,
    DungeonAccessTemplateFilter? filter,
  }) async => const [
    BriefDungeonAccessTemplateEntity(
      id: 18,
      mapId: 269,
      minLevel: 70,
      maxLevel: 80,
      minAvgItemLevel: 115,
      comment: 'Heroic',
    ),
  ];
}

class _Triggers extends AreaTriggerRepository {
  @override
  Future<int> countAreaTriggers({AreaTriggerFilter? filter}) async => 1;

  @override
  Future<List<BriefAreaTriggerEntity>> getBriefAreaTriggers({
    int page = 1,
    AreaTriggerFilter? filter,
  }) async => const [BriefAreaTriggerEntity(entry: 45, map: 269)];
}
