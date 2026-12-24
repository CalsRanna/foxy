import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/npc_vendor_view.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Vendor context menu captures triggering row key even when selectedKey is mutated or cleared',
    (tester) async {
      final repo = _FakeNpcVendorRepository();
      final vm = await _pumpVendorView(tester, repo);

      // Right-click row 0, then point selectedKey at row 1 before deleting.
      await _secondaryTapText(tester, '霜之哀伤');
      vm.selectedKey.value = const NpcVendorKey(
        entry: 1,
        item: 200,
        extendedCost: 0,
      );
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, [
        const NpcVendorKey(entry: 1, item: 100, extendedCost: 0),
      ]);

      // Right-click row 1, then clear selectedKey to null before editing.
      await _secondaryTapText(tester, '灰烬使者');
      vm.selectedKey.value = null;
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.loadedKeys, [
        const NpcVendorKey(entry: 1, item: 200, extendedCost: 0),
      ]);
      expect(find.text('编辑商品'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'Cancelling or unmounting during vendor delete confirm dialog skips destroy and avoids disposed access',
    (tester) async {
      final repo = _FakeNpcVendorRepository();
      final visible = ValueNotifier<bool>(true);
      addTearDown(visible.dispose);
      await _pumpVendorView(tester, repo, visible: visible);

      // Cancel dialog: no destroy.
      await _secondaryTapText(tester, '霜之哀伤');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(repo.destroyedKeys, isEmpty);

      // Unmount before confirming delete.
      await _secondaryTapText(tester, '霜之哀伤');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      visible.value = false;
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, isEmpty);
    },
  );
}

Future<NpcVendorLinkedListViewModel> _pumpVendorView(
  WidgetTester tester,
  _FakeNpcVendorRepository repo, {
  ValueNotifier<bool>? visible,
}) async {
  tester.view.physicalSize = const Size(1600, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  GetIt.instance.registerSingleton(FoxyStateViewModel());
  GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
  GetIt.instance.registerSingleton<NpcVendorRepository>(repo);
  final vm = NpcVendorLinkedListViewModel();
  GetIt.instance.registerFactory(() => vm);

  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(
        body: visible == null
            ? const NpcVendorView(creatureId: 1)
            : ValueListenableBuilder<bool>(
                valueListenable: visible,
                builder: (_, show, _) => show
                    ? const NpcVendorView(creatureId: 1)
                    : const SizedBox.shrink(),
              ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
  return vm;
}

Future<void> _secondaryTapText(WidgetTester tester, String text) async {
  final center = tester.getCenter(find.text(text));
  await tester.tapAt(center, buttons: kSecondaryMouseButton);
  await tester.pumpAndSettle();
}

class _FakeNpcVendorRepository extends NpcVendorRepository {
  final destroyedKeys = <NpcVendorKey>[];
  final loadedKeys = <NpcVendorKey>[];

  @override
  Future<int> countNpcVendors(int entry) async => 2;

  @override
  Future<void> destroyNpcVendor(NpcVendorKey key) async {
    destroyedKeys.add(key);
  }

  @override
  Future<List<BriefNpcVendorEntity>> getBriefNpcVendors(
    int entry, {
    int page = 1,
  }) async => const [
    BriefNpcVendorEntity(
      entry: 1,
      slot: 1,
      item: 100,
      itemName: '霜之哀伤',
      itemQuality: 5,
    ),
    BriefNpcVendorEntity(
      entry: 1,
      slot: 2,
      item: 200,
      itemName: '灰烬使者',
      itemQuality: 5,
    ),
  ];

  @override
  Future<NpcVendorEntity?> getNpcVendor(NpcVendorKey key) async {
    loadedKeys.add(key);
    return NpcVendorEntity(
      entry: key.entry,
      item: key.item,
      extendedCost: key.extendedCost,
    );
  }
}
