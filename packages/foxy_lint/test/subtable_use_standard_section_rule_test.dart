// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/subtable_use_standard_section.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(SubtableUseStandardSectionRuleTest);
  });
}

@reflectiveTest
class SubtableUseStandardSectionRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_sub_view.dart';

  @override
  void setUp() {
    rule = SubtableUseStandardSection();
    super.setUp();
  }

  void test_missingFlatSectionAndShrinkWrap_reports() async {
    await assertDiagnostics(
      r'''
class FoxyTableSection {
  const FoxyTableSection({bool card = true, Object? child});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    bool shrinkWrap = false,
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
Object build() => const FoxyTableSection(
  child: FoxyDataTable<int>(shrinkWrap: true),
);
''',
      [lint(278, 16), lint(305, 18), lint(324, 16)],
    );
  }

  void test_missingLoadingOrQueryVersion_reports() async {
    const source = r'''
class FoxyTableSection {
  const FoxyTableSection({bool card = true, Object? child});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
Object build() => const FoxyTableSection(
  card: false,
  child: FoxyDataTable<int>(pinnedRowCount: 1),
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyDataTable<int>(pinnedRowCount: 1)'), 18),
    ]);
  }

  void test_standardFlatSectionAndPinnedHeader_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyTableSection {
  const FoxyTableSection({bool card = true, Object? child});
}
class FoxyDataTable<T> {
  const FoxyDataTable({
    bool shrinkWrap = false,
    int pinnedRowCount = 0,
    bool loading = false,
    int queryVersion = 0,
  });
}
Object build() => const FoxyTableSection(
  card: false,
  child: FoxyDataTable<int>(
    pinnedRowCount: 1,
    loading: false,
    queryVersion: 0,
  ),
);
''');
  }
}
