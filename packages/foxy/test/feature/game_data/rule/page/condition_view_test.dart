import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/page/condition/condition_view.dart';
import 'package:foxy/feature/game_data/rule/repository/condition_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeConditionRepository repository;

  setUp(() {
    repository = _FakeConditionRepository();
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
    GetIt.instance.registerSingleton<ActivityLogRepository>(
      _RecordingActivityLogRepository(),
    );
    GetIt.instance.registerSingleton(
      ActivityLogService(_RecordingActivityLogRepository()),
    );
    GetIt.instance.registerSingleton<RouterFacade>(RouterFacade());
    GetIt.instance.registerSingleton<ConditionRepository>(repository);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Switching between normal source 30 and referenceTemplate hides zeroed fields and restores source semantics on return',
    (tester) async {
      final viewModel = ConditionDetailViewModel();
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.sourceTypeController.init(30);
      viewModel.sourceGroupController.init(1);
      viewModel.sourceEntryController.init(200);
      viewModel.sourceIdController.init(300);
      viewModel.elseGroupController.init(4);
      viewModel.conditionTypeController.init(2);
      viewModel.conditionTargetController.init(1);
      viewModel.errorTypeController.init(12);
      viewModel.errorTextIdController.init(3);

      await _pumpConditionView(tester, viewModel);

      // Normal mode for sourceType 30 with sourceGroup 1 (GameObject).
      expect(_formItem('来源类型'), findsOneWidget);
      expect(_formItem('对象类型'), findsOneWidget);
      expect(_formItem('游戏对象'), findsOneWidget);
      expect(_formItem('生成 GUID'), findsOneWidget);
      expect(_formItem('条件目标'), findsOneWidget);
      expect(_formItem('法术失败类型'), findsOneWidget);
      expect(_formItem('自定义错误'), findsOneWidget);
      final targetPickerBefore = tester.widget<FoxyEnumPicker<int>>(
        _enumPicker('条件目标'),
      );
      expect(_resolved(targetPickerBefore.options), {0: '目标 0', 1: '目标 1'});

      // Switch to referenceTemplate mode.
      viewModel.sourceModeController.init(1);
      viewModel.sourceReferenceIdController.init(9);
      await tester.pumpAndSettle();

      expect(_formItem('引用模板 ID'), findsOneWidget);
      expect(_formItem('逻辑分组'), findsOneWidget);
      expect(_formItem('来源类型'), findsNothing);
      expect(_formItem('对象类型'), findsNothing);
      expect(_formItem('游戏对象'), findsNothing);
      expect(_formItem('生成 GUID'), findsNothing);
      expect(_formItem('来源组'), findsNothing);
      expect(_formItem('来源条目'), findsNothing);
      expect(_formItem('来源 ID'), findsNothing);
      expect(_formItem('条件目标'), findsNothing);
      expect(_formItem('法术失败类型'), findsNothing);
      expect(_formItem('自定义错误'), findsNothing);
      expect(_enumPicker('条件目标'), findsNothing);
      expect(find.byWidgetPredicate(_isSourceEntryPicker), findsNothing);

      // Persisting in referenceTemplate mode writes zeroed ignored columns.
      await viewModel.persist();
      final saved = repository.lastStored!;
      expect(saved.sourceTypeOrReferenceId, -9);
      expect(saved.sourceGroup, 0);
      expect(saved.sourceEntry, 0);
      expect(saved.sourceId, 0);
      expect(saved.elseGroup, 4);
      expect(saved.conditionTarget, 0);
      expect(saved.errorType, 0);
      expect(saved.errorTextId, 0);

      // Switch back to normal mode: source semantics and drafts are restored.
      viewModel.sourceModeController.init(0);
      await tester.pumpAndSettle();

      expect(_formItem('来源类型'), findsOneWidget);
      expect(_formItem('对象类型'), findsOneWidget);
      expect(_formItem('游戏对象'), findsOneWidget);
      expect(_formItem('生成 GUID'), findsOneWidget);
      expect(_formItem('条件目标'), findsOneWidget);
      expect(_formItem('法术失败类型'), findsOneWidget);
      expect(_formItem('自定义错误'), findsOneWidget);
      expect(viewModel.sourceGroupController.collect(), 1);
      expect(viewModel.sourceEntryController.collect(), 200);
      expect(viewModel.sourceIdController.collect(), 300);
      expect(viewModel.conditionTargetController.collect(), 1);
      final targetPickerAfter = tester.widget<FoxyEnumPicker<int>>(
        _enumPicker('条件目标'),
      );
      expect(_resolved(targetPickerAfter.options), {0: '目标 0', 1: '目标 1'});

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Switching between SmartAI or Spell source types and referenceTemplate clears stale pickers and restores target options',
    (tester) async {
      final viewModel = ConditionDetailViewModel();
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.sourceTypeController.init(22);
      viewModel.conditionTypeController.init(2);

      await _pumpConditionView(tester, viewModel);

      expect(_formItem('SmartAI 事件'), findsOneWidget);
      expect(_formItem('SmartAI/GUID'), findsOneWidget);
      expect(_formItem('SmartAI 类型'), findsOneWidget);
      expect(
        _resolved(
          tester.widget<FoxyEnumPicker<int>>(_enumPicker('条件目标')).options,
        ),
        const {0: '目标 0', 1: '目标 1', 2: '目标 2'},
      );

      // Switch to referenceTemplate: SmartAI labels and target picker vanish.
      viewModel.sourceModeController.init(1);
      await tester.pumpAndSettle();
      expect(_formItem('SmartAI 事件'), findsNothing);
      expect(_formItem('SmartAI/GUID'), findsNothing);
      expect(_formItem('SmartAI 类型'), findsNothing);
      expect(_formItem('条件目标'), findsNothing);

      // Switch back to normal mode and switch source type to Spell (17).
      viewModel.sourceModeController.init(0);
      await tester.pumpAndSettle();
      expect(_formItem('SmartAI 事件'), findsOneWidget);
      expect(_formItem('SmartAI 类型'), findsOneWidget);
      expect(
        _resolved(
          tester.widget<FoxyEnumPicker<int>>(_enumPicker('条件目标')).options,
        ),
        const {0: '目标 0', 1: '目标 1', 2: '目标 2'},
      );

      viewModel.sourceTypeController.init(17);
      await tester.pumpAndSettle();
      expect(_formItem('法术 ID'), findsOneWidget);
      expect(find.byWidgetPredicate(_isSourceEntryPicker), findsOneWidget);

      // Switch to referenceTemplate again: spell entry picker is gone.
      viewModel.sourceModeController.init(1);
      await tester.pumpAndSettle();
      expect(_formItem('法术 ID'), findsNothing);
      expect(find.byWidgetPredicate(_isSourceEntryPicker), findsNothing);

      await tester.pumpWidget(const SizedBox());
    },
  );
}

Finder _enumPicker(String title) => find.byWidgetPredicate(
  (widget) => widget is FoxyEnumPicker<int> && widget.title == title,
);

Finder _formItem(String label) => find.byWidgetPredicate(
  (widget) => widget is FoxyFormItem && widget.label == label,
);

bool _isSourceEntryPicker(Widget widget) =>
    widget is FoxyEntityPicker && widget.placeholder == 'SourceEntry';

Future<void> _pumpConditionView(
  WidgetTester tester,
  ConditionDetailViewModel viewModel,
) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(body: ConditionView(viewModel: viewModel)),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Map<int, String> _resolved(Map<int, FoxyMessage> options) => {
  for (final entry in options.entries)
    entry.key: FoxyTexts.chinese.resolve(entry.value),
};

class _FakeConditionRepository extends ConditionRepository {
  ConditionEntity? lastStored;

  @override
  Future<ConditionEntity> createCondition() async => const ConditionEntity();

  @override
  Future<void> storeCondition(ConditionEntity condition) async {
    lastStored = condition;
  }

  @override
  Future<void> updateCondition(
    ConditionKey originalKey,
    ConditionEntity condition,
  ) async {
    lastStored = condition;
  }
}

class _RecordingActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}
