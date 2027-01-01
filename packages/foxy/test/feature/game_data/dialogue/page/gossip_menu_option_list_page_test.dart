import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_menu_option_list_page.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/copy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_global_list_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  void registerDependencies(Laconic db, {GossipMenuOptionRepository? repo}) {
    final optionRepo = repo ?? _MenuOptionRepo(db);
    final localeRepo = GossipMenuOptionLocaleRepository();
    final activityService = ActivityLogService(ActivityLogRepository());
    GetIt.instance
      ..registerSingleton(LocaleQuerySettings()..update(localeEnabled: false))
      ..registerSingleton<RouterFacade>(RouterFacade())
      ..registerSingleton<GossipMenuOptionRepository>(optionRepo)
      ..registerSingleton(
        CopyGossipMenuOptionUseCase(
          transaction: DatabaseTransaction(db),
          optionRepository: optionRepo,
          localeRepository: localeRepo,
          activityLogService: activityService,
        ),
      )
      ..registerSingleton(
        DestroyGossipMenuOptionUseCase(
          transaction: DatabaseTransaction(db),
          optionRepository: optionRepo,
          localeRepository: localeRepo,
          activityLogService: activityService,
        ),
      )
      ..registerFactory(GossipMenuOptionGlobalListViewModel.new);
  }

  testWidgets(
    'GossipMenuOptionListPage uses FoxyIntFilterInput for MenuID and ActionMenuID and handles invalid, blank, zero, valid, Enter, and pagination',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final queries = <LaconicQuery>[];
      final db = Laconic(_MenuOptionDriver(), listen: queries.add);
      registerDependencies(db);

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: const Scaffold(body: GossipMenuOptionListPage()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      expect(find.byType(FoxyIntFilterInput), findsNWidgets(2));
      final textInputs = find.byWidgetPredicate(
        (widget) => widget is FoxyStringInput && widget is! FoxyIntFilterInput,
      );
      expect(textInputs, findsOneWidget);

      expect(queries, hasLength(2));
      expect(queries.first.bindings, isEmpty);
      queries.clear();

      final intInputs = find.byType(FoxyIntFilterInput);
      final menuIdInput = find.descendant(
        of: intInputs.at(0),
        matching: find.byType(EditableText),
      );
      final actionMenuIdInput = find.descendant(
        of: intInputs.at(1),
        matching: find.byType(EditableText),
      );
      final optionTextInput = find.descendant(
        of: textInputs,
        matching: find.byType(EditableText),
      );

      // Explicit 0 on ActionMenuID with blank MenuID matches ActionMenuID = 0 only.
      await tester.enterText(menuIdInput, '  ');
      await tester.enterText(actionMenuIdInput, '0');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(queries, hasLength(2));
      expect(queries.first.sql, contains('ActionMenuID'));
      expect(queries.first.bindings, [0]);
      queries.clear();

      expect(find.text('目标菜单 ID 0'), findsOneWidget);
      // Valid MenuID, signed ActionMenuID, and OptionText filter + pagination.
      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      await tester.enterText(menuIdInput, '15');
      await tester.enterText(actionMenuIdInput, '-1');
      await tester.enterText(optionTextInput, 'hello');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(queries, hasLength(2));
      expect(queries.first.bindings, [15, -1, '%hello%']);
      expect(queries.last.bindings, [15, -1, '%hello%', 50, 0]);
      queries.clear();

      await tester.tap(
        find.descendant(
          of: find.byType(FoxyPagination),
          matching: find.text('2'),
        ),
      );
      await tester.pumpAndSettle();
      expect(queries, hasLength(2));
      expect(queries.last.bindings, [15, -1, '%hello%', 50, 50]);
      queries.clear();

      // Pasting letters into MenuID blocks queries and opens the error modal.
      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      await tester.enterText(menuIdInput, 'abc');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(queries, isEmpty);
      expect(find.text('错误'), findsOneWidget);
      expect(find.text('输入格式不正确，请检查后重试'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // Invalid drafts stay in the dialog without replacing applied filters.
      await tester.enterText(menuIdInput, '0');
      await tester.enterText(actionMenuIdInput, 'xyz');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(queries, isEmpty);
      expect(find.text('错误'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(queries, isEmpty);
      expect(find.text('菜单 ID 15'), findsOneWidget);
      expect(find.text('目标菜单 ID -1'), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(FoxyPagination),
          matching: find.text('1'),
        ),
      );
      await tester.pumpAndSettle();
      expect(queries.last.bindings, [15, -1, '%hello%', 50, 0]);
    },
  );

  testWidgets(
    'Unmounting GossipMenuOptionListPage while delete confirm dialog is open skips repository calls',
    (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final db = Laconic(_MenuOptionDriver());
      final repo = _RecordingMenuOptionRepo(db);
      registerDependencies(db, repo: repo);

      final visible = ValueNotifier<bool>(true);
      addTearDown(visible.dispose);

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: Scaffold(
            body: ValueListenableBuilder<bool>(
              valueListenable: visible,
              builder: (_, show, _) => show
                  ? const GossipMenuOptionListPage()
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Talk to me'), findsOneWidget);

      await tester.tapAt(
        tester.getCenter(find.text('Talk to me')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(find.text('确认删除'), findsOneWidget);

      visible.value = false;
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, isEmpty);
    },
  );
}

class _MenuOptionDriver implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    if (sql.toLowerCase().contains('count(')) {
      return [
        LaconicResult.fromMap({'aggregate': 51}),
      ];
    }
    return [
      LaconicResult.fromMap({
        'MenuID': 15,
        'OptionID': 0,
        'OptionType': 1,
        'OptionText': 'Talk to me',
        'ActionMenuID': 20,
      }),
    ];
  }
}

class _MenuOptionRepo extends GossipMenuOptionRepository {
  @override
  final Laconic laconic;

  _MenuOptionRepo(this.laconic);
}

class _RecordingMenuOptionRepo extends GossipMenuOptionRepository {
  @override
  final Laconic laconic;

  final destroyedKeys = <GossipMenuOptionKey>[];

  _RecordingMenuOptionRepo(this.laconic);

  @override
  Future<void> destroyGossipMenuOption(GossipMenuOptionKey key) async {
    destroyedKeys.add(key);
  }
}
