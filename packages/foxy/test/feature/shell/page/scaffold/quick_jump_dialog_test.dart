import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/scaffold/quick_jump_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget buildHarness({required QuickJumpDialog dialog}) {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: Scaffold(body: dialog),
    );
  }

  testWidgets(
    'open search hits change type labels without repeating the query',
    (tester) async {
      final language = ValueNotifier(FoxyTexts.chinese);
      addTearDown(language.dispose);
      var searches = 0;
      await tester.pumpWidget(
        ValueListenableBuilder(
          valueListenable: language,
          builder: (_, texts, child) =>
              FoxyTextScope(texts: texts, child: child!),
          child: buildHarness(
            dialog: QuickJumpDialog(
              features: const [],
              activeMenu: RouterMenu.dashboard,
              entitySearchDebounce: Duration.zero,
              onSelect: (_, {parentMenu}) {},
              onSearchEntities:
                  (query, {types, offsetByMenu = const {}}) async {
                    searches++;
                    return QuickJumpEntitySearchPage(
                      entries: [
                        QuickJumpEntityEntry(
                          id: 19019,
                          menu: RouterMenu.itemTemplate,
                          route: ItemTemplateDetailRoute(
                            itemTemplateKey: 19019,
                          ),
                          typeLabel: RouterMenu.itemTemplate.title,
                          title: '雷霆之怒',
                          subtitle: '#19019',
                        ),
                      ],
                    );
                  },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(ShadInput), '19019');
      await tester.pumpAndSettle();
      expect(
        find.text(FoxyTexts.chinese.resolve(RouterMenu.itemTemplate.title)),
        findsOneWidget,
      );
      language.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(find.text('Item template'), findsOneWidget);
      expect(find.text('雷霆之怒'), findsOneWidget);
      expect(find.text('Results (1)'), findsOneWidget);
      expect(searches, 1);
    },
  );

  testWidgets('localized list titles are searchable in quick jump', (
    tester,
  ) async {
    await tester.pumpWidget(
      FoxyTextScope(
        texts: FoxyTexts.english,
        child: buildHarness(
          dialog: QuickJumpDialog(
            features: const [],
            activeMenu: RouterMenu.dashboard,
            onSelect: (_, {parentMenu}) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(ShadInput), 'Creature template list');
    await tester.pumpAndSettle();
    expect(find.text('Creature template'), findsOneWidget);
  });

  group('QuickJumpDialog entity search', () {
    testWidgets('searches entities after debounce and opens detail on Enter', (
      tester,
    ) async {
      final queried = <String>[];
      QuickJumpEntityEntry? selectedEntity;

      final hit = QuickJumpEntityEntry(
        id: 19019,
        menu: RouterMenu.itemTemplate,
        route: ItemTemplateDetailRoute(itemTemplateKey: 19019),
        typeLabel: FoxyMessage.literal('物品'),
        title: '雷霆之怒，逐风者的祝福之剑',
        subtitle: '#19019 · Thunderfury',
      );

      await tester.pumpWidget(
        buildHarness(
          dialog: QuickJumpDialog(
            features: const [],
            activeMenu: RouterMenu.dashboard,
            entitySearchDebounce: const Duration(milliseconds: 100),
            onSelect: (_, {parentMenu}) {},
            onSearchEntities: (query, {types, offsetByMenu = const {}}) async {
              queried.add(query);
              return QuickJumpEntitySearchPage(entries: [hit]);
            },
            onSelectEntity: (entry) => selectedEntity = entry,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(ShadInput), '19019');
      await tester.pump(const Duration(milliseconds: 50));
      expect(queried, isEmpty);
      expect(find.text('正在搜索实体…'), findsWidgets);

      await tester.pump(const Duration(milliseconds: 80));
      await tester.pumpAndSettle();

      expect(queried, ['19019']);
      expect(find.text('雷霆之怒，逐风者的祝福之剑'), findsOneWidget);
      expect(find.text('#19019 · Thunderfury'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(selectedEntity, isNotNull);
      expect(selectedEntity!.id, 19019);
      expect(selectedEntity!.menu, RouterMenu.itemTemplate);
    });

    testWidgets('ignores stale out-of-order entity responses', (tester) async {
      final firstCompleter = Completer<QuickJumpEntitySearchPage>();
      final secondCompleter = Completer<QuickJumpEntitySearchPage>();

      await tester.pumpWidget(
        buildHarness(
          dialog: QuickJumpDialog(
            features: const [],
            activeMenu: RouterMenu.dashboard,
            entitySearchDebounce: Duration.zero,
            onSelect: (_, {parentMenu}) {},
            onSearchEntities: (query, {types, offsetByMenu = const {}}) {
              if (query == '133') return firstCompleter.future;
              return secondCompleter.future;
            },
            onSelectEntity: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(ShadInput), '133');
      await tester.pump();
      await tester.enterText(find.byType(ShadInput), '19019');
      await tester.pump();

      secondCompleter.complete(
        QuickJumpEntitySearchPage(
          entries: [
            QuickJumpEntityEntry(
              id: 19019,
              menu: RouterMenu.itemTemplate,
              route: ItemTemplateDetailRoute(itemTemplateKey: 19019),
              typeLabel: FoxyMessage.literal('物品'),
              title: '雷霆之怒',
              subtitle: '#19019',
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('雷霆之怒'), findsOneWidget);

      // Late completion of the superseded query must not overwrite newer hits.
      firstCompleter.complete(
        QuickJumpEntitySearchPage(
          entries: [
            QuickJumpEntityEntry(
              id: 133,
              menu: RouterMenu.spell,
              route: SpellDetailRoute(spellKey: 133),
              typeLabel: FoxyMessage.literal('法术'),
              title: '火球术',
              subtitle: '#133',
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('雷霆之怒'), findsOneWidget);
      expect(find.text('火球术'), findsNothing);
    });

    testWidgets(
      'degrades gracefully when entity search throws while keeping module navigation',
      (tester) async {
        RouterMenu? selectedMenu;

        await tester.pumpWidget(
          buildHarness(
            dialog: QuickJumpDialog(
              features: const [],
              activeMenu: RouterMenu.dashboard,
              entitySearchDebounce: Duration.zero,
              onSelect: (menu, {parentMenu}) => selectedMenu = menu,
              onSearchEntities: (_, {types, offsetByMenu = const {}}) async =>
                  throw StateError('db offline'),
              onSelectEntity: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(ShadInput), 'notfoundentity');
        await tester.pumpAndSettle();
        expect(find.text('没有匹配的模块，实体搜索暂不可用'), findsOneWidget);

        await tester.enterText(find.byType(ShadInput), '物品');
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();

        expect(selectedMenu, RouterMenu.itemTemplate);
      },
    );

    testWidgets(
      'shows load-more row when truncated and appends next page on Enter',
      (tester) async {
        QuickJumpEntityEntry? selectedEntity;
        final requests =
            <({List<RouterMenu>? types, Map<RouterMenu, int> offsets})>[];

        await tester.pumpWidget(
          buildHarness(
            dialog: QuickJumpDialog(
              features: const [],
              activeMenu: RouterMenu.dashboard,
              entitySearchDebounce: Duration.zero,
              onSelect: (_, {parentMenu}) {},
              onSearchEntities:
                  (query, {types, offsetByMenu = const {}}) async {
                    requests.add((types: types, offsets: offsetByMenu));
                    if (offsetByMenu.isEmpty) {
                      return QuickJumpEntitySearchPage(
                        entries: [
                          QuickJumpEntityEntry(
                            id: 133,
                            menu: RouterMenu.spell,
                            route: SpellDetailRoute(spellKey: 133),
                            typeLabel: FoxyMessage.literal('法术'),
                            title: '火球术',
                            subtitle: '#133 · 等级 1',
                          ),
                        ],
                        hasMoreMenus: const {RouterMenu.spell},
                      );
                    }
                    return QuickJumpEntitySearchPage(
                      entries: [
                        QuickJumpEntityEntry(
                          id: 143,
                          menu: RouterMenu.spell,
                          route: SpellDetailRoute(spellKey: 143),
                          typeLabel: FoxyMessage.literal('法术'),
                          title: '火球术',
                          subtitle: '#143 · 等级 2',
                        ),
                      ],
                    );
                  },
              onSelectEntity: (entry) => selectedEntity = entry,
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(ShadInput), '火球术');
        await tester.pumpAndSettle();

        expect(find.text('共 1+ 项'), findsOneWidget);
        expect(find.text('查询更多'), findsOneWidget);

        // Move selection onto the load-more row and trigger it via Enter.
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();

        expect(requests, hasLength(2));
        expect(requests[1].types, [RouterMenu.spell]);
        expect(requests[1].offsets, {RouterMenu.spell: 1});
        expect(find.text('#143 · 等级 2'), findsOneWidget);
        expect(find.text('查询更多'), findsNothing);
        expect(find.text('共 2 项'), findsOneWidget);

        // Focus moves onto the first newly appended entry so Enter opens it.
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(selectedEntity?.id, 143);
      },
    );
  });
}
