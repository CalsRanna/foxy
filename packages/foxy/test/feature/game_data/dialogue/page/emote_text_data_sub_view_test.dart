import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_data_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_data_sub_view.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_detail_page.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_data_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_data_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeEmoteTextRepository emoteTextRepo;
  late _FakeEmoteTextDataRepository emoteTextDataRepo;
  late EventBus eventBus;

  setUp(() {
    emoteTextRepo = _FakeEmoteTextRepository(
      const EmoteTextEntity(id: 1, name: 'WAVE', emoteId: 3, emoteText0: 100),
    );
    emoteTextDataRepo = _FakeEmoteTextDataRepository({
      100: const EmoteTextDataEntity(
        id: 100,
        textLangZhCN: '你向大家挥手。',
        textLangEnUS: 'You wave at everyone.',
      ),
    });
    eventBus = EventBus(sync: true);
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    GetIt.instance.registerSingleton<EventBus>(eventBus);
    GetIt.instance.registerSingleton<ActivityLogRepository>(
      _RecordingActivityLogRepository(),
    );
    GetIt.instance.registerSingleton(
      ActivityLogService(_RecordingActivityLogRepository()),
    );
    GetIt.instance.registerSingleton<RouterFacade>(RouterFacade());
    GetIt.instance.registerSingleton<EmoteTextRepository>(emoteTextRepo);
    GetIt.instance.registerSingleton<EmoteTextDataRepository>(
      emoteTextDataRepo,
    );
    GetIt.instance.registerFactory(() => EmoteTextDetailViewModel());
    GetIt.instance.registerFactory(() => EmoteTextDataDetailViewModel());
  });

  tearDown(() async {
    eventBus.destroy();
    await GetIt.instance.reset();
  });

  testWidgets(
    'Invalid slot draft on Tab 0 shows recoverable error on Tab 1 and recovers after fixing and switching back',
    (tester) async {
      await _pumpApp(tester, const EmoteTextDetailPage(emoteTextKey: 1));

      // Enter an invalid integer into EmoteText0 on Tab 0.
      final slot0Input = find.byWidgetPredicate(
        (widget) =>
            widget is FoxyEntityPicker && widget.placeholder == 'EmoteText0',
      );
      expect(slot0Input, findsOneWidget);
      await tester.enterText(
        find.descendant(of: slot0Input, matching: find.byType(EditableText)),
        'abc',
      );
      await tester.pump();

      // Switch to Tab 1: catches FormatException cleanly without crashing.
      await tester.tap(find.text('文本内容'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('错误'), findsOneWidget);
      expect(find.textContaining('加载失败'), findsOneWidget);

      // Dismiss error dialog and switch back to Tab 0.
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('基本信息'));
      await tester.pumpAndSettle();

      // Fix EmoteText0 back to 100 and switch to Tab 1 again.
      await tester.enterText(
        find.descendant(of: slot0Input, matching: find.byType(EditableText)),
        '100',
      );
      await tester.pump();
      await tester.tap(find.text('文本内容'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('错误'), findsNothing);
      expect(find.text('EmoteText0'), findsOneWidget);
      expect(find.text('你向大家挥手。'), findsOneWidget);
      expect(find.text('You wave at everyone.'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Sub-table actions do not commit unsaved main-form edits while same-ID text edits still succeed',
    (tester) async {
      await _pumpApp(tester, const EmoteTextDetailPage(emoteTextKey: 1));

      // Modify Name on Tab 0 without saving.
      final nameInput = find.byWidgetPredicate(
        (widget) =>
            widget is ShadInput &&
            (widget.placeholder as Text?)?.data == 'Name',
      );
      await tester.enterText(
        find.descendant(of: nameInput, matching: find.byType(EditableText)),
        'UNSAVED_DRAFT',
      );
      await tester.pump();

      // Switch to Tab 1.
      await tester.tap(find.text('文本内容'));
      await tester.pumpAndSettle();
      expect(find.text('你向大家挥手。'), findsOneWidget);

      // 1) Creating a new slot is blocked before opening dialog or persisting.
      await tester.tap(find.widgetWithText(ShadButton, '新增'));
      await tester.pumpAndSettle();
      expect(find.text('错误'), findsOneWidget);
      expect(find.textContaining('未保存修改'), findsOneWidget);
      expect(emoteTextRepo.updateCount, 0);
      expect(emoteTextDataRepo.storeCount, 0);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // 2) Clearing a slot is blocked before persisting or destroying.
      await _openContextMenuOnText(tester, '你向大家挥手。');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(find.text('错误'), findsOneWidget);
      expect(find.textContaining('未保存修改'), findsOneWidget);
      expect(emoteTextRepo.updateCount, 0);
      expect(emoteTextDataRepo.destroyCount, 0);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // 3) Editing existing slot with a changed ID is blocked pre-write.
      await _openContextMenuOnText(tester, '你向大家挥手。');
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();
      final idInput = find.descendant(
        of: find.byType(ShadDialog),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is FoxyNumberInput<int> && widget.placeholder == 'ID',
        ),
      );
      await tester.enterText(
        find.descendant(of: idInput, matching: find.byType(EditableText)),
        '200',
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '更新'));
      await tester.pumpAndSettle();
      expect(find.text('错误'), findsOneWidget);
      expect(emoteTextDataRepo.updateCount, 0);
      expect(emoteTextRepo.updateCount, 0);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // 4) Keeping the same ID and updating flags persists only child data.
      await tester.enterText(
        find.descendant(of: idInput, matching: find.byType(EditableText)),
        '100',
      );
      final flagsInput = find.descendant(
        of: find.byType(ShadDialog),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is FoxyNumberInput<int> &&
              widget.placeholder == 'Text_lang_Flags',
        ),
      );
      await tester.enterText(
        find.descendant(of: flagsInput, matching: find.byType(EditableText)),
        '7',
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '更新'));
      await tester.pumpAndSettle();
      expect(emoteTextDataRepo.updateCount, 1);
      expect(emoteTextDataRepo.records[100]!.textLangFlags, 7);
      expect(emoteTextRepo.updateCount, 0);
      expect(emoteTextRepo.stored.name, 'WAVE');

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Clean main form supports creating, rebinding, and clearing slots and rolls back slot controller on parent failure',
    (tester) async {
      final vm = EmoteTextDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);
      vm.markClean();

      await _pumpApp(tester, EmoteTextDataSubView(emoteTextViewModel: vm));
      expect(find.text('你向大家挥手。'), findsOneWidget);

      // 1) Create into next empty slot (EmoteText1 -> ID 101).
      await tester.tap(find.widgetWithText(ShadButton, '新增'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '保存'));
      await tester.pumpAndSettle();
      expect(emoteTextDataRepo.storeCount, 1);
      expect(emoteTextRepo.stored.emoteText1, 101);
      expect(vm.slotIds[1], 101);
      vm.markClean();

      // 2) Rebind EmoteText0 from 100 to 200.
      await _openContextMenuOnText(tester, '你向大家挥手。');
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();
      final idInput = find.descendant(
        of: find.byType(ShadDialog),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is FoxyNumberInput<int> && widget.placeholder == 'ID',
        ),
      );
      await tester.enterText(
        find.descendant(of: idInput, matching: find.byType(EditableText)),
        '200',
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '更新'));
      await tester.pumpAndSettle();
      expect(emoteTextRepo.stored.emoteText0, 200);
      expect(emoteTextDataRepo.records.containsKey(200), isTrue);
      expect(vm.slotIds[0], 200);
      vm.markClean();

      // 3) Parent persist failure during clear restores slot controller and skips destroySlotData.
      emoteTextRepo.failNextUpdate = true;
      await _openContextMenuOnText(tester, '你向大家挥手。');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();
      expect(find.text('错误'), findsOneWidget);
      expect(vm.slotIds[0], 200);
      expect(emoteTextDataRepo.destroyCount, 0);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      vm.markClean();

      // 4) Normal clear sets EmoteText0 to 0 and destroys data 200.
      await _openContextMenuOnText(tester, '你向大家挥手。');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();
      expect(emoteTextRepo.stored.emoteText0, 0);
      expect(emoteTextDataRepo.destroyCount, 1);
      expect(emoteTextDataRepo.records.containsKey(200), isFalse);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Unmounting EmoteTextDataSubView while delete confirm dialog is open does not mutate after confirm',
    (tester) async {
      final vm = EmoteTextDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);
      vm.markClean();
      final showSubView = ValueNotifier<bool>(true);
      addTearDown(showSubView.dispose);

      await _pumpApp(
        tester,
        ValueListenableBuilder<bool>(
          valueListenable: showSubView,
          builder: (_, visible, _) => visible
              ? EmoteTextDataSubView(emoteTextViewModel: vm)
              : const SizedBox.shrink(),
        ),
      );

      await _openContextMenuOnText(tester, '你向大家挥手。');
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(find.text('确认删除'), findsOneWidget);

      // Unmount the sub-view before confirming.
      showSubView.value = false;
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(emoteTextRepo.updateCount, 0);
      expect(emoteTextDataRepo.destroyCount, 0);
    },
  );
}

