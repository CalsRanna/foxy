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
  static const _localizedFilters = r"""
abstract final class FoxyConstMessages {
  static const filtersEntry = '编号（entry）';
  static const filtersName = '名称（name）';
  static const other = '其他';
}
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (
  entry: FoxyConstMessages.filtersEntry,
  name: FoxyConstMessages.filtersName,
));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
class Context {
  Context get t => this;
  String resolve(Object message) => '';
}
Object build(Context context) => FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: context.t.resolve(_module.filters.entry)),
    FoxyStringInput(placeholder: _module.filters.name),
  ],
);
""";

  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = StandardInputPlaceholder();
    super.setUp();
  }

  void test_dynamicFilterPlaceholder_reports() async {
    const source = r"""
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
""";
    await assertDiagnostics(source, [
      lint(source.indexOf('placeholder: label'), 'placeholder: label'.length),
      lint(
        source.indexOf(r"placeholder: '$label（name）'"),
        r"placeholder: '$label（name）'".length,
      ),
    ]);
  }

  void test_filterBuilderMissingPlaceholder_reports() async {
    const source = r"""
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
""";
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyStringInput()'), 'FoxyStringInput'.length),
    ]);
  }

  void test_literalAndOtherFilters_report() async {
    const source = r"""
class FoxyConstMessages {
  static const filtersEntry = '编号（entry）';
  static const other = '其他';
}
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (
  entry: '编号（entry）',
  name: FoxyConstMessages.other,
));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
class Context {
  Context get t => this;
  String resolve(Object message) => '';
}
Object build(Context context) => FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: context.t.resolve(_module.filters.entry)),
    FoxyStringInput(placeholder: context.t.resolve(_module.filters.name)),
  ],
);
""";
    await assertDiagnostics(source, [
      lint(source.lastIndexOf("'编号（entry）'"), "'编号（entry）'".length),
      lint(
        source.lastIndexOf('FoxyConstMessages.other'),
        'FoxyConstMessages.other'.length,
      ),
    ]);
  }

  void test_localizedFilters_unresolvedPlaceholder_reports() async {
    const source = _localizedFilters;
    const rawPlaceholder = 'placeholder: _module.filters.name';
    await assertDiagnostics(source, [
      lint(source.indexOf(rawPlaceholder), rawPlaceholder.length),
    ]);
  }

  void test_localizedFilters_validResolve_doesNotReport() async {
    const rawPlaceholder = 'placeholder: _module.filters.name';
    await assertNoDiagnostics(
      _localizedFilters.replaceFirst(
        rawPlaceholder,
        'placeholder: context.t.resolve(_module.filters.name)',
      ),
    );
  }

  void test_reorderedAndUnusedLabels_report() async {
    const source = r"""
abstract final class FoxyConstMessages {
  static const filtersEntry = 1;
  static const filtersName = 2;
}
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (
  entry: FoxyConstMessages.filtersEntry,
  name: FoxyConstMessages.filtersName,
));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyIntFilterInput {
  FoxyIntFilterInput({String? placeholder});
}
class Context {
  Context get t => this;
  String resolve(Object message) => '';
}
Object build(Context context) => FoxyListPageLayout(
  filters: [
    FoxyIntFilterInput(
      placeholder: context.t.resolve(_module.filters.name),
    ),
  ],
);
""";
    await assertDiagnostics(source, [
      lint(
        source.indexOf('FoxyConstMessages.filtersName'),
        'FoxyConstMessages.filtersName'.length,
      ),
      lint(
        source.indexOf('placeholder: context.t.resolve(_module.filters.name)'),
        'placeholder: context.t.resolve(_module.filters.name)'.length,
      ),
    ]);
  }

  void test_standardListPlaceholders_doesNotReport() async {
    await assertNoDiagnostics(r"""
abstract final class FoxyConstMessages {
  static const filtersEntry = '编号（entry）';
  static const filtersName = '名称（name）';
  static const filtersRank = '法术编号（SpellRank0..8）';
}
class FoxyListModule<T extends Record> {
  final T filters;
  const FoxyListModule({required this.filters});
}
const _module = FoxyListModule(filters: (
  entry: FoxyConstMessages.filtersEntry,
  name: FoxyConstMessages.filtersName,
  rank: FoxyConstMessages.filtersRank,
));
class FoxyListPageLayout {
  FoxyListPageLayout({List<Object>? filters});
}
class FoxyStringInput {
  FoxyStringInput({String? placeholder});
}
class Context {
  Context get t => this;
  String resolve(Object message) => '';
}
Object build(Context context) => FoxyListPageLayout(
  filters: [
    FoxyStringInput(placeholder: context.t.resolve(_module.filters.entry)),
    FoxyStringInput(placeholder: context.t.resolve(_module.filters.name)),
    FoxyStringInput(placeholder: context.t.resolve(_module.filters.rank)),
  ],
);
""");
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
