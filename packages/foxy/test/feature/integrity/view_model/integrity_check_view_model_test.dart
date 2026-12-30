import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

import '../support/in_memory_integrity_issue_store.dart';

void main() {
  const report = IntegrityReport(
    scanId: 'previous',
    ruleResults: [
      IntegrityRuleResult(rule: IntegrityRuleId.lootItemMissing, totalCount: 1),
    ],
    skippedDbcTables: [],
    scannedTableCount: 2,
    scannedRuleCount: 1,
  );
  const issue = IntegrityIssue(
    rule: IntegrityRuleId.lootItemMissing,
    table: 'creature_loot_template',
    tableLabel: '击杀掉落',
    recordKey: 'Entry=409',
    reason: '物品缺失',
    keyValues: {'Entry': 409},
  );
  late InMemoryIntegrityIssueStore store;
  late IntegrityCheckViewModel vm;

  setUp(() async {
    store = InMemoryIntegrityIssueStore();
    await store.storeReport(report);
    await store.insertBatch(scanId: report.scanId, issues: [issue]);
    vm = IntegrityCheckViewModel(
      useCase: IntegrityCheckUseCase(
        graph: ReferenceGraph.fromSemantics(
          const {},
          matchModeOverrides: const {},
        ),
        routeKeyColumnsFor: (_) => const [],
        issueStore: store,
        scanIdGenerator: () => 'new',
        rules: const [],
        query: (_, _) async => const [],
      ),
    );
    addTearDown(() {
      if (!vm.isDisposed) vm.dispose();
    });
  });

  test(
    'keeps loading through both reads and restores the report once',
    () async {
      final metadata = Completer<void>();
      final rows = Completer<void>();
      store.reportGate = metadata.future;
      store.pageGate = rows.future;
      final loading = vm.loadLatest();
      expect(vm.loadingPage.value, isTrue);
      await vm.loadLatest();
      expect(store.queryCalls, isEmpty);
      metadata.complete();
      await pumpEventQueue();
      expect(store.queryCalls.single.scanId, report.scanId);
      expect(vm.loadingPage.value, isTrue);
      expect(vm.queryVersion.value, 0);
      vm.searchController.init('draft');
      rows.complete();
      await loading;
      expect(vm.loadingPage.value, isFalse);
      expect(vm.state.value, IntegrityScanState.done);
      expect(vm.report.value, same(report));
      expect(vm.pagedIssues.value, [issue]);
      expect(vm.filteredCount.value, 1);
      expect(vm.queryVersion.value, 1);
      expect(vm.searchController.collect(), 'draft');
    },
  );

  test('distinguishes no saved scan from a completed clean scan', () async {
    store.latestScanId = null;
    await vm.loadLatest();
    expect(vm.loadingPage.value, isFalse);
    expect(vm.state.value, IntegrityScanState.idle);
    expect(vm.report.value, isNull);
    expect(store.queryCalls, isEmpty);
    await vm.startScan(texts: FoxyTexts.chinese);
    expect(vm.state.value, IntegrityScanState.done);
    expect(vm.report.value!.totalIssueCount, 0);
    expect(vm.filteredCount.value, 0);
  });

  for (final stage in ['report', 'page']) {
    Future<void> holdRead(Completer<void> gate) {
      if (stage == 'report') {
        store.reportGate = gate.future;
      } else {
        store.pageGate = gate.future;
      }
      return vm.loadLatest();
    }

    test('returns to idle on initial $stage failure', () async {
      final gate = Completer<void>();
      final loading = holdRead(gate);
      await pumpEventQueue();
      gate.completeError(StateError('read failed'));
      await loading;
      expect(vm.loadingPage.value, isFalse);
      expect(vm.report.value, isNull);
      expect(vm.state.value, IntegrityScanState.idle);
      expect(vm.refreshError.value, isNull);
      expect(vm.queryVersion.value, 0);
    });

    test('drops the pending $stage on disposal', () async {
      final gate = Completer<void>();
      final loading = holdRead(gate);
      await pumpEventQueue();
      vm.dispose();
      expect(vm.loadingPage.value, isFalse);
      gate.complete();
      await loading;
      expect(vm.report.value, isNull);
      expect(vm.queryVersion.value, 0);
      expect(store.queryCalls, hasLength(stage == 'report' ? 0 : 1));
    });

    test('a cancelled scan still invalidates the initial $stage', () async {
      final gate = Completer<void>();
      final loading = holdRead(gate);
      await pumpEventQueue();
      final scan = vm.startScan(texts: FoxyTexts.chinese);
      vm.cancelScan();
      expect(await scan, isNull);
      expect(vm.loadingPage.value, isFalse);
      gate.complete();
      await loading;
      expect(vm.state.value, IntegrityScanState.idle);
      expect(vm.report.value, isNull);
      expect(vm.queryVersion.value, 0);
    });
  }

  test('uses the submitted filter when metadata arrives', () async {
    final metadata = Completer<void>();
    store.reportGate = metadata.future;
    final loading = vm.loadLatest();
    vm.searchController.init('no match');
    vm.search();
    expect(vm.loadingPage.value, isTrue);
    metadata.complete();
    await loading;
    await pumpEventQueue();
    expect(store.queryCalls.single.query, 'no match');
    expect(vm.report.value!.totalIssueCount, 1);
    expect(vm.filteredCount.value, 0);
    expect(vm.pagedIssues.value, isEmpty);
    expect(vm.loadingPage.value, isFalse);
  });

  test('an old first page cannot finish a newer filter request', () async {
    final first = Completer<void>();
    store.pageGate = first.future;
    final loading = vm.loadLatest();
    await pumpEventQueue();
    final second = Completer<void>();
    store.pageGate = second.future;
    vm.searchController.init('no match');
    vm.search();
    first.complete();
    await loading;
    expect(vm.loadingPage.value, isTrue);
    expect(vm.queryVersion.value, 0);
    second.complete();
    await pumpEventQueue();
    expect(vm.loadingPage.value, isFalse);
    expect(vm.query.value, 'no match');
    expect(vm.report.value, same(report));
    expect(vm.filteredCount.value, 0);
    expect(vm.queryVersion.value, 1);
  });

  test('a late first page cannot replace a new scan or its filter', () async {
    final first = Completer<void>();
    store.pageGate = first.future;
    final loading = vm.loadLatest();
    await pumpEventQueue();
    store.pageGate = null;
    final result = await vm.startScan(texts: FoxyTexts.chinese);
    vm.searchController.init('loot');
    vm.search();
    await pumpEventQueue();
    first.complete();
    await loading;
    expect(vm.report.value, same(result));
    expect(vm.report.value!.scanId, 'new');
    expect(vm.query.value, 'loot');
    expect(vm.loadingPage.value, isFalse);
    expect(vm.queryVersion.value, 2);
  });

  test('can retry a failed filter while the first page is pending', () async {
    final first = Completer<void>();
    store.pageGate = first.future;
    final loading = vm.loadLatest();
    await pumpEventQueue();
    store.queryError = StateError('filter failed');
    vm.searchController.init('no match');
    vm.search();
    await pumpEventQueue();
    expect(FoxyTexts.chinese.resolve(vm.refreshError.value!), isNotEmpty);
    expect(vm.loadingPage.value, isFalse);
    store.queryError = null;
    store.pageGate = null;
    await vm.loadCurrentPage();
    first.complete();
    await loading;
    expect(vm.report.value, same(report));
    expect(vm.refreshError.value, isNull);
    expect(vm.filteredCount.value, 0);
    expect(vm.pagedIssues.value, isEmpty);
    expect(vm.queryVersion.value, 1);
  });

  test('a stale failure cannot overwrite a successful retry', () async {
    await vm.loadLatest();
    store.queryError = StateError('query failed');
    await vm.loadCurrentPage();
    expect(vm.loadingPage.value, isFalse);
    expect(FoxyTexts.chinese.resolve(vm.refreshError.value!), isNotEmpty);
    expect(vm.pagedIssues.value, [issue]);
    store.queryError = null;
    final gate = Completer<void>();
    store.pageGate = gate.future;
    final old = vm.loadCurrentPage();
    store.pageGate = null;
    await vm.loadCurrentPage();
    gate.completeError(StateError('late failure'));
    await old;
    expect(vm.refreshError.value, isNull);
    expect(vm.loadingPage.value, isFalse);
    expect(vm.queryVersion.value, 2);
  });
}
