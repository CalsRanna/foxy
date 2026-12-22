import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets('Kill loot searches by item name and returns the template key', (
    tester,
  ) async {
    final repository = _FakeCreatureLootTemplateRepository();
    final controller = IntFieldController();
    addTearDown(controller.dispose);
    GetIt.instance.registerSingleton<CreatureLootTemplateRepository>(
      repository,
    );

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: FoxyEntityPicker<BriefCreatureLootTemplateEntity>(
            controller: controller,
            delegate: LootEntityPickerDelegates.creatureLoot,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byIcon(LucideIcons.search));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);

    // A regular loot row displays an icon and name.
    final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
    expect(iconText.iconPath, 'Interface\\Icons\\INV_Misc_Foo');
    expect(iconText.name, '测试物品');

    // A reference row renders the reference label as plain text.
    expect(find.text('引用 #90001'), findsOneWidget);
    expect(find.byType(FoxyIconText), findsOneWidget);

    await tester.enterText(find.widgetWithText(ShadInput, '物品名称'), '测试');
    await tester.tap(find.text('查询'));
    await tester.pumpAndSettle();
    expect(repository.lastCount?.name, '测试');
    expect(repository.lastFetch?.name, '测试');
    await tester.tap(find.text('测试物品'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(controller.collect(), 100);

    await tester.pumpWidget(const SizedBox());
  });
}

class _FakeCreatureLootTemplateRepository
    extends CreatureLootTemplateRepository {
  CreatureLootTemplateFilter? lastCount;
  CreatureLootTemplateFilter? lastFetch;

  @override
  Future<int> countLootTemplateRows({
    CreatureLootTemplateFilter? filter,
  }) async {
    lastCount = filter;
    return 2;
  }

  @override
  Future<List<BriefCreatureLootTemplateEntity>> getBriefLootTemplateRows({
    CreatureLootTemplateFilter? filter,
    int page = 1,
  }) async {
    lastFetch = filter;
    return const [
      BriefCreatureLootTemplateEntity(
        entry: 100,
        item: 500,
        itemName: 'Test Item',
        itemLocaleName: '测试物品',
        itemQuality: 4,
        itemIcon: 'Interface\\Icons\\INV_Misc_Foo',
      ),
      BriefCreatureLootTemplateEntity(
        entry: 100,
        item: 90001,
        reference: 90001,
      ),
    ];
  }
}
