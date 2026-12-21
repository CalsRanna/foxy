import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/page/integrity_check_page.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  Widget wrapApp() {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: const Scaffold(body: IntegrityCheckPage()),
    );
  }

  void register(IntegrityCheckUseCase useCase, {RouterFacade? facade}) {
    DI.ensureInitialized();
    GetIt.instance.pushNewScope();
    GetIt.instance.registerSingleton(useCase);
    if (facade != null) GetIt.instance.registerSingleton(facade);
  }

  testWidgets('shows idle placeholders and empty state before any scan', (
    tester,
  ) async {
    register(_useCase(_FakeQuery(const {})));
    await tester.pumpWidget(wrapApp());

    expect(find.text('数据体检'), findsOneWidget);
    expect(find.text('开始体检'), findsOneWidget);
    expect(find.text('尚未进行体检'), findsOneWidget);
    expect(find.textContaining('全部 9 条规则'), findsOneWidget);
    expect(find.text('错误'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(4));
  });

  testWidgets('shows scanning progress, then clean state after a clean scan', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..gate = Completer<void>();
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());

    await tester.tap(find.text('开始体检'));
    await tester.pump();

    expect(find.text('取消'), findsOneWidget);
    expect(find.text('正在扫描 掉落物品缺失…'), findsOneWidget);
    expect(find.textContaining('已完成 0 / 1 条规则'), findsOneWidget);

    final scanCard = tester.getRect(find.byType(ShadCard));
    expect(scanCard.height, lessThan(220));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(wrapApp());
    expect(find.text('正在扫描 掉落物品缺失…'), findsOneWidget);

    query.gate!.complete();
    await tester.pumpAndSettle();
    expect(find.text('未发现数据问题'), findsOneWidget);
    expect(find.textContaining('已检查'), findsOneWidget);
    expect(find.text('共 0 条'), findsNothing);
  });

  testWidgets('renders issues, filters by severity and keyword', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();

    expect(find.text('错误 1'), findsOneWidget);
    expect(find.text('警告 0'), findsOneWidget);
    expect(find.text('共 1 条'), findsOneWidget);
    expect(find.text('前往修复'), findsOneWidget);
    expect(find.text('掉落物品缺失'), findsOneWidget);

    await tester.tap(find.text('警告 0'));
    await tester.pumpAndSettle();
    expect(find.text('共 0 条'), findsOneWidget);
    expect(find.text('没有符合筛选条件的问题'), findsOneWidget);

    await tester.tap(find.text('全部 1'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(ShadInput), '不存在的关键字');
    await tester.pumpAndSettle();
    expect(find.text('共 0 条'), findsOneWidget);

    await tester.enterText(find.byType(ShadInput), 'creature_loot_template');
    await tester.pumpAndSettle();
    expect(find.text('共 1 条'), findsOneWidget);
  });

  testWidgets('keeps results and filters across visits until a new scan', (
    tester,
  ) async {
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(ShadInput), '409');
    await tester.tap(find.text('警告 0'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('全部规则'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('掉落物品缺失'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox.shrink());
    query.issueRows = 0;
    await tester.pumpWidget(wrapApp());
    await tester.pumpAndSettle();
    expect(find.text('错误 1'), findsOneWidget);
    expect(find.text('409'), findsOneWidget);
    expect(find.text('掉落物品缺失'), findsOneWidget);
    expect(find.text('没有符合筛选条件的问题'), findsOneWidget);

    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();
    expect(find.text('未发现数据问题'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(wrapApp());
    expect(find.text('未发现数据问题'), findsOneWidget);
  });

  testWidgets('cancel restores the idle state', (tester) async {
    final query = _FakeQuery(_lootTable)..gate = Completer<void>();
    register(_useCase(query));
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pump();

    expect(find.text('取消'), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pump();
    expect(find.text('正在取消'), findsOneWidget);
    expect(find.text('正在取消扫描…'), findsOneWidget);
    query.gate!.complete();
    await tester.pumpAndSettle();

    expect(find.text('尚未进行体检'), findsOneWidget);
    expect(find.text('开始体检'), findsOneWidget);
  });

  testWidgets('fix action pushes the resolved detail route', (tester) async {
    final facade = RouterFacade()..navigateToMenu(RouterMenu.integrityCheck);
    final query = _FakeQuery(_lootTable)..issueRows = 1;
    register(_useCase(query), facade: facade);
    await tester.pumpWidget(wrapApp());
    await tester.tap(find.text('开始体检'));
    await tester.pumpAndSettle();

    final button = tester.widget<ShadButton>(
      find.widgetWithText(ShadButton, '前往修复'),
    );
    expect(button.enabled, isTrue);
    expect(button.onPressed, isNotNull);
    button.onPressed!();
    await tester.pump();

    final lastNode = facade.path.value.last;
    expect(lastNode.label, RouterMenu.creatureLootTemplate.detailLabel);
    expect(facade.activeMenu, RouterMenu.integrityCheck);
  });
}

const _lootTable = {
  'creature_loot_template': ['Entry', 'Item', 'Reference', 'GroupId'],
  'item_template': ['entry'],
};

IntegrityCheckUseCase _useCase(_FakeQuery query) {
  return IntegrityCheckUseCase(
    graph: ReferenceGraph.fromSemantics(const {}, matchModeOverrides: const {}),
    routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
    rules: const [IntegrityRuleId.lootItemMissing],
    query: query.call,
  );
}

final class _FakeQuery {
  final Map<String, List<String>> tables;

  /// Optional gate awaited before answering data queries.
  Completer<void>? gate;

  int issueRows = 0;

  _FakeQuery(this.tables);

  Future<List<Map<String, Object?>>> call(
    String sql,
    List<Object?> params,
  ) async {
    if (sql.contains('FROM information_schema.tables')) {
      return [
        for (final name in params.skip(1).cast<String>())
          if (tables.containsKey(name)) {'s': 'world', 't': name},
      ];
    }
    if (sql.contains('FROM information_schema.columns')) {
      return [
        for (final name in params.skip(1).cast<String>())
          for (final column in tables[name] ?? const <String>[])
            {'s': 'world', 't': name, 'c': column},
      ];
    }
    final gate = this.gate;
    if (gate != null) await gate.future;
    if (issueRows <= 0) return const [];
    if (sql.contains('SELECT COUNT(*) AS total')) {
      return [
        {'total': issueRows},
      ];
    }
    return [
      {'Entry': 409, 'Item': 4828, 'Reference': 0, 'GroupId': 1},
    ];
  }
}
