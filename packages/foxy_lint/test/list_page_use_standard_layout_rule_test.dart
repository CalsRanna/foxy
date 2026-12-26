// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/list_page_use_standard_layout.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ListPageUseStandardLayoutRuleTest);
  });
}

@reflectiveTest
class ListPageUseStandardLayoutRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = ListPageUseStandardLayout();
    super.setUp();
  }

  void test_filterMissingOnSubmittedOrWrongType_reports() async {
    const source = r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters, Object? child});
}
class FoxyTableSection {
  const FoxyTableSection({Object? table});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
class FoxyStringInput {
  const FoxyStringInput({void Function(String)? onSubmitted});
}
class FoxyEnumPicker {
  const FoxyEnumPicker();
}
class SampleListPage {
  List<Object> _buildFilters() => [
    const FoxyStringInput(),
    const FoxyEnumPicker(),
  ];
  Object build() => FoxyListPageLayout(
    filters: _buildFilters(),
    child: const FoxyTableSection(
      table: FoxyDataTable<int>(
        pinnedRowCount: 1,
        loading: false,
        queryVersion: 0,
      ),
    ),
  );
}
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('const FoxyStringInput()'), 23),
      lint(source.lastIndexOf('const FoxyEnumPicker()'), 22),
    ]);
  }

  void test_intFilterInputMissingOnSubmitted_reports() async {
    const source = r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters, Object? child});
}
class FoxyTableSection {
  const FoxyTableSection({Object? table});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
class FoxyIntFilterInput {
  const FoxyIntFilterInput({void Function(String)? onSubmitted});
}
class SampleListPage {
  List<Object> _buildFilters() => [const FoxyIntFilterInput()];

  Object build() => FoxyListPageLayout(
    filters: _buildFilters(),
    child: const FoxyTableSection(
      table: FoxyDataTable<int>(
        pinnedRowCount: 1,
        loading: false,
        queryVersion: 0,
      ),
    ),
  );
}
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('const FoxyIntFilterInput()'), 26),
    ]);
  }

  void test_intFilterInputWithOnSubmitted_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters, Object? child});
}
class FoxyTableSection {
  const FoxyTableSection({Object? table});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
class FoxyIntFilterInput {
  const FoxyIntFilterInput({void Function(String)? onSubmitted});
}
class SampleListPage {
  List<Object> _buildFilters() {
    return [FoxyIntFilterInput(onSubmitted: (_) {})];
  }

  Object build() => FoxyListPageLayout(
    filters: _buildFilters(),
    child: const FoxyTableSection(
      table: FoxyDataTable<int>(
        pinnedRowCount: 1,
        loading: false,
        queryVersion: 0,
      ),
    ),
  );
}
''');
  }

  void test_missingDataTableStandardArgs_reports() async {
    const source = r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters, Object? child});
}
class FoxyTableSection {
  const FoxyTableSection({Object? table});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
class FoxyStringInput {
  const FoxyStringInput({void Function(String)? onSubmitted});
}
class SampleListPage {
  Object build() => FoxyListPageLayout(
    filters: [FoxyStringInput(onSubmitted: (_) {})],
    child: const FoxyTableSection(
      table: FoxyDataTable<int>(pinnedRowCount: 1),
    ),
  );
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyDataTable<int>(pinnedRowCount: 1)'), 18),
    ]);
  }

  void test_missingTableSection_reports() async {
    await assertDiagnostics(
      r'''
class FoxyListPageLayout {
  const FoxyListPageLayout();
}
class SampleListPage {
  Object build() => const FoxyListPageLayout();
}
''',
      [lint(6, 18)],
    );
  }

  void test_standardLayoutTableAndFilters_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters, Object? child});
}
class FoxyTableSection {
  const FoxyTableSection({Object? table});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
class FoxyStringInput {
  const FoxyStringInput({void Function(String)? onSubmitted});
}
class SampleListPage {
  List<Object> fields() {
    return [FoxyStringInput(onSubmitted: (_) {})];
  }

  Object build() => FoxyListPageLayout(
    filters: fields(),
    child: const FoxyTableSection(
      table: FoxyDataTable<int>(
        pinnedRowCount: 1,
        loading: false,
        queryVersion: 0,
      ),
    ),
  );
}
class Other {
  List<Object> fields() => [const FoxyStringInput()];
}
''');
  }

  void test_unresolvedFilterList_reports() async {
    const source = r'''
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters, Object? child});
}
class FoxyTableSection {}
class SampleListPage {
  Object build(List<Object> fields, bool compact) => FoxyListPageLayout(
    filters: fields,
    child: FoxyListPageLayout(
      filters: conditionalFields(compact),
      child: FoxyTableSection(),
    ),
  );
  List<Object> conditionalFields(bool compact) {
    if (compact) return [Object()];
    return [];
  }
}
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('fields'), 6),
      lint(
        source.indexOf('conditionalFields(compact)'),
        'conditionalFields(compact)'.length,
      ),
    ]);
  }
}
