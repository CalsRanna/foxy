import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_cast_spell_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_cast_spell_view.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_cast_spell_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_cast_spell_linked_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  test('Editing a login spell preserves its original note key', () async {
    final repository = _FakePlayerCreateInfoCastSpellRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton<PlayerCreateInfoCastSpellRepository>(repository);
    final editor = PlayerCreateInfoCastSpellLinkedListViewModel();
    addTearDown(editor.dispose);
    await editor.initSignals(
      linkKey: const PlayerCreateInfoKey(race: 1, class_: 1),
    );

    for (final note in [null, '', 'old']) {
      final key = PlayerCreateInfoCastSpellKey(
        raceMask: 1,
        classMask: 1,
        spell: 2061,
        note: note,
      );
      await editor.edit(key);
      editor.noteController.controller.clear();
      await editor.persist();
      expect(repository.originalKey, key);
      expect(repository.saved!.note, note == '' ? '' : null);
    }
  });

  testWidgets(
    'The initial cast spell table shows a name column with spell icons',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      GetIt.instance.registerSingleton<PlayerCreateInfoCastSpellRepository>(
        _FakePlayerCreateInfoCastSpellRepository(),
      );
      GetIt.instance.registerFactory(
        () => PlayerCreateInfoCastSpellLinkedListViewModel(),
      );

      await tester.pumpWidget(
        const ShadApp(
          home: Scaffold(
            body: PlayerCreateInfoCastSpellView(race: 1, playerClass: 1),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(tester.takeException(), isNull);

      expect(find.text('法术名称'), findsOneWidget);
      final iconText = tester.widget<FoxyIconText>(find.byType(FoxyIconText));
      expect(iconText.iconPath, 'Interface\\Icons\\Spell_Holy_FlashHeal');
      expect(iconText.name, '快速治疗');
    },
  );
}

class _FakePlayerCreateInfoCastSpellRepository
    extends PlayerCreateInfoCastSpellRepository {
  PlayerCreateInfoCastSpellKey? originalKey;
  PlayerCreateInfoCastSpellEntity? saved;

  @override
  Future<int> countPlayerCreateInfoCastSpells(
    int race,
    int playerClass,
  ) async => 1;

  @override
  Future<List<BriefPlayerCreateInfoCastSpellEntity>>
  getBriefPlayerCreateInfoCastSpells(
    int race,
    int playerClass, {
    int page = 1,
  }) async => const [
    BriefPlayerCreateInfoCastSpellEntity(
      raceMask: 1,
      classMask: 1,
      spell: 2061,
      spellName: '快速治疗',
      textureFilename: 'Interface\\Icons\\Spell_Holy_FlashHeal',
    ),
  ];

  @override
  Future<PlayerCreateInfoCastSpellEntity?> getPlayerCreateInfoCastSpell(
    PlayerCreateInfoCastSpellKey key,
  ) async => PlayerCreateInfoCastSpellEntity(
    raceMask: key.raceMask,
    classMask: key.classMask,
    spell: key.spell,
    note: key.note,
  );

  @override
  Future<void> updatePlayerCreateInfoCastSpell(
    PlayerCreateInfoCastSpellKey originalKey,
    PlayerCreateInfoCastSpellEntity entity,
  ) async {
    this.originalKey = originalKey;
    saved = entity;
  }
}
