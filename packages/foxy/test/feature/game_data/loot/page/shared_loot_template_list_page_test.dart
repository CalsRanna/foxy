import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/page/creature_loot_template/creature_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/page/game_object_loot_template/game_object_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/page/pickpocketing_loot_template/pickpocketing_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/page/skinning_loot_template/skinning_loot_template_list_page.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_global_list_view_model.dart';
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

  final cases = <(SharedLootKind, Widget)>[
    (SharedLootKind.creature, const CreatureLootTemplateListPage()),
    (SharedLootKind.gameObject, const GameObjectLootTemplateListPage()),
    (SharedLootKind.pickpocketing, const PickpocketingLootTemplateListPage()),
    (SharedLootKind.skinning, const SkinningLootTemplateListPage()),
  ];

  for (final (kind, pageWidget) in cases) {
    testWidgets(
      '${kind.name} uses FoxyIntFilterInput for Entry and handles invalid, blank, zero, valid, Enter, reset, and pagination',
      (tester) async {
        tester.view.physicalSize = const Size(1600, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final queries = <LaconicQuery>[];
        final db = Laconic(_LootListDriver(), listen: queries.add);

        GetIt.instance
          ..registerSingleton(
            LocaleQuerySettings()..update(localeEnabled: false),
          )
          ..registerSingleton<RouterFacade>(RouterFacade())
          ..registerSingleton<CreatureLootTemplateRepository>(_CreatureRepo(db))
          ..registerSingleton<GameObjectLootTemplateRepository>(
            _GameObjectRepo(db),
          )
          ..registerSingleton<PickpocketingLootTemplateRepository>(
            _PickpocketingRepo(db),
          )
          ..registerSingleton<SkinningLootTemplateRepository>(_SkinningRepo(db))
          ..registerFactoryParam<
            SharedLootGlobalListViewModel,
            SharedLootKind,
            void
          >((lootKind, _) => SharedLootGlobalListViewModel(kind: lootKind));

        await tester.pumpWidget(
          ShadApp(
            navigatorKey: FoxyRouter.router.navigatorKey,
            home: Scaffold(body: pageWidget),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(FoxyIntFilterInput), findsOneWidget);
        final textInputs = find.byWidgetPredicate(
          (widget) =>
              widget is FoxyStringInput && widget is! FoxyIntFilterInput,
        );
        expect(textInputs, findsOneWidget);

        // Initial load executes unfiltered count + page 1 list.
        expect(queries, hasLength(2));
        expect(queries.first.bindings, isEmpty);
        queries.clear();

        final entryInput = find.descendant(
          of: find.byType(FoxyIntFilterInput),
          matching: find.byType(EditableText),
        );
        final nameInput = find.descendant(
          of: textInputs,
          matching: find.byType(EditableText),
        );

        // Blank Entry + Enter executes unfiltered query.
        await tester.enterText(entryInput, '   ');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(queries, hasLength(2));
        expect(queries.first.bindings, isEmpty);
        queries.clear();

        // Explicit 0 Entry + text filter preserves text and omits Entry filter.
        await tester.enterText(entryInput, '0');
        await tester.enterText(nameInput, 'sword');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(queries, hasLength(2));
        expect(queries.first.bindings, [0, '%sword%']);
        queries.clear();

        // Valid Entry + Enter queries with exact Entry and text filter.
        await tester.enterText(entryInput, '42');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(queries, hasLength(2));
        expect(queries.first.bindings, [42, 0, '%sword%']);
        expect(queries.last.bindings, [42, 0, '%sword%', 50, 0]);
        queries.clear();

        // Paginate to page 2 uses offset 50.
        await tester.tap(
          find.descendant(
            of: find.byType(FoxyPagination),
            matching: find.text('2'),
          ),
        );
        await tester.pumpAndSettle();
        expect(queries, hasLength(2));
        expect(queries.last.bindings, [42, 0, '%sword%', 50, 50]);
        queries.clear();

        // Pasting letters and pressing Enter blocks queries and shows error dialog.
        await tester.enterText(entryInput, 'abc');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(queries, isEmpty);
        expect(find.text('错误'), findsOneWidget);
        expect(find.text('输入格式不正确，请检查后重试'), findsOneWidget);
        await tester.tap(find.widgetWithText(ShadButton, '确定'));
        await tester.pumpAndSettle();
        expect(find.text('错误'), findsNothing);

        // Turning page while Entry holds invalid text also blocks queries and warns.
        await tester.tap(
          find.descendant(
            of: find.byType(FoxyPagination),
            matching: find.text('1'),
          ),
        );
        await tester.pumpAndSettle();
        expect(queries, isEmpty);
        expect(find.text('错误'), findsOneWidget);
        await tester.tap(find.widgetWithText(ShadButton, '确定'));
        await tester.pumpAndSettle();

        // Reset clears both filters and recovers with an unfiltered page 1 query.
        await tester.tap(find.widgetWithText(ShadButton, '重置'));
        await tester.pumpAndSettle();
        expect(queries, hasLength(2));
        expect(queries.first.bindings, isEmpty);
        expect(queries.last.bindings, [50, 0]);
        expect(find.text('错误'), findsNothing);
      },
    );
  }
}

class _CreatureRepo extends CreatureLootTemplateRepository {
  @override
  final Laconic laconic;

  _CreatureRepo(this.laconic);
}

class _GameObjectRepo extends GameObjectLootTemplateRepository {
  @override
  final Laconic laconic;

  _GameObjectRepo(this.laconic);
}

class _LootListDriver implements DatabaseDriver {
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
        'Entry': 42,
        'Item': 19019,
        'Reference': 0,
        'Chance': 25.0,
        'QuestRequired': 0,
        'GroupId': 1,
        'MinCount': 1,
        'MaxCount': 1,
        'itemName': 'Thunderfury',
        'itemQuality': 5,
      }),
    ];
  }
}

class _PickpocketingRepo extends PickpocketingLootTemplateRepository {
  @override
  final Laconic laconic;

  _PickpocketingRepo(this.laconic);
}

class _SkinningRepo extends SkinningLootTemplateRepository {
  @override
  final Laconic laconic;

  _SkinningRepo(this.laconic);
}
