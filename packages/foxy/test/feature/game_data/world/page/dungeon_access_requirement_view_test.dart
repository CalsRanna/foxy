import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_requirement_entity.dart';
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_requirement_view.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_requirement_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_requirement_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'changing the type switches the target picker and preserves the owner and typed ID',
    (tester) async {
      addTearDown(GetIt.instance.reset);
      GetIt.instance
        ..registerSingleton(FoxyStateViewModel())
        ..registerSingleton<DungeonAccessRequirementRepository>(
          _EmptyRequirements(),
        );
      final vm = DungeonAccessRequirementLinkedListViewModel();
      GetIt.instance.registerFactory(() => vm);
      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: const Scaffold(
            body: DungeonAccessRequirementView(dungeonAccessId: 18),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('暂无数据'), findsOneWidget);
      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is FoxyNumberInput<int> &&
              w.controller == vm.dungeonAccessIdController,
        ),
        findsOneWidget,
      );
      vm.requirementIdController.init(42);
      for (final entry in {
        0: WorldEntityPickerDelegates.achievement,
        1: QuestEntityPickerDelegates.questTemplate,
        2: ItemEntityPickerDelegates.itemTemplate,
      }.entries) {
        vm.requirementTypeController.init(entry.key);
        await tester.pumpAndSettle();
        final pickers = tester.widgetList<FoxyEntityPicker>(
          find.byWidgetPredicate((w) => w is FoxyEntityPicker),
        );
        expect(pickers.single.delegate, entry.value);
        expect(vm.dungeonAccessIdController.collect(), 18);
        expect(vm.requirementIdController.collect(), 42);
      }
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(vm.items.value, isEmpty);
      expect(find.text('新增准入条件'), findsNothing);
    },
  );
}

class _EmptyRequirements extends DungeonAccessRequirementRepository {
  @override
  Future<int> countDungeonAccessRequirements(int dungeonAccessId) async => 0;

  @override
  Future<List<BriefDungeonAccessRequirementEntity>>
  getBriefDungeonAccessRequirements(
    int dungeonAccessId, {
    int page = 1,
  }) async => [];
}
