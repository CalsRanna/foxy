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
  static const _localizedFilters = r'''
abstract final class FoxyDefaults {
  static const filtersEntry = '编号（entry）';
  static const filtersName = '名称(name)';
}
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (
  entry: FoxyDefaults.filtersEntry,
  name: FoxyDefaults.filtersName,
));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
class Context {
  Context get t => this;
  String metadata(String label) => label;
}
Object build(Context context) => FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: context.t.metadata(_module.filters.entry)),
    FoxyStringInput(placeholder: _module.filters.name),
  ],
);
''';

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
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (entry: '编号(entry)', name: '名称'));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
Object build() => FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: _module.filters.entry),
    FoxyStringInput(placeholder: _module.filters.name),
  ],
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'编号(entry)'"), "'编号(entry)'".length),
      lint(source.indexOf("'名称'"), "'名称'".length),
    ]);
  }

  void test_localizedFilters_checkConstantValueAndLookup() async {
    const source = _localizedFilters;
    const invalidLabel = 'FoxyDefaults.filtersName';
    const rawPlaceholder = 'placeholder: _module.filters.name';
    await assertDiagnostics(source, [
      lint(source.indexOf(invalidLabel), invalidLabel.length),
      lint(source.indexOf(rawPlaceholder), rawPlaceholder.length),
    ]);
  }

  void test_localizedFilters_validMetadata_doesNotReport() async {
    const rawPlaceholder = 'placeholder: _module.filters.name';
    await assertNoDiagnostics(
      _localizedFilters
          .replaceFirst('名称(name)', '名称（name）')
          .replaceFirst(
            rawPlaceholder,
            'placeholder: context.t.metadata(_module.filters.name)',
          ),
    );
  }

  void test_reorderedAndUnusedLabels_report() async {
    const source = r'''
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (entry: '编号（entry）', name: '名称（name）'));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyIntFilterInput {
  FoxyIntFilterInput({String? placeholder});
}
Object build() => FoxyListPageLayout(
  filters: [FoxyIntFilterInput(placeholder: _module.filters.name)],
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'名称（name）'"), "'名称（name）'".length),
      lint(
        source.indexOf('placeholder: _module.filters.name'),
        'placeholder: _module.filters.name'.length,
      ),
    ]);
  }

  void test_standardListPlaceholders_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (
  entry: '编号（entry）',
  name: '名称（Name_lang_zhCN / Name）',
  rank: '法术编号（SpellRank0..8）',
));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
Object build() => FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: _module.filters.entry),
    FoxyStringInput(placeholder: _module.filters.name),
    FoxyStringInput(placeholder: _module.filters.rank),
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
