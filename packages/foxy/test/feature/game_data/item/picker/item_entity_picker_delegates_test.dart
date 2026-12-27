import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/entity/item_display_info_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_extended_cost_entity.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/repository/item_display_info_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_extended_cost_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Item extended cost picker labels arena bracket column and formats options',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      GetIt.instance.registerSingleton<ItemExtendedCostRepository>(
        _FakeItemExtendedCostRepository(),
      );
      final controller = IntFieldController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyEntityPicker<BriefItemExtendedCostEntity>(
              controller: controller,
              delegate: ItemEntityPickerDelegates.itemExtendedCost,
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();

      expect(find.text('竞技场赛制'), findsOneWidget);
      expect(find.text('竞技场等级'), findsNothing);
      expect(find.text('0 - 2v2 起'), findsOneWidget);
      expect(find.text('1 - 3v3 起'), findsOneWidget);
      expect(find.text('2 - 5v5'), findsOneWidget);
      expect(find.text('9'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Item display info picker leaves empty icon slots blank without broken icon boxes',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      GetIt.instance.registerSingleton<ItemDisplayInfoRepository>(
        _FakeItemDisplayInfoRepository(),
      );
      final controller = IntFieldController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyEntityPicker<BriefItemDisplayInfoEntity>(
              controller: controller,
              delegate: ItemEntityPickerDelegates.itemDisplayInfo,
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();

      expect(find.text('Sword_2H_01.mdx'), findsOneWidget);
      expect(find.text('Empty_Geoset.mdx'), findsOneWidget);
      expect(find.text('Whitespace_Geoset.mdx'), findsOneWidget);
      expect(find.byType(FoxyIconText), findsOneWidget);
      expect(find.byType(FoxyGameAssetIcon), findsOneWidget);
      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.iconPath, 'INV_Sword_04');
      expect(iconText.name, 'INV_Sword_04');

      await tester.pumpWidget(const SizedBox());
    },
  );
}

class _FakeItemDisplayInfoRepository extends ItemDisplayInfoRepository {
  @override
  Future<int> countItemDisplayInfos({ItemDisplayInfoFilter? filter}) async => 3;

  @override
  Future<List<BriefItemDisplayInfoEntity>> getBriefItemDisplayInfos({
    int page = 1,
    ItemDisplayInfoFilter? filter,
  }) async => const [
    BriefItemDisplayInfoEntity(
      id: 1,
      modelName0: 'Sword_2H_01.mdx',
      inventoryIcon0: 'INV_Sword_04',
    ),
    BriefItemDisplayInfoEntity(
      id: 2,
      modelName0: 'Empty_Geoset.mdx',
      inventoryIcon0: '',
    ),
    BriefItemDisplayInfoEntity(
      id: 3,
      modelName0: 'Whitespace_Geoset.mdx',
      inventoryIcon0: '   ',
    ),
  ];
}

class _FakeItemExtendedCostRepository extends ItemExtendedCostRepository {
  @override
  Future<int> countItemExtendedCosts({ItemExtendedCostFilter? filter}) async =>
      4;

  @override
  Future<List<BriefItemExtendedCostEntity>> getBriefItemExtendedCosts({
    int page = 1,
    ItemExtendedCostFilter? filter,
  }) async => const [
    BriefItemExtendedCostEntity(
      id: 100,
      honorPoints: 5000,
      arenaPoints: 100,
      arenaBracket: 0,
    ),
    BriefItemExtendedCostEntity(
      id: 101,
      honorPoints: 0,
      arenaPoints: 750,
      arenaBracket: 1,
    ),
    BriefItemExtendedCostEntity(
      id: 102,
      honorPoints: 0,
      arenaPoints: 1500,
      arenaBracket: 2,
    ),
    BriefItemExtendedCostEntity(
      id: 103,
      honorPoints: 0,
      arenaPoints: 2000,
      arenaBracket: 9,
    ),
  ];
}
