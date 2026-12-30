import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/app/router/router_node.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('RouterNode keeps the actual route and breadcrumb state', () {
    const route = DashboardRoute();
    final node = RouterNode(
      label: '旧标签',
      route: route,
      parentMenu: RouterMenu.condition,
    );
    final renamed = node.copyWith(label: '新标签');

    expect(renamed.labelFor(FoxyTexts.chinese), '新标签');
    expect(identical(renamed.route, route), isTrue);
    expect(renamed.parentMenu, RouterMenu.condition);
  });

  test('Detail breadcrumbs use a consistent label while preserving routes and parameters', () {
    const key = ConditionKey(
      sourceTypeOrReferenceId: 17,
      sourceGroup: 1,
      sourceEntry: 2,
      sourceId: 3,
      elseGroup: 4,
      conditionTypeOrReference: 5,
      conditionTarget: 6,
      conditionValue1: 7,
      conditionValue2: 8,
      conditionValue3: 9,
    );
    final detailRoute = ConditionDetailRoute(conditionKey: key);
    final facade = RouterFacade();

    facade.navigateToDetail(
      route: detailRoute,
      parentMenu: RouterMenu.condition,
    );
    final lastNode = facade.path.value.last;

    expect(lastNode.labelFor(FoxyTexts.chinese), '条件详情');
    expect(identical(lastNode.route, detailRoute), isTrue);
    expect(detailRoute.args!.conditionKey, key);
  });
}
