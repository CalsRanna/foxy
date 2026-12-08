import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enforces that all UI colors come from `FoxyTheme` instead of raw color
/// literals, Flutter/Cupertino color palettes, or direct `ShadTheme`/`Theme`
/// colorScheme lookups.
class UseFoxyColor extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_color',
    'Use FoxyTheme color tokens instead of raw colors or direct framework color lookups.',
    correctionMessage:
        'Read colors from FoxyTheme.of(context).colors (or '
        'FoxyTheme.colorsOf(context) / FoxyTheme.transparent).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyColor()
    : super(
        name: 'use_foxy_color',
        description:
            'Requires UI colors to flow through FoxyTheme instead of raw Color '
            'literals, Colors.*, or direct ShadTheme/Theme colorScheme access.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final visitor = _Visitor(this, context);
    registry
      ..addInstanceCreationExpression(this, visitor)
      ..addMethodInvocation(this, visitor)
      ..addPrefixedIdentifier(this, visitor)
      ..addPropertyAccess(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _disallowedColorTypes = {
    'Color',
    'HSLColor',
    'HSVColor',
    'MaterialAccentColor',
    'MaterialColor',
    'ShadColorScheme',
  };

  static const _disallowedPalettePrefixes = {'Colors', 'CupertinoColors'};

  static const _disallowedColorFactoryMethods = {
    'from',
    'fromAHSL',
    'fromAHSV',
    'fromARGB',
    'fromColor',
    'fromRGBO',
  };

  static const _disallowedMaterialThemeColorProperties = {
    'canvasColor',
    'cardColor',
    'colorScheme',
    'disabledColor',
    'dividerColor',
    'focusColor',
    'highlightColor',
    'hoverColor',
    'primaryColor',
    'scaffoldBackgroundColor',
    'shadowColor',
    'splashColor',
  };

  final UseFoxyColor rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!_shouldCheck()) return;
    final typeName = node.constructorName.type.name.lexeme;
    if (_disallowedColorTypes.contains(typeName)) {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (!_shouldCheck()) return;
    final target = node.target;
    if (target is SimpleIdentifier &&
        _disallowedColorTypes.contains(target.name) &&
        _disallowedColorFactoryMethods.contains(node.methodName.name)) {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (!_shouldCheck()) return;
    if (_disallowedPalettePrefixes.contains(node.prefix.name)) {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitPropertyAccess(PropertyAccess node) {
    if (!_shouldCheck()) return;
    final target = node.target;
    if (target is! MethodInvocation) return;
    final targetReceiver = target.target;
    if (targetReceiver is! SimpleIdentifier) return;

    final method = target.methodName.name;
    if (method != 'of' && method != 'maybeOf') return;

    final property = node.propertyName.name;
    if (targetReceiver.name == 'ShadTheme' && property == 'colorScheme') {
      rule.reportAtNode(node);
      return;
    }
    if (targetReceiver.name == 'Theme' &&
        _disallowedMaterialThemeColorProperties.contains(property)) {
      rule.reportAtNode(node);
    }
  }

  bool _shouldCheck() {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path)) return false;
    if (isFoxyThemeImplementationFile(path)) return false;
    return true;
  }
}
