import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('RouterFacade stacked detail leave guard', () {
    test(
      'pushDetail and goBack only guard routes that are actually discarded',
      () async {
        var confirmCalls = 0;
        var allowLeave = false;
        final facade = RouterFacade(
          confirmLeave: () async {
            confirmCalls++;
            return allowLeave;
          },
        );

        // Open list -> detail A (depth 2) and mark A dirty.
        facade.navigateToMenu(RouterMenu.itemTemplate);
        facade.navigateToDetail(
          route: ItemTemplateDetailRoute(itemTemplateKey: 19019),
          parentMenu: RouterMenu.itemTemplate,
        );
        expect(facade.path.value.length, 3);
        final disposeA = facade.registerDirtyCheck(() => true);

        // Push clean detail B (depth 3) from A: A stays alive on stack -> no prompt.
        facade.pushDetail(
          route: QuestTemplateDetailRoute(questTemplateKey: 8786),
          menu: RouterMenu.questTemplate,
        );
        expect(confirmCalls, 0);
        expect(facade.path.value.length, 4);
        final disposeB = facade.registerDirtyCheck(() => false);

        // Push clean detail C (depth 4) from B -> no prompt.
        facade.pushDetail(
          route: CreatureTemplateDetailRoute(creatureTemplateKey: 11502),
          menu: RouterMenu.creatureTemplate,
        );
        expect(confirmCalls, 0);
        expect(facade.path.value.length, 5);
        final disposeC = facade.registerDirtyCheck(() => false);

        // Going back from clean C -> B discards only C -> no prompt.
        facade.goBack();
        disposeC();
        expect(confirmCalls, 0);
        expect(facade.path.value.length, 4);

        // Going back from clean B -> A discards only B -> no prompt.
        facade.goBack();
        disposeB();
        expect(confirmCalls, 0);
        expect(facade.path.value.length, 3);

        // Going back from dirty A -> list discards A -> prompts and blocks when denied.
        facade.goBack();
        await Future<void>.delayed(Duration.zero);
        expect(confirmCalls, 1);
        expect(facade.path.value.length, 3);

        // Allowing leave pops A.
        allowLeave = true;
        facade.goBack();
        await Future<void>.delayed(Duration.zero);
        disposeA();
        expect(confirmCalls, 2);
        expect(facade.path.value.length, 2);
      },
    );

    test('navigateToBreadcrumb prompts only when discarded routes are dirty', () async {
      var confirmCalls = 0;
      final facade = RouterFacade(
        confirmLeave: () async {
          confirmCalls++;
          return false;
        },
      );

      // Stack: dashboard (0) -> item list (1) -> dirty A (2) -> clean B (3) -> clean C (4).
      facade.navigateToMenu(RouterMenu.itemTemplate);
      facade.navigateToDetail(
        route: ItemTemplateDetailRoute(itemTemplateKey: 19019),
        parentMenu: RouterMenu.itemTemplate,
      );
      facade.registerDirtyCheck(() => true);

      facade.pushDetail(
        route: QuestTemplateDetailRoute(questTemplateKey: 8786),
        menu: RouterMenu.questTemplate,
      );
      facade.registerDirtyCheck(() => false);

      facade.pushDetail(
        route: CreatureTemplateDetailRoute(creatureTemplateKey: 11502),
        menu: RouterMenu.creatureTemplate,
      );
      facade.registerDirtyCheck(() => false);

      // Breadcrumb back to A (index 2) only discards clean B & C -> no prompt.
      facade.navigateToBreadcrumb(2);
      expect(confirmCalls, 0);
      expect(facade.path.value.length, 3);

      // Breadcrumb back to item list (index 1) would discard dirty A -> prompts.
      facade.navigateToBreadcrumb(1);
      await Future<void>.delayed(Duration.zero);
      expect(confirmCalls, 1);
      expect(facade.path.value.length, 3);

      // Switching sidebar menu resets stack including dirty A -> prompts.
      facade.navigateToMenu(RouterMenu.spell);
      await Future<void>.delayed(Duration.zero);
      expect(confirmCalls, 2);
      expect(facade.path.value.length, 3);
    });

    test('navigateToAgent attaches context with unique launch tokens and respects leave guard', () async {
      var confirmCalls = 0;
      var allowLeave = false;
      final facade = RouterFacade(
        confirmLeave: () async {
          confirmCalls++;
          return allowLeave;
        },
      );
      const contextA = AgentRecordContext(
        table: 'item_template',
        tableLabel: FoxyMessage.literal('物品模板'),
        recordKey: '#19019',
        recordName: '雷霆之怒',
        keyValues: {'entry': 19019},
      );

      facade.navigateToMenu(RouterMenu.itemTemplate);
      facade.navigateToDetail(
        route: ItemTemplateDetailRoute(itemTemplateKey: 19019),
        parentMenu: RouterMenu.itemTemplate,
      );
      final disposeDirty = facade.registerDirtyCheck(() => true);

      // Blocked while dirty and leave is denied.
      facade.navigateToAgent(recordContext: contextA);
      await Future<void>.delayed(Duration.zero);
      expect(confirmCalls, 1);
      expect(facade.activeMenu, RouterMenu.itemTemplate);

      // Allowed when confirmed.
      allowLeave = true;
      facade.navigateToAgent(recordContext: contextA);
      await Future<void>.delayed(Duration.zero);
      disposeDirty();
      expect(confirmCalls, 2);
      expect(facade.activeMenu, RouterMenu.agent);
      final firstArgs = facade.path.value.last.route.args as AgentRouteArgs;
      expect(firstArgs.initialRecordContext, contextA);
      expect(firstArgs.contextLaunchToken, greaterThan(0));

      // Subsequent launch increments the token so an already-mounted AgentPage reacts.
      facade.navigateToAgent(recordContext: contextA);
      final secondArgs = facade.path.value.last.route.args as AgentRouteArgs;
      expect(
        secondArgs.contextLaunchToken,
        greaterThan(firstArgs.contextLaunchToken),
      );
    });
  });
}
