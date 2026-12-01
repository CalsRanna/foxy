// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/max_form_item_label_width.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(MaxFormItemLabelWidthRuleTest);
  });
}

/// Tests the real MaxFormItemLabelWidth rule through the official
/// analyzer_testing harness. Stub widgets stand in for the real ones.
@reflectiveTest
class MaxFormItemLabelWidthRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_view.dart';

  @override
  void setUp() {
    rule = MaxFormItemLabelWidth();
    super.setUp();
  }

  void test_adjacentStringExceedingWidth_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build() =>
    FoxyFormItem(label: '一二三' '四五六七', child: null);
''',
      [lint(119, 19)],
    );
  }

  void test_asciiUpToTwelveChars_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build() =>
    FoxyFormItem(label: '123456789012', child: null);
''');
  }

  void test_conditionalBranchExceedingWidth_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build(bool flag) =>
    FoxyFormItem(label: flag ? '短标签' : '一二三四五六七', child: null);
''',
      [lint(150, 9)],
    );
  }

  void test_forwardedHelperParameterExceedingWidth_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

class Sample {
  FoxyFormItem _field(String label) => FoxyFormItem(label: label, child: null);

  FoxyFormItem build() => _field('贴图 0（上臂）');
}
''',
      [lint(207, 10)],
    );
  }

  void test_fullWidthPunctuationCountsAsTwo_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build() =>
    FoxyFormItem(label: '贴图 0（上臂）', child: null);
''',
      [lint(119, 17)],
    );
  }

  void test_helperMethodReturnExceedingWidth_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

class Sample {
  String _label(int kind) => switch (kind) {
    0 => '法术 ID',
    _ => '地图列表（params_0）',
  };

  FoxyFormItem build(int kind) =>
      FoxyFormItem(label: _label(kind), child: null);
}
''',
      [lint(165, 16)],
    );
  }

  void test_otherWidgetLabel_doesNotReport() async {
    await assertNoDiagnostics(r'''
class OtherItem {
  const OtherItem({String? label});
}

OtherItem build() => OtherItem(label: '一二三四五六七八九十');
''');
  }

  void test_sevenChineseChars_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build() => FoxyFormItem(label: '一二三四五六七', child: null);
''',
      [lint(115, 16)],
    );
  }

  void test_sixChineseCharsAndWhitespace_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build() => FoxyFormItem(label: '一二三 四五六', child: null);
''');
  }

  void test_switchExpressionBranchExceedingWidth_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}

FoxyFormItem build(int kind) => FoxyFormItem(
  label: switch (kind) {
    0 => '法术 ID',
    _ => '超过六个中文字符的标签',
  },
  child: null,
);
''',
      [lint(176, 13)],
    );
  }
}
