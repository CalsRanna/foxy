import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_text_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_text/creature_text_list_page.dart';
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_list_page.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_point_repository.dart';
import 'package:foxy/feature/game_data/dialogue/page/broadcast_text/broadcast_text_list_page.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_option_view.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_menu_option_list_page.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/repository/broadcast_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/repository/lock_repository.dart';
import 'package:foxy/feature/game_data/rule/page/disable/disable_list_page.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/entity_smart_script_view.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_list_page.dart';
import 'package:foxy/feature/game_data/rule/repository/disable_repository.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_requirement_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_list_page.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_requirement_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../database_editing/recording_driver.dart';

void main() {
  late ValueNotifier<FoxyTexts> edition;

  setUp(() {
    edition = ValueNotifier(FoxyTexts.chinese);
    DI.ensureInitialized();
    GetIt.instance
      ..pushNewScope()
      ..registerSingleton<CreatureTextRepository>(_CreatureTextRepository())
      ..registerSingleton<WaypointDataPointRepository>(
        _WaypointDataPointRepository(),
      )
      ..registerSingleton<BroadcastTextRepository>(_BroadcastTextRepository())
      ..registerSingleton<GossipMenuOptionRepository>(
        _GossipMenuOptionRepository(),
      )
      ..registerSingleton<DisableRepository>(_DisableRepository())
      ..registerSingleton<SmartScriptRepository>(_SmartScriptRepository())
      ..registerSingleton<GameEventRepository>(_GameEventRepository())
      ..registerSingleton<DungeonAccessRequirementRepository>(
        _DungeonAccessRequirementRepository(),
      )
      ..registerSingleton<LockRepository>(_LockRepository());
  });
  tearDown(() async {
    edition.dispose();
    await GetIt.instance.reset();
  });

  Future<void> show(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ValueListenableBuilder(
        valueListenable: edition,
        builder: (_, texts, child) =>
            FoxyTextScope(texts: texts, child: child!),
        child: ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(body: page),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final (page, labels) in const <(Widget, List<String>)>[
    (CreatureTextListPage(), ['说话（生物）']),
    (WaypointDataListPage(), ['行走']),
    (BroadcastTextListPage(), ['全语言']),
    (GossipMenuOptionListPage(), ['无']),
    (DisableListPage(), ['法术']),
    (SmartScriptListPage(), ['战斗中定时触发（UPDATE_IC）', '播放台词（TALK）', '无目标（NONE）']),
    (GameEventListPage(), ['普通事件']),
    (CreatureTemplateTextView(creatureId: 1), ['说话（生物）']),
    (
      EntitySmartScriptView(entryOrGuid: 1, sourceType: 0),
      ['战斗中定时触发（UPDATE_IC）', '播放台词（TALK）', '无目标（NONE）'],
    ),
    (GossipMenuOptionView(menuId: 1), ['白色气泡', '无']),
    (DungeonAccessRequirementView(dungeonAccessId: 1), ['成就', '双方']),
  ]) {
    testWidgets('${page.runtimeType} updates enum cells on language changes', (
      tester,
    ) async {
      await show(tester, page);
      for (final label in labels) {
        expect(find.text(label), findsWidgets);
      }
      edition.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      for (final label in labels) {
        final translated = FoxyTexts.english.definition(label);
        expect(translated, isNot(label));
        expect(find.text(translated), findsWidgets);
        expect(find.text(label), findsNothing);
      }
      if (page is SmartScriptListPage) {
        expect(find.text('Entry or GUID'), findsOneWidget);
        expect(find.text('Index'), findsOneWidget);
      }
      if (page is BroadcastTextListPage) {
        expect(find.text('行走'), findsOneWidget);
      }
    });
  }

  void checkPicker<T>(
    FoxyEntityPickerDelegate<T> picker,
    List<String> expected,
  ) {
    testWidgets('Open ${picker.runtimeType} picker updates only fixed labels', (
      tester,
    ) async {
      final controller = IntFieldController()..init(0);
      addTearDown(controller.dispose);
      await show(
        tester,
        Center(
          child: FoxyEntityPicker(controller: controller, delegate: picker),
        ),
      );
      await tester.tap(find.byType(FoxyIconButton));
      await tester.pumpAndSettle();
      edition.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      for (final name in expected) {
        expect(find.text(name), findsWidgets);
      }
    });
  }

  checkPicker(DialogueEntityPickerDelegates.broadcastText, ['Universal', '行走']);
  checkPicker(ReferenceEntityPickerDelegates.lock, [
    'Lock type',
    'Lockpicking',
  ]);
}

class _BroadcastTextRepository extends BroadcastTextRepository
    with _SampleRows {}

class _CreatureTextRepository extends CreatureTextRepository with _SampleRows {}

class _DisableRepository extends DisableRepository with _SampleRows {}

class _DungeonAccessRequirementRepository
    extends DungeonAccessRequirementRepository
    with _SampleRows {}

class _GameEventRepository extends GameEventRepository with _SampleRows {}

class _GossipMenuOptionRepository extends GossipMenuOptionRepository
    with _SampleRows {}

class _LockRepository extends LockRepository with _SampleRows {}

class _RowDriver extends RecordingDriver {
  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async => [
    LaconicResult.fromMap(
      sql.toLowerCase().contains('count(')
          ? {'aggregate': 1}
          : {
              'ID': 1,
              'id': 1,
              'entry': 1,
              'CreatureID': 1,
              'MenuID': 1,
              'entryorguid': 1,
              'action_type': 1,
              'Type0': 2,
              'Index0': 1,
              'MaleText': '行走',
            },
    ),
  ];
}

mixin _SampleRows on RepositoryMixin {
  @override
  final laconic = Laconic(_RowDriver());
}

class _SmartScriptRepository extends SmartScriptRepository with _SampleRows {}

class _WaypointDataPointRepository extends WaypointDataPointRepository
    with _SampleRows {}
