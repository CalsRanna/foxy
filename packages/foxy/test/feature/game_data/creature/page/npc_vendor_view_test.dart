import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/npc_vendor_view.dart';
import 'package:foxy/feature/game_data/creature/page/npc_vendor/npc_vendor_detail_view.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'negative vendor rows open the list source and preserve their sign on confirm and cancel',
    (tester) async {
      GetIt.instance.registerSingleton<NpcVendorRepository>(
        _FakeNpcVendorRepository(),
      );
      GetIt.instance.registerSingleton(FoxyStateViewModel());
      final vm = NpcVendorDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(
        key: const NpcVendorKey(entry: 1, item: -77, extendedCost: 0),
      );
      tester.view.physicalSize = const Size(1400, 860);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: NpcVendorDetailView(viewModel: vm)),
        ),
      );
      await tester.pumpAndSettle();
      final search = find.descendant(
        of: find.byType(FoxySignedEntityPicker),
        matching: find.byIcon(HugeIcons.strokeRoundedSearch01),
      );
      for (final action in ['取消', '确定']) {
        await tester.tap(search);
        await tester.pumpAndSettle();
        expect(find.text('选择后写入负值'), findsOneWidget);
        await tester.tap(find.text('重置'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('78'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(action).last);
        await tester.pumpAndSettle();
        expect(vm.itemController.collect(), action == '取消' ? -77 : -78);
      }
    },
  );

  testWidgets('linked vendor edits use the original signed row key', (
    tester,
  ) async {
    final repo = _FakeNpcVendorRepository();
    final vm = await _pumpVendorView(tester, repo);
    await _secondaryTapText(tester, '商品列表 #77');
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    expect(find.byType(FoxySignedEntityPicker), findsOneWidget);
    expect(vm.itemController.collect(), -77);
    vm.itemController.init(-78);
    await vm.persist();
    expect(repo.updates, [
      (const NpcVendorKey(entry: 1, item: -77, extendedCost: 0), -78),
    ]);
    await tester.tap(find.widgetWithText(ShadButton, '取消'));
    await tester.pumpAndSettle();
  });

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
  final updates = <(NpcVendorKey, int)>[];

  @override
  Future<int> countNpcVendors(int entry) async => 3;

  @override
  Future<int> countVendorLists({int entry = 0, String name = ''}) async =>
      entry == 0 ? 2 : 1;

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
    BriefNpcVendorEntity(entry: 1, slot: 3, item: -77),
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

  @override
  Future<List<VendorListSummary>> getVendorLists({
    int entry = 0,
    int page = 1,
    String name = '',
  }) async => [
    for (final id in [77, 78])
      if (entry == 0 || entry == id) (entry: id, rows: 2),
  ];

  @override
  Future<void> updateNpcVendor(
    NpcVendorKey originalKey,
    NpcVendorEntity npcVendor,
  ) async {
    updates.add((originalKey, npcVendor.item));
  }
}
