import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/page/condition/condition_view.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_view.dart';
import 'package:foxy/feature/game_data/rule/repository/condition_repository.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_view.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Rendering behavior of three dynamic integer fields: the sealed spec
/// drives the four existing components, and FoxyIntEnumInput's list icon
/// no longer appears.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
    GetIt.instance.registerSingleton<ActivityLogRepository>(
      _RecordingActivityLogRepository(),
    );
    GetIt.instance.registerSingleton<RouterFacade>(RouterFacade());
    GetIt.instance.registerSingleton(
      ActivityLogService(_RecordingActivityLogRepository()),
    );
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets('Trap GameObject Data4 renders as a ShadSelect', (tester) async {
    GetIt.instance.registerSingleton<GameObjectTemplateRepository>(
      _FakeGameObjectTemplateRepository(),
    );
    final viewModel = GameObjectTemplateDetailViewModel();
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();
    viewModel.typeController.init(6);

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(body: GameObjectTemplateView(viewModel: viewModel)),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    // Data4 = trap type (select); value 0 shows "no despawn after cast".
    expect(find.text('陷阱类型'), findsOneWidget);
    expect(find.text('触发后不消失'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'GameObject references and numbers still use EntityPicker and NumberInput',
    (tester) async {
      GetIt.instance.registerSingleton<GameObjectTemplateRepository>(
        _FakeGameObjectTemplateRepository(),
      );
      final viewModel = GameObjectTemplateDetailViewModel();
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.typeController.init(6);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: GameObjectTemplateView(viewModel: viewModel)),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      // Data0 = lock ID (reference), Data2 = auto-close time (number).
      expect(find.text('锁 ID'), findsOneWidget);
      expect(find.bySubtype<FoxyEntityPicker>(), findsWidgets);
      expect(find.byType(FoxyNumberInput<int>), findsWidgets);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('Condition type 2 Value3 renders as a ShadSelect', (
    tester,
  ) async {
    GetIt.instance.registerSingleton<ConditionRepository>(
      _FakeConditionRepository(),
    );
    final viewModel = ConditionDetailViewModel();
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();
    viewModel.conditionTypeController.init(2);
    viewModel.conditionValue3Controller.init(1);

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(body: ConditionView(viewModel: viewModel)),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    // Value3 = contains bank (enum); value 1 shows "Yes"; other enum
    // fields are 0.
    expect(find.text('包含银行'), findsOneWidget);
    expect(find.text('是'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'SmartScript action 29 renders its alive-state parameter as a ShadSelect',
    (tester) async {
      GetIt.instance.registerSingleton<SmartScriptRepository>(
        _FakeSmartScriptRepository(),
      );
      final viewModel = SmartScriptDetailViewModel();
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.actionTypeController.init(29);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: SmartScriptView(viewModel: viewModel)),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      // param6 = alive state (select); value 0 requires target alive.
      expect(find.text('目标存活要求'), findsOneWidget);
      expect(find.text('必须存活'), findsOneWidget);
      // The event-phase mask and event flags remain FlagPickers.
      expect(find.byType(FoxyFlagPicker), findsWidgets);

      await tester.pumpWidget(const SizedBox());
    },
  );
}

class _FakeConditionRepository extends ConditionRepository {
  @override
  Future<ConditionEntity> createCondition() async => const ConditionEntity();
}

class _FakeGameObjectTemplateRepository extends GameObjectTemplateRepository {
  @override
  Future<GameObjectTemplateEntity> createGameObjectTemplate() async =>
      const GameObjectTemplateEntity();
}

class _FakeSmartScriptRepository extends SmartScriptRepository {
  @override
  Future<SmartScriptEntity> createSmartScript({
    int entryOrGuid = 0,
    int sourceType = 0,
  }) async => const SmartScriptEntity();
}

class _RecordingActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}
