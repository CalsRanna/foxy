import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_loot_template_view.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/creature_loot_template_linked_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets('Kill loot distinguishes localized items from references', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    GetIt.instance.registerSingleton<CreatureLootTemplateRepository>(
      _FakeCreatureLootTemplateRepository(),
    );
    GetIt.instance.registerFactory(
      () => CreatureLootTemplateLinkedListViewModel(),
    );

    await tester.pumpWidget(
      const ShadApp(home: Scaffold(body: CreatureLootTemplateView(linkKey: 1))),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('测试物品'), findsOneWidget);
    expect(find.text('1001 (R)'), findsOneWidget);
    expect(find.text('引用掉落模板 #90001'), findsOneWidget);
  });
}

class _FakeCreatureLootTemplateRepository
    extends CreatureLootTemplateRepository {
  @override
  Future<int> countCreatureLootTemplates(int entry) async => 2;

  @override
  Future<List<BriefCreatureLootTemplateEntity>> getBriefCreatureLootTemplates(
    int entry, {
    int page = 1,
  }) async => const [
    BriefCreatureLootTemplateEntity(
      entry: 1,
      item: 100,
      itemName: 'Test Item',
      itemLocaleName: '测试物品',
      itemQuality: 4,
      itemIcon: 'Interface\\Icons\\INV_Misc_Foo',
    ),
    BriefCreatureLootTemplateEntity(entry: 1, item: 1001, reference: 90001),
  ];
}
