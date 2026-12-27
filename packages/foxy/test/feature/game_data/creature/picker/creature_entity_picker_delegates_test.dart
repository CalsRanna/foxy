import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_spell_data_entity.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_spell_data_repository.dart';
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
    'Creature spell data picker leaves empty slots blank and renders populated slots',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      GetIt.instance.registerSingleton<CreatureSpellDataRepository>(
        _FakeCreatureSpellDataRepository(),
      );
      final controller = IntFieldController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyEntityPicker<BriefCreatureSpellDataEntity>(
              controller: controller,
              delegate: CreatureEntityPickerDelegates.creatureSpellData,
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();

      // Only the two populated spell slots render icon + text; empty slots stay blank.
      expect(find.byType(FoxyIconText), findsNWidgets(2));
      expect(find.byType(FoxyGameAssetIcon), findsNWidgets(2));
      expect(find.text('撕咬'), findsOneWidget);
      expect(find.text('低吼'), findsOneWidget);
      expect(find.text('#12345'), findsOneWidget);
      expect(find.text('-'), findsNothing);

      final iconTexts = tester
          .widgetList<FoxyIconText>(find.byType(FoxyIconText))
          .toList();
      expect(
        iconTexts.map((widget) => (widget.name, widget.iconPath)),
        unorderedEquals([
          ('撕咬', 'Interface\\Icons\\Ability_Racial_Cannibalize'),
          ('低吼', 'Interface\\Icons\\Ability_Physical_Taunt'),
        ]),
      );

      await tester.pumpWidget(const SizedBox());
    },
  );
}

class _FakeCreatureSpellDataRepository extends CreatureSpellDataRepository {
  @override
  Future<int> countCreatureSpellDatas({
    CreatureSpellDataFilter? filter,
  }) async => 3;

  @override
  Future<List<BriefCreatureSpellDataEntity>> getBriefCreatureSpellDatas({
    int page = 1,
    CreatureSpellDataFilter? filter,
  }) async => const [
    BriefCreatureSpellDataEntity(
      id: 1,
      spells0: 17253,
      spells1: 0,
      spells2: 2649,
      spells3: 0,
      spellName1: '撕咬',
      textureFilename1: 'Interface\\Icons\\Ability_Racial_Cannibalize',
      spellName3: '低吼',
      textureFilename3: 'Interface\\Icons\\Ability_Physical_Taunt',
    ),
    BriefCreatureSpellDataEntity(id: 2),
    BriefCreatureSpellDataEntity(id: 3, spells0: 12345),
  ];
}
