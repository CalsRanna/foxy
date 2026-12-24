import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/entity/item_display_info_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_display_info/item_display_info_list_page.dart';
import 'package:foxy/feature/game_data/item/repository/item_display_info_repository.dart';
import 'package:foxy/feature/game_data/item/view_model/item_display_info_list_view_model.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Item display info list leaves empty icon slots blank and renders valid icons',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      GetIt.instance.registerSingleton<ItemDisplayInfoRepository>(
        _FakeItemDisplayInfoRepository(),
      );
      GetIt.instance.registerFactory(ItemDisplayInfoListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: ItemDisplayInfoListPage())),
      );
      await tester.pumpAndSettle();

      expect(find.text('Helm_Plate_01.mdx'), findsOneWidget);
      expect(find.text('NoIcon_Belt.mdx'), findsOneWidget);
      expect(find.text('WhitespaceIcon_Boots.mdx'), findsOneWidget);
      expect(find.byType(FoxyIconText), findsOneWidget);
      expect(find.byType(FoxyGameAssetIcon), findsOneWidget);
      expect(find.text('-'), findsNothing);

      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.iconPath, 'INV_Helmet_06');
      expect(iconText.name, 'INV_Helmet_06');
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
      id: 10,
      modelName0: 'Helm_Plate_01.mdx',
      inventoryIcon0: 'INV_Helmet_06',
    ),
    BriefItemDisplayInfoEntity(
      id: 11,
      modelName0: 'NoIcon_Belt.mdx',
      inventoryIcon0: '',
    ),
    BriefItemDisplayInfoEntity(
      id: 12,
      modelName0: 'WhitespaceIcon_Boots.mdx',
      inventoryIcon0: '  ',
    ),
  ];
}
