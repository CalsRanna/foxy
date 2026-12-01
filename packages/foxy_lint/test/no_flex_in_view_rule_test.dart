// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_flex_in_view.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoFlexInViewRuleTest);
    defineReflectiveTests(NoFlexInViewScopeTest);
  });
}

/// Tests the real NoFlexInView rule through the official analyzer_testing
/// harness. Scope comes from the probed file name (`sample_view.dart`).
@reflectiveTest
class NoFlexInViewRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_view.dart';

  @override
  void setUp() {
    rule = NoFlexInView();
    super.setUp();
  }

  void test_flexArgument_reports() async {
    await assertDiagnostics(
      r'''
class Expanded extends Widget {
  const Expanded({int flex = 1});
}
class Widget {
  const Widget();
}

Widget build() => Expanded(flex: 2);
''',
      [lint(131, 7)],
    );
  }

  void test_noFlexArgument_doesNotReport() async {
    await assertNoDiagnostics(r'''
class Expanded extends Widget {
  const Expanded({int flex = 1});
}
class Widget {
  const Widget();
}

Widget build() => Expanded();
''');
  }
}

/// The same construct in a non-view file is out of scope.
@reflectiveTest
class NoFlexInViewScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_util.dart';

  @override
  void setUp() {
    rule = NoFlexInView();
    super.setUp();
  }

  void test_flex_outsideViewFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class Expanded extends Widget {
  const Expanded({int flex = 1});
}
class Widget {
  const Widget();
}

Widget build() => Expanded(flex: 2);
''');
  }
}
