import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_spell_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_spell_view.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_spell_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_spell_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets('Creature spells include the rank with the spell name', (
    tester,
  ) async {
    final repo = _FakeCreatureTemplateSpellRepository();
    await _pumpSpellView(tester, repo);

    expect(find.text('火球术 - 等级 1'), findsOneWidget);
  });

  testWidgets(
    'Context menu captures triggering row key even when selectedKey is cleared or changed to another row',
    (tester) async {
      final repo = _FakeCreatureTemplateSpellRepository();
      final vm = await _pumpSpellView(tester, repo);

      // Right-click row 0, then mutate selectedKey to null before copying.
      await _secondaryTapText(tester, '火球术 - 等级 1');
      vm.selectedKey.value = null;
      await tester.tap(find.text('复制'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '复制'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.copiedKeys, [
        const CreatureTemplateSpellKey(creatureID: 1, index: 0),
      ]);

      // Right-click row 0, then switch selectedKey to row 1 before deleting.
      await _secondaryTapText(tester, '火球术 - 等级 1');
      vm.selectedKey.value = const CreatureTemplateSpellKey(
        creatureID: 1,
        index: 1,
      );
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, [
        const CreatureTemplateSpellKey(creatureID: 1, index: 0),
      ]);

      // Right-click row 1, clear selectedKey before editing.
      await _secondaryTapText(tester, '寒冰箭 - 等级 2');
      vm.selectedKey.value = null;
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.loadedKeys, [
        const CreatureTemplateSpellKey(creatureID: 1, index: 1),
      ]);
      expect(find.text('编辑生物法术'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'Cancelling or unmounting during delete confirm dialog does not destroy or touch disposed view model',
    (tester) async {
      final repo = _FakeCreatureTemplateSpellRepository();
      final visible = ValueNotifier<bool>(true);
      addTearDown(visible.dispose);
      await _pumpSpellView(tester, repo, visible: visible);

      // Cancel confirmation: no destroy called.
      await _secondaryTapText(tester, '火球术 - 等级 1');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(repo.destroyedKeys, isEmpty);

      // Unmount view while confirmation is open, then confirm.
      await _secondaryTapText(tester, '火球术 - 等级 1');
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

Future<CreatureTemplateSpellLinkedListViewModel> _pumpSpellView(
  WidgetTester tester,
  _FakeCreatureTemplateSpellRepository repo, {
  ValueNotifier<bool>? visible,
}) async {
  tester.view.physicalSize = const Size(1600, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  GetIt.instance.registerSingleton(FoxyStateViewModel());
  GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
  GetIt.instance.registerSingleton<CreatureTemplateSpellRepository>(repo);
  final vm = CreatureTemplateSpellLinkedListViewModel();
  GetIt.instance.registerFactory(() => vm);

  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(
        body: visible == null
            ? const CreatureTemplateSpellView(creatureId: 1)
            : ValueListenableBuilder<bool>(
                valueListenable: visible,
                builder: (_, show, _) => show
                    ? const CreatureTemplateSpellView(creatureId: 1)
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

class _FakeCreatureTemplateSpellRepository
    extends CreatureTemplateSpellRepository {
  final copiedKeys = <CreatureTemplateSpellKey>[];
  final destroyedKeys = <CreatureTemplateSpellKey>[];
  final loadedKeys = <CreatureTemplateSpellKey>[];

  @override
  Future<CreatureTemplateSpellKey> copyCreatureTemplateSpell(
    CreatureTemplateSpellKey key,
  ) async {
    copiedKeys.add(key);
    return CreatureTemplateSpellKey(
      creatureID: key.creatureID,
      index: key.index + 10,
    );
  }

  @override
  Future<int> countCreatureTemplateSpells(int creatureID) async => 2;

  @override
  Future<void> destroyCreatureTemplateSpell(
    CreatureTemplateSpellKey key,
  ) async {
    destroyedKeys.add(key);
  }

  @override
  Future<List<BriefCreatureTemplateSpellEntity>> getBriefCreatureTemplateSpells(
    int creatureID, {
    int page = 1,
  }) async => const [
    BriefCreatureTemplateSpellEntity(
      creatureID: 1,
      index: 0,
      spell: 133,
      spellName: '火球术',
      spellSubtext: '等级 1',
      textureFilename: 'Interface\\Icons\\Spell_Fire_FlameBolt',
    ),
    BriefCreatureTemplateSpellEntity(
      creatureID: 1,
      index: 1,
      spell: 116,
      spellName: '寒冰箭',
      spellSubtext: '等级 2',
      textureFilename: 'Interface\\Icons\\Spell_Frost_FrostBolt02',
    ),
  ];

  @override
  Future<CreatureTemplateSpellEntity?> getCreatureTemplateSpell(
    CreatureTemplateSpellKey key,
  ) async {
    loadedKeys.add(key);
    return CreatureTemplateSpellEntity(
      creatureID: key.creatureID,
      index: key.index,
      spell: key.index == 0 ? 133 : 116,
    );
  }
}