Future<void> _openContextMenuOnText(WidgetTester tester, String text) async {
  final target = find.text(text).first;
  final center = tester.getCenter(target);
  await tester.tapAt(center, buttons: kSecondaryMouseButton);
  await tester.pumpAndSettle();
}

Future<void> _pumpApp(WidgetTester tester, Widget body) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(body: body),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

class _FakeEmoteTextDataRepository extends EmoteTextDataRepository {
  final Map<int, EmoteTextDataEntity> records;
  int nextId = 101;
  int storeCount = 0;
  int updateCount = 0;
  int destroyCount = 0;

  _FakeEmoteTextDataRepository(Map<int, EmoteTextDataEntity> initial)
    : records = Map.of(initial);

  @override
  Future<EmoteTextDataEntity> createEmoteTextData() async =>
      EmoteTextDataEntity(id: nextId);

  @override
  Future<void> destroyEmoteTextData(int key) async {
    destroyCount++;
    records.remove(key);
  }

  @override
  Future<EmoteTextDataEntity?> getEmoteTextData(int key) async => records[key];

  @override
  Future<Map<int, EmoteTextDataEntity>> getEmoteTextDatasByIds(
    Iterable<int> ids,
  ) async {
    return {
      for (final id in ids)
        if (records.containsKey(id)) id: records[id]!,
    };
  }

  @override
  Future<int> storeEmoteTextData(EmoteTextDataEntity entity) async {
    storeCount++;
    final id = entity.id > 0 ? entity.id : nextId++;
    records[id] = entity.copyWith(id: id);
    if (id >= nextId) nextId = id + 1;
    return id;
  }

  @override
  Future<void> updateEmoteTextData(
    int originalKey,
    EmoteTextDataEntity entity,
  ) async {
    updateCount++;
    records.remove(originalKey);
    records[entity.id] = entity;
  }
}

class _FakeEmoteTextRepository extends EmoteTextRepository {
  EmoteTextEntity stored;
  int updateCount = 0;
  bool failNextUpdate = false;

  _FakeEmoteTextRepository(this.stored);

  @override
  Future<EmoteTextEntity?> getEmoteText(int key) async =>
      stored.id == key ? stored : null;

  @override
  Future<void> updateEmoteText(int originalKey, EmoteTextEntity entity) async {
    updateCount++;
    if (failNextUpdate) {
      failNextUpdate = false;
      throw StateError('parent update failed');
    }
    stored = entity;
  }
}

class _RecordingActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}
