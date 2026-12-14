// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_motion.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyMotionRuleTest);
    defineReflectiveTests(UseFoxyMotionThemeExemptionTest);
  });
}

@reflectiveTest
class UseFoxyMotionRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxyMotion();
    super.setUp();
  }

  void test_durationAndCurveLiterals_report() async {
    const code = r'''
class Duration {
  const Duration({int milliseconds = 0});
}
class Curves {
  const Curves._();
  static const easeOutCubic = Curves._();
  static const easeOut = Curves._();
}
abstract final class FoxyTheme {
  static const Duration motionFast = Duration(milliseconds: 120);
  static const Duration motionNormal = Duration(milliseconds: 200);
  static const Curves motionCurve = Curves.easeOutCubic;
}
class AnimatedContainer {
  const AnimatedContainer({Duration? duration, Curves? curve});
}
Object build(bool hovered) {
  final a = AnimatedContainer(
    duration: Duration(milliseconds: 150),
    curve: Curves.easeOut,
  );
  final b = AnimatedContainer(
    duration: hovered
        ? Duration(milliseconds: 100)
        : FoxyTheme.motionNormal,
    curve: hovered ? FoxyTheme.motionCurve : Curves.easeOutCubic,
  );
  return (a, b);
}
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('Duration(milliseconds: 150)'),
        'Duration(milliseconds: 150)'.length,
      ),
      lint(
        code.indexOf('curve: Curves.easeOut,') + 'curve: '.length,
        'Curves.easeOut'.length,
      ),
      lint(
        code.indexOf('? Duration(milliseconds: 100)') + '? '.length,
        'Duration(milliseconds: 100)'.length,
      ),
      lint(
        code.indexOf(': Curves.easeOutCubic') + ': '.length,
        'Curves.easeOutCubic'.length,
      ),
    ]);
  }

  void test_tokensAndIdentifiers_doNotReport() async {
    await assertNoDiagnostics(r'''
class Duration {
  const Duration({int milliseconds = 0});
  static const zero = Duration();
}
class Curves {
  const Curves._();
  static const easeOutCubic = Curves._();
}
abstract final class FoxyTheme {
  static const Duration motionFast = Duration(milliseconds: 120);
  static const Duration motionNormal = Duration(milliseconds: 200);
  static const Curves motionCurve = Curves.easeOutCubic;
}
class AnimatedContainer {
  const AnimatedContainer({Duration? duration, Curves? curve});
}
const shimmer = Duration(milliseconds: 1500);
class Scheduler {
  const Scheduler({Duration? duration});
}
Object build() {
  const a = AnimatedContainer(
    duration: FoxyTheme.motionFast,
    curve: FoxyTheme.motionCurve,
  );
  const b = AnimatedContainer(
    duration: shimmer,
    curve: FoxyTheme.motionCurve,
  );
  const c = AnimatedContainer(duration: Duration.zero);
  const d = Scheduler();
  return (a, b, c, d);
}
''');
  }
}

@reflectiveTest
class UseFoxyMotionThemeExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/theme/foxy_theme.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = UseFoxyMotion();
    super.setUp();
  }

  void test_themeImplementationFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class Duration {
  const Duration({int milliseconds = 0});
}
class Curves {
  const Curves._();
  static const easeOut = Curves._();
}
class AnimatedContainer {
  const AnimatedContainer({Duration? duration, Curves? curve});
}
const a = AnimatedContainer(
  duration: Duration(milliseconds: 120),
  curve: Curves.easeOut,
);
''');
  }
}
