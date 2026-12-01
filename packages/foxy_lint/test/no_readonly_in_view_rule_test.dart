// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_readonly_in_view.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoReadOnlyInViewRuleTest);
    defineReflectiveTests(NoReadOnlyInViewScopeTest);
  });
}

/// Tests the real NoReadOnlyInView rule through the official analyzer_testing
/// harness. Scope comes from the probed file name (`sample_view.dart`).
@reflectiveTest
class NoReadOnlyInViewRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_view.dart';

  @override
  void setUp() {
    rule = NoReadOnlyInView();
    super.setUp();
  }

  void test_readOnlyFalse_doesNotReport() async {
    await assertNoDiagnostics(r'''
class TextField extends Widget {
  const TextField({bool readOnly = false});
}
class Widget {
  const Widget();
}

Widget build() => TextField(readOnly: false);
''');
  }

  void test_readOnlyTrue_reports() async {
    await assertDiagnostics(
      r'''
class TextField extends Widget {
  const TextField({bool readOnly = false});
}
class Widget {
  const Widget();
}

Widget build() => TextField(readOnly: true);
''',
      [lint(143, 14)],
    );
  }
}

/// The same construct in a non-view file is out of scope.
@reflectiveTest
class NoReadOnlyInViewScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_util.dart';

  @override
  void setUp() {
    rule = NoReadOnlyInView();
    super.setUp();
  }

  void test_readOnly_outsideViewFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class TextField extends Widget {
  const TextField({bool readOnly = false});
}
class Widget {
  const Widget();
}

Widget input() => TextField(readOnly: true);
''');
  }
}
