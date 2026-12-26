// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/standard_input_placeholder.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(StandardInputPlaceholderListPageRuleTest);
    defineReflectiveTests(StandardInputPlaceholderViewRuleTest);
  });
}

@reflectiveTest
class StandardInputPlaceholderListPageRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = StandardInputPlaceholder();
    super.setUp();
  }

  void test_dynamicFilterPlaceholder_reports() async {
    const source = r'''
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
class SampleListPage {
  Object build() => FoxyListPageLayout(filters: _searchFields());
  List<Object> _searchFields() => [
    FoxyStringInput(placeholder: label),
    FoxyStringInput(placeholder: '$label（name）'),
  ];
  String get label => '名称';
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('placeholder: label'), 'placeholder: label'.length),
      lint(
        source.indexOf(r"placeholder: '$label（name）'"),
        r"placeholder: '$label（name）'".length,
      ),
    ]);
  }

  void test_filterBuilderMissingPlaceholder_reports() async {
    const source = r'''
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {}
class SampleListPage {
  Object build() => FoxyListPageLayout(filters: _filters());

  List<Object> _filters() {
    return [FoxyStringInput()];
  }
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyStringInput()'), 'FoxyStringInput'.length),
    ]);
  }

  void test_halfWidthParensOrMissingColumn_reports() async {
    const source = r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  const FoxyStringInput({String? placeholder});
}
Object build() => const FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: '编号(entry)'),
    FoxyStringInput(placeholder: '名称'),
  ],
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("placeholder: '编号(entry)'"), 24),
      lint(source.indexOf("placeholder: '名称'"), 17),
    ]);
  }

  void test_intFilterInputPlaceholder_reports() async {
    const source = r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters});
}
class FoxyIntFilterInput {
  const FoxyIntFilterInput({String? placeholder});
}
Object build() => const FoxyListPageLayout(
  filters: [FoxyIntFilterInput(placeholder: '编号(entry)')],
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("placeholder: '编号(entry)'"), 24),
    ]);
  }

  void test_standardListPlaceholders_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  const FoxyStringInput({String? placeholder});
}
Object build() => const FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: '编号（entry）'),
    FoxyStringInput(placeholder: '名称（Name_lang_zhCN / Name）'),
    FoxyStringInput(placeholder: '法术编号（SpellRank0..8）'),
  ],
);
''');
  }
}

@reflectiveTest
class StandardInputPlaceholderViewRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_view.dart';

  @override
  void setUp() {
    rule = StandardInputPlaceholder();
    super.setUp();
  }

  void test_chineseOrEmptyDetailPlaceholder_reports() async {
    const source = r'''
class FoxyDetailFormScope {
  const FoxyDetailFormScope({Object? child});
}
class FoxyStringInput {
  const FoxyStringInput({String? placeholder});
}
class FoxyNumberInput<T> {
  const FoxyNumberInput({String? placeholder});
}
Object build(int slot) => FoxyDetailFormScope(
  child: [
    const FoxyStringInput(placeholder: '输入名称'),
    const FoxyNumberInput<int>(placeholder: ''),
    FoxyNumberInput<int>(placeholder: '法术$slot'),
  ],
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("placeholder: '输入名称'"), 19),
      lint(source.indexOf("placeholder: ''"), 15),
      lint(source.indexOf(r"placeholder: '法术$slot'"), 22),
    ]);
  }

  void test_englishDetailPlaceholder_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyDetailFormScope {
  const FoxyDetailFormScope({Object? child});
}
class FoxyStringInput {
  const FoxyStringInput({String? placeholder});
}
class FoxyNumberInput<T> {
  const FoxyNumberInput({String? placeholder});
}
Object build(int slot) => FoxyDetailFormScope(
  child: [
    const FoxyStringInput(placeholder: 'Name_lang_zhCN'),
    const FoxyNumberInput<int>(placeholder: 'entry'),
    FoxyNumberInput<int>(placeholder: 'spellid_$slot'),
  ],
);
''');
  }
}
