import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_option_view.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_menu_option_detail_view.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/copy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/save_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeGossipMenuOptionRepository optionRepo;
  late _FakeGossipMenuRepository menuRepo;

  setUp(() {
    optionRepo = _FakeGossipMenuOptionRepository();
    menuRepo = _FakeGossipMenuRepository();
    final localeRepo = GossipMenuOptionLocaleRepository();
    final transaction = _PassthroughTransaction();
    final bus = EventBus();
    addTearDown(bus.destroy);
    final activityLog = ActivityLogService(ActivityLogRepository(), bus);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(FoxyStateViewModel())
      ..registerSingleton<GossipMenuOptionRepository>(optionRepo)
      ..registerSingleton<GossipMenuOptionLocaleRepository>(localeRepo)
      ..registerSingleton<GossipMenuRepository>(menuRepo)
      ..registerSingleton(
        SaveGossipMenuOptionUseCase(
          transaction: transaction,
          optionRepository: optionRepo,
          localeRepository: localeRepo,
          activityLogService: activityLog,
        ),
      )
      ..registerSingleton(
        CopyGossipMenuOptionUseCase(
          transaction: transaction,
          optionRepository: optionRepo,
          localeRepository: localeRepo,
          activityLogService: activityLog,
        ),
      )
      ..registerSingleton(
        DestroyGossipMenuOptionUseCase(
          transaction: transaction,
          optionRepository: optionRepo,
          localeRepository: localeRepo,
          activityLogService: activityLog,
        ),
      )
      ..registerFactory(GossipMenuOptionLinkedListViewModel.new);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'GossipMenuOptionDetailView uses gossipMenu picker for MenuID with select/cancel/save consistency',
    (tester) async {
      final vm = GossipMenuOptionDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals();

      await _pump(tester, GossipMenuOptionDetailView(viewModel: vm));

      final menuPicker = _picker('MenuID');
      expect(menuPicker, findsOneWidget);
      expect(
        tester.widget<FoxyEntityPicker>(menuPicker).delegate,
        same(DialogueEntityPickerDelegates.gossipMenu),
      );

      final searchBtn = find.descendant(
        of: menuPicker,
        matching: find.byIcon(LucideIcons.search),
      );
      await tester.tap(searchBtn);
      await tester.pumpAndSettle();
      await tester.tap(find.text('暴风城卫兵对话'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      await tester.tap(searchBtn);
      await tester.pumpAndSettle();
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('铁炉堡旅店对话'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消').last);
      await tester.pumpAndSettle();

      await vm.persist();
      expect(optionRepo.stored?.menuId, 301);
    },
  );

  testWidgets(
    'GossipMenuOptionView dialog uses gossipMenu picker for MenuID and saves selected ID',
    (tester) async {
      await _pump(tester, const GossipMenuOptionView(menuId: 301));

      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();

      final menuPicker = _picker('MenuID');
      expect(menuPicker, findsOneWidget);
      expect(
        tester.widget<FoxyEntityPicker>(menuPicker).delegate,
        same(DialogueEntityPickerDelegates.gossipMenu),
      );

      final searchBtn = find.descendant(
        of: menuPicker,
        matching: find.byIcon(LucideIcons.search),
      );
      await tester.tap(searchBtn);
      await tester.pumpAndSettle();
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('铁炉堡旅店对话'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();

      expect(optionRepo.stored?.menuId, 302);
    },
  );
}

Finder _picker(String placeholder) => find.byWidgetPredicate(
  (w) => w is FoxyEntityPicker && w.placeholder == placeholder,
);

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

class _FakeGossipMenuOptionRepository extends GossipMenuOptionRepository {
  GossipMenuOptionEntity? stored;

  @override
  Future<int> countGossipMenuOptions(int menuId) async => 0;

  @override
  Future<GossipMenuOptionEntity> createGossipMenuOption(int menuId) async =>
      GossipMenuOptionEntity(menuId: menuId, optionId: 1);

  @override
  Future<List<BriefGossipMenuOptionEntity>> getBriefGossipMenuOptions(
    int menuId, {
    int page = 1,
  }) async => const [];

  @override
  Future<GossipMenuOptionKey> storeGossipMenuOption(
    GossipMenuOptionEntity entity,
  ) async {
    stored = entity;
    return GossipMenuOptionKey.fromEntity(entity);
  }
}

class _FakeGossipMenuRepository extends GossipMenuRepository {
  static const _rows = <BriefGossipMenuEntity>[
    BriefGossipMenuEntity(menuId: 301, textId: 10, textLocale00: '暴风城卫兵对话'),
    BriefGossipMenuEntity(menuId: 302, textId: 11, textLocale00: '铁炉堡旅店对话'),
  ];

  @override
  Future<int> countGossipMenus({GossipMenuFilter? filter}) async =>
      _filtered(filter).length;

  @override
  Future<List<BriefGossipMenuEntity>> getBriefGossipMenus({
    int page = 1,
    GossipMenuFilter? filter,
  }) async => _filtered(filter);

  List<BriefGossipMenuEntity> _filtered(GossipMenuFilter? filter) => _rows
      .where(
        (e) =>
            filter == null || filter.menuId == 0 || e.menuId == filter.menuId,
      )
      .toList();
}

final class _PassthroughTransaction extends DatabaseTransaction {
  @override
  Future<T> execute<T>(Future<T> Function() action) => action();
}
