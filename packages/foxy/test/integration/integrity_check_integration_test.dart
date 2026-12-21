@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy_core/foxy_core.dart';

import '../feature/integrity/support/in_memory_integrity_issue_store.dart';
import 'integration_mysql.dart';

void main() {
  test('mixed loot warning opens a row in the offending group', () async {
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      '''create table creature_loot_template (
        Entry int not null, Item int not null, Reference int not null,
        GroupId int not null, Chance float not null,
        primary key (Entry, Item, Reference, GroupId)
      )''',
    ]);
    final db = Database.instance.laconic;
    addTearDown(() => db.statement('drop table creature_loot_template'));
    // In group 3 the lowest Item and Reference belong to different rows.
    await db.statement(
      'insert into creature_loot_template values '
      '(42, 1, 0, 2, 100), (42, 1, 800, 3, 60), (42, 19019, 0, 3, 60)',
    );

    const resolver = RouteResolver();
    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(const {}),
      routeKeyColumnsFor: resolver.routeKeyColumns,
      issueStore: store,
      rules: const [IntegrityRuleId.lootGroupChanceExceeded],
    );
    final report = await scan.execute();
    final issue = store.issuesFor(report.scanId).single;
    expect(issue.reason, '分组 3 概率合计 120%，超过 100%');

    final resolved = resolver.resolveDetail(issue.table, issue.keyValues);
    final route = resolved!.route as CreatureLootTemplateDetailRoute;
    final key = route.args!.creatureLootTemplateKey!;
    final repository = CreatureLootTemplateRepository();
    final row = await repository.getCreatureLootTemplate(key);
    expect(row, isNotNull, reason: 'No loot row for $key');
    expect(row!.entry, 42);
    expect(row.groupId, 3);
  });
}
