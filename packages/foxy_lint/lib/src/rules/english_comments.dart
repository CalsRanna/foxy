import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Dart comments (`//`, `///`, `/* ... */`) must be written in English.
class EnglishComments extends AnalysisRule {
  static const LintCode code = LintCode(
    'english_comments',
    'Code comments must be written in English.',
    correctionMessage:
        'Rewrite this comment in English without Chinese characters or '
        'full-width punctuation.',
    severity: DiagnosticSeverity.WARNING,
  );

  EnglishComments()
    : super(
        name: 'english_comments',
        description: 'Requires all Dart code comments to be in English.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static final _cjk = RegExp(
    r'[\p{Script=Han}\u3000-\u303F\uFF00-\uFFEF]',
    unicode: true,
  );

  final EnglishComments rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (isGeneratedFile(currentFilePath(context))) return;

    for (Token? token = node.beginToken; token != null; token = token.next) {
      for (
        Token? comment = token.precedingComments;
        comment != null;
        comment = comment.next
      ) {
        if (_cjk.hasMatch(comment.lexeme)) {
          rule.reportAtOffset(comment.offset, comment.length);
        }
      }
      if (token.isEof) break;
    }
  }
}
