import 'dart:io';

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:path/path.dart' as p;

import 'catalog_symbols.dart';
import 'foxy_catalog_rules.dart';
import 'language_schema.dart';

/// Result of scanning workspace `lib/` sources for i18n catalog usage.
final class UnusedI18nReport {
  final int scannedFiles;
  final int totalEntries;
  final int usedEntries;
  final List<String> unusedPaths;

  const UnusedI18nReport({
    required this.scannedFiles,
    required this.totalEntries,
    required this.usedEntries,
    required this.unusedPaths,
  });

  bool get hasUnused => unusedPaths.isNotEmpty;
}

/// Scans workspace packages to find i18n entries that are never referenced in
/// non-generated `lib/` code.
///
/// Builds its catalog index directly from `locales/zh-CN/*.yaml` via
/// [LanguageSchema] and [CatalogSymbols] (no regex parsing of generated Dart
/// files), then runs a two-stage scan:
/// 1. A sound AST pass (`parseString`) across all non-generated `lib/*.dart`
///    files that records only provably bound `foxy_i18n` references and
///    collects per-file identifier sets.
/// 2. A selective semantic pass (`AnalysisContextCollection` +
///    `getResolvedUnit`) run only on files whose identifiers can still match
///    remaining unresolved entries (e.g. cross-file types or indirect getters).
abstract final class UnusedI18nScanner {
  /// Scans all packages under [workspaceRoot] (excluding `foxy_i18n` itself)
  /// and returns an [UnusedI18nReport] sorted by catalog path.
  static Future<UnusedI18nReport> scanWorkspace(
    String workspaceRoot, {
    String? sdkPath,
  }) async {
    final root = p.normalize(p.absolute(workspaceRoot));
    final i18nDir = p.join(root, 'packages', 'foxy_i18n');
    final catalog = _loadCatalog(i18nDir);

    final libFiles = _collectLibFiles(p.join(root, 'packages'));
    final usedIds = <String>{};
    final fileIdentifiers = <String, Set<String>>{};
    final featureSet = FeatureSet.latestLanguageVersion();

    // Stage 1: sound AST fast pass across all non-generated `lib/*.dart` files.
    for (final filePath in libFiles) {
      final content = File(filePath).readAsStringSync();
      final unit = parseString(
        content: content,
        path: filePath,
        featureSet: featureSet,
      ).unit;
      final visitor = _FastReferenceVisitor(catalog: catalog, usedIds: usedIds);
      visitor.scan(unit);
      fileIdentifiers[filePath] = visitor.identifiers;
    }

    _propagateYamlRefs(usedIds, catalog.yamlRefTargets);

    // Stage 2: selective semantic resolution only for files that mention an
    // identifier of a still-unresolved catalog entry.
    final unresolvedIds = {
      for (final id in catalog.allIds)
        if (!usedIds.contains(id)) id,
    };
    if (unresolvedIds.isNotEmpty) {
      final neededTokens = <String>{};
      for (final id in unresolvedIds) {
        neededTokens.addAll(catalog.tokensById[id]!);
      }
      final candidateFiles = [
        for (final filePath in libFiles)
          if (fileIdentifiers[filePath]!.any(neededTokens.contains)) filePath,
      ];
      if (candidateFiles.isNotEmpty) {
        await _resolveCandidates(
          candidateFiles: candidateFiles,
          catalog: catalog,
          usedIds: usedIds,
          sdkPath: sdkPath,
        );
        _propagateYamlRefs(usedIds, catalog.yamlRefTargets);
      }
    }

    final unusedPaths = [
      for (final entry in catalog.idToPath.entries)
        if (!usedIds.contains(entry.key)) entry.value,
    ]..sort();

    return UnusedI18nReport(
      scannedFiles: libFiles.length,
      totalEntries: catalog.idToPath.length,
      usedEntries: usedIds.length,
      unusedPaths: List.unmodifiable(unusedPaths),
    );
  }

  static List<String> _collectLibFiles(String packagesDirPath) {
    final packagesDir = Directory(packagesDirPath);
    if (!packagesDir.existsSync()) return const [];
    final files = <String>[];
    for (final entity in packagesDir.listSync().whereType<Directory>()) {
      if (p.basename(entity.path) == 'foxy_i18n') continue;
      final libDir = Directory(p.join(entity.path, 'lib'));
      if (!libDir.existsSync()) continue;
      for (final file
          in libDir
              .listSync(recursive: true, followLinks: false)
              .whereType<File>()) {
        final filePath = p.normalize(p.absolute(file.path));
        if (!filePath.endsWith('.dart')) continue;
        if (filePath.endsWith('.g.dart') || filePath.endsWith('.gr.dart')) {
          continue;
        }
        files.add(filePath);
      }
    }
    files.sort();
    return files;
  }

  static _CatalogIndex _loadCatalog(String i18nDir) {
    final zhFiles = CatalogSymbols.readLocaleFiles(
      p.join(i18nDir, 'locales', 'zh-CN'),
    );
    final parsed = LanguageSchema.parse(zhFiles);

    final idToPath = <String, String>{};
    final pathToId = <String, String>{};
    final constMap = <(String, String), String>{};
    final constClasses = <String>{};
    final accessorMap = <(String, String), String>{};
    final groupChildren = <String, Map<String, String>>{};
    final leafAt = <String, String>{};
    final typeNameToGroup = <String, String>{
      'FoxyTexts': '',
      'FoxyMessageAccessors': '',
    };
    final tokensById = <String, Set<String>>{};

    for (final term in parsed.schema.terms) {
      final path = term.path;
      final id = CatalogSymbols.symbolOf(path);
      idToPath[id] = path;
      pathToId[path] = id;
      final tokens = tokensById.putIfAbsent(id, () => <String>{id});

      if (term.names.isEmpty && FoxyCatalogRules.emitsConstMessage(path)) {
        final target = CatalogSymbols.constTargetOf(path);
        constMap[(target.className, target.member)] = id;
        constClasses.add(target.className);
        tokens.add(target.member);
      }

      if (!FoxyCatalogRules.constantsOnly(path)) {
        final parts = path.split('.');
        var group = '';
        for (var i = 0; i < parts.length; i++) {
          final part = parts[i];
          final next = group.isEmpty ? part : '$group.$part';
          groupChildren.putIfAbsent(group, () => {})[part] = next;
          if (i < parts.length - 1) {
            typeNameToGroup[CatalogSymbols.accessorTypeOf(next)] = next;
          } else {
            leafAt[next] = id;
            accessorMap[(CatalogSymbols.accessorTypeOf(group), part)] = id;
            tokens.add(part);
          }
          group = next;
        }
      }
    }

    final yamlRefTargets = <String, String>{};
    for (final term in parsed.schema.terms) {
      final ref = term.ref;
      if (ref == null) continue;
      final sourceId = pathToId[term.path];
      final targetId = pathToId[ref];
      if (sourceId != null && targetId != null) {
        yamlRefTargets[sourceId] = targetId;
      }
    }

    return _CatalogIndex(
      idToPath: idToPath,
      allIds: idToPath.keys.toSet(),
      constMap: constMap,
      constClasses: constClasses,
      accessorMap: accessorMap,
      groupChildren: groupChildren,
      leafAt: leafAt,
      typeNameToGroup: typeNameToGroup,
      tokensById: tokensById,
      yamlRefTargets: yamlRefTargets,
    );
  }

  static void _propagateYamlRefs(
    Set<String> usedIds,
    Map<String, String> yamlRefTargets,
  ) {
    final inherited = <String>{};
    for (final id in usedIds) {
      final target = yamlRefTargets[id];
      if (target != null) inherited.add(target);
    }
    usedIds.addAll(inherited);
  }

  static Future<void> _resolveCandidates({
    required List<String> candidateFiles,
    required _CatalogIndex catalog,
    required Set<String> usedIds,
    String? sdkPath,
  }) async {
    final collection = AnalysisContextCollection(
      includedPaths: candidateFiles,
      sdkPath: sdkPath,
    );
    try {
      for (final filePath in candidateFiles) {
        final context = collection.contextFor(filePath);
        final result = await context.currentSession.getResolvedUnit(filePath);
        if (result is! ResolvedUnitResult) continue;
        result.unit.accept(
          _SemanticReferenceVisitor(
            constMap: catalog.constMap,
            accessorMap: catalog.accessorMap,
            allIds: catalog.allIds,
            found: usedIds,
          ),
        );
      }
    } finally {
      await collection.dispose();
    }
  }
}

final class _CatalogIndex {
  final Map<String, String> idToPath;
  final Set<String> allIds;
  final Map<(String, String), String> constMap;
  final Set<String> constClasses;
  final Map<(String, String), String> accessorMap;
  final Map<String, Map<String, String>> groupChildren;
  final Map<String, String> leafAt;
  final Map<String, String> typeNameToGroup;
  final Map<String, Set<String>> tokensById;
  final Map<String, String> yamlRefTargets;

  const _CatalogIndex({
    required this.idToPath,
    required this.allIds,
    required this.constMap,
    required this.constClasses,
    required this.accessorMap,
    required this.groupChildren,
    required this.leafAt,
    required this.typeNameToGroup,
    required this.tokensById,
    required this.yamlRefTargets,
  });
}

/// Sound single-file AST visitor for Stage 1.
///
/// Only records a reference when the file imports `foxy_i18n` or
/// `foxy_text_scope.dart`, does not shadow `foxy_i18n` types locally, and the
/// receiver chain is provably bound via explicit type annotations
/// (`BuildContext`, `FoxyTexts`, `FoxyMessageAccessors`, `*Terms`, or a
/// same-file class declaring typed fields/getters) or local initializers.
/// Anything ambiguous is left untouched so Stage 2 resolves it semantically.
class _FastReferenceVisitor extends RecursiveAstVisitor<void> {
  final _CatalogIndex catalog;
  final Set<String> usedIds;
  final identifiers = <String>{};

  bool _hasI18nImport = false;
  bool _hasTextScopeImport = false;
  bool _allowContextT = false;
  bool _isSafeForFastPass = false;

  /// Same-file class member types: `(ClassName, memberName) -> catalogGroup`.
  final _classMemberGroup = <(String, String), String>{};

  /// Lexical variable/field bindings to a catalog group (`''` for root
  /// `FoxyTexts`/`FoxyMessageAccessors`, or `'a.b'` for `*Terms`).
  final _groupScopes = <Map<String, String>>[{}];

  /// Lexical variable/parameter bindings to explicit type names (`BuildContext`
  /// or same-file classes).
  final _typeScopes = <Map<String, String>>[{}];

  _FastReferenceVisitor({required this.catalog, required this.usedIds});

  void scan(CompilationUnit unit) {
    var shadowsI18n = false;
    var shadowsContextT = false;
    var isPartFile = false;

    for (final directive in unit.directives) {
      if (directive is ImportDirective) {
        final uri = directive.uri.stringValue ?? '';
        if (uri.startsWith('package:foxy_i18n/')) _hasI18nImport = true;
        if (uri.endsWith('/foxy_text_scope.dart')) _hasTextScopeImport = true;
      } else if (directive is PartOfDirective) {
        isPartFile = true;
      }
    }

    // Collect top-level declarations to detect local shadowing and index
    // same-file class fields/getters typed as `FoxyTexts` or `*Terms`.
    for (final decl in unit.declarations) {
      if (decl is ClassDeclaration) {
        final name = decl.namePart.typeName.lexeme;
        if (_isReservedI18nType(name)) shadowsI18n = true;
        _indexClassMembers(name, decl.body);
      } else if (decl is ExtensionTypeDeclaration) {
        final name = decl.namePart.typeName.lexeme;
        if (_isReservedI18nType(name)) shadowsI18n = true;
      } else if (decl is EnumDeclaration) {
        final name = decl.namePart.typeName.lexeme;
        if (_isReservedI18nType(name)) shadowsI18n = true;
      } else if (decl is ExtensionDeclaration) {
        final body = decl.body;
        if (body is BlockClassBody) {
          for (final member in body.members) {
            if (member is MethodDeclaration &&
                member.isGetter &&
                member.name.lexeme == 't') {
              shadowsContextT = true;
            }
          }
        }
      } else if (decl is TopLevelVariableDeclaration) {
        final typeName = _typeNameOf(decl.variables.type);
        final group = typeName == null
            ? null
            : catalog.typeNameToGroup[typeName];
        for (final variable in decl.variables.variables) {
          if (group != null) {
            _bindGroup(variable.name.lexeme, group);
          } else if (typeName != null) {
            _bindType(variable.name.lexeme, typeName);
          }
        }
      } else if (decl is FunctionDeclaration && decl.isGetter) {
        final typeName = _typeNameOf(decl.returnType);
        final group = typeName == null
            ? null
            : catalog.typeNameToGroup[typeName];
        if (group != null) {
          _bindGroup(decl.name.lexeme, group);
        } else if (typeName != null) {
          _bindType(decl.name.lexeme, typeName);
        }
      }
    }

    _isSafeForFastPass =
        !isPartFile && !shadowsI18n && (_hasI18nImport || _hasTextScopeImport);
    _allowContextT =
        _isSafeForFastPass && _hasTextScopeImport && !shadowsContextT;

    unit.accept(this);
  }

  @override
  void visitBlock(Block node) {
    _pushScope();
    super.visitBlock(node);
    _popScope();
  }

  @override
  void visitClassDeclaration(ClassDeclaration node) {
    _pushScope();
    if (_hasTextScopeImport &&
        node.extendsClause?.superclass.name.lexeme == 'State') {
      _bindType('context', 'BuildContext');
    }
    _bindClassMembers(node.body);
    super.visitClassDeclaration(node);
    _popScope();
  }

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    _pushScope();
    _bindParameters(node.functionExpression.parameters);
    super.visitFunctionDeclaration(node);
    _popScope();
  }

  @override
  void visitFunctionExpression(FunctionExpression node) {
    _pushScope();
    _bindParameters(node.parameters);
    super.visitFunctionExpression(node);
    _popScope();
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    _pushScope();
    _bindParameters(node.parameters);
    super.visitMethodDeclaration(node);
    _popScope();
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (_isSafeForFastPass) {
      _evalGroup(node);
    }
    super.visitMethodInvocation(node);
  }

  @override
  void visitMixinDeclaration(MixinDeclaration node) {
    _pushScope();
    _bindClassMembers(node.body);
    super.visitMixinDeclaration(node);
    _popScope();
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (_isSafeForFastPass) {
      final prefix = node.prefix.name;
      final name = node.identifier.name;
      if (_hasI18nImport &&
          prefix == 'FoxyMessageId' &&
          catalog.allIds.contains(name)) {
        usedIds.add(name);
      } else if (_hasI18nImport &&
          catalog.constMap.containsKey((prefix, name))) {
        usedIds.add(catalog.constMap[(prefix, name)]!);
      } else {
        _evalGroup(node);
      }
    }
    super.visitPrefixedIdentifier(node);
  }

  @override
  void visitPropertyAccess(PropertyAccess node) {
    if (_isSafeForFastPass) {
      final prop = node.propertyName.name;
      final target = node.realTarget;
      if (_hasI18nImport && target is PrefixedIdentifier) {
        final cls = target.identifier.name;
        if (cls == 'FoxyMessageId' && catalog.allIds.contains(prop)) {
          usedIds.add(prop);
          super.visitPropertyAccess(node);
          return;
        }
        final constId = catalog.constMap[(cls, prop)];
        if (constId != null) {
          usedIds.add(constId);
          super.visitPropertyAccess(node);
          return;
        }
      }
      _evalGroup(node);
    }
    super.visitPropertyAccess(node);
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    identifiers.add(node.name);
    super.visitSimpleIdentifier(node);
  }

  @override
  void visitVariableDeclarationList(VariableDeclarationList node) {
    final typeName = _typeNameOf(node.type);
    final explicitGroup = typeName == null
        ? null
        : catalog.typeNameToGroup[typeName];
    for (final variable in node.variables) {
      variable.initializer?.accept(this);
      if (!_isSafeForFastPass) continue;
      final group = explicitGroup ?? _evalGroup(variable.initializer);
      if (group != null) {
        _bindGroup(variable.name.lexeme, group);
      } else if (typeName != null) {
        _bindType(variable.name.lexeme, typeName);
      } else if (_allowContextT &&
          _isCurrentContextExpression(variable.initializer)) {
        _bindType(variable.name.lexeme, 'BuildContext');
      }
    }
  }

  void _bindClassMembers(ClassBody body) {
    if (body is! BlockClassBody) return;
    for (final member in body.members) {
      if (member is FieldDeclaration) {
        final typeName = _typeNameOf(member.fields.type);
        final explicitGroup = typeName == null
            ? null
            : catalog.typeNameToGroup[typeName];
        for (final variable in member.fields.variables) {
          final group = explicitGroup ?? _evalGroup(variable.initializer);
          if (group != null) {
            _bindGroup(variable.name.lexeme, group);
          } else if (typeName != null) {
            _bindType(variable.name.lexeme, typeName);
          }
        }
      } else if (member is MethodDeclaration && member.isGetter) {
        final typeName = _typeNameOf(member.returnType);
        final group = typeName == null
            ? null
            : catalog.typeNameToGroup[typeName];
        if (group != null) {
          _bindGroup(member.name.lexeme, group);
        } else if (typeName != null) {
          _bindType(member.name.lexeme, typeName);
        }
      }
    }
  }

  void _bindGroup(String name, String group) {
    _groupScopes.last[name] = group;
  }

  void _bindParameters(FormalParameterList? params) {
    if (params == null) return;
    for (final param in params.parameters) {
      if (param is RegularFormalParameter) {
        final name = param.name?.lexeme;
        if (name == null) continue;
        final typeName = _typeNameOf(param.type);
        if (typeName == null) {
          if (_hasTextScopeImport && _isImplicitContextName(name)) {
            _bindType(name, 'BuildContext');
          }
          continue;
        }
        final group = catalog.typeNameToGroup[typeName];
        if (group != null) {
          _bindGroup(name, group);
        } else {
          _bindType(name, typeName);
        }
      }
    }
  }

  void _bindType(String name, String typeName) {
    _typeScopes.last[name] = typeName;
  }

  String? _evalGroup(Expression? expr) {
    if (expr == null) return null;
    final unwrapped = expr.unParenthesized;
    if (unwrapped is SimpleIdentifier) {
      return _lookupGroup(unwrapped.name);
    }
    if (unwrapped is PrefixedIdentifier) {
      final prefix = unwrapped.prefix.name;
      final name = unwrapped.identifier.name;
      if (_hasI18nImport && _isRootTextsMember(prefix, name)) {
        return '';
      }
      if (_allowContextT &&
          name == 't' &&
          _lookupType(prefix) == 'BuildContext') {
        return '';
      }
      final prefixType = _lookupType(prefix);
      if (prefixType != null) {
        final memberGroup = _classMemberGroup[(prefixType, name)];
        if (memberGroup != null) return memberGroup;
      }
      final base = _lookupGroup(prefix);
      if (base != null) {
        return _step(base, name);
      }
      return null;
    }
    if (unwrapped is PropertyAccess) {
      final prop = unwrapped.propertyName.name;
      final target = unwrapped.realTarget.unParenthesized;
      if (_allowContextT && prop == 't' && target is SimpleIdentifier) {
        if (_lookupType(target.name) == 'BuildContext') {
          return '';
        }
      }
      if (_hasI18nImport &&
          target is PrefixedIdentifier &&
          _isRootTextsMember(target.identifier.name, prop)) {
        return '';
      }
      if (target is SimpleIdentifier) {
        final targetType = _lookupType(target.name);
        if (targetType != null) {
          final memberGroup = _classMemberGroup[(targetType, prop)];
          if (memberGroup != null) return memberGroup;
        }
      }
      final base = _evalGroup(target);
      if (base != null) {
        return _step(base, prop);
      }
      return null;
    }
    if (unwrapped is MethodInvocation) {
      final base = _evalGroup(unwrapped.realTarget);
      if (base != null) {
        return _step(base, unwrapped.methodName.name);
      }
    }
    return null;
  }

  void _indexClassMembers(String className, ClassBody body) {
    if (body is! BlockClassBody) return;
    for (final member in body.members) {
      if (member is FieldDeclaration) {
        final typeName = _typeNameOf(member.fields.type);
        final group = typeName == null
            ? null
            : catalog.typeNameToGroup[typeName];
        if (group == null) continue;
        for (final variable in member.fields.variables) {
          _classMemberGroup[(className, variable.name.lexeme)] = group;
        }
      } else if (member is MethodDeclaration && member.isGetter) {
        final typeName = _typeNameOf(member.returnType);
        final group = typeName == null
            ? null
            : catalog.typeNameToGroup[typeName];
        if (group != null) {
          _classMemberGroup[(className, member.name.lexeme)] = group;
        }
      }
    }
  }

  bool _isReservedI18nType(String name) =>
      name == 'FoxyMessageId' ||
      catalog.typeNameToGroup.containsKey(name) ||
      catalog.constClasses.contains(name);

  bool _isRootTextsMember(String className, String memberName) =>
      (className == 'FoxyTexts' &&
          (memberName == 'msg' ||
              memberName == 'chinese' ||
              memberName == 'english')) ||
      (className == 'FoxyMessageAccessors' && memberName == 'msg');

  String? _lookupGroup(String name) {
    for (var i = _groupScopes.length - 1; i >= 0; i--) {
      final group = _groupScopes[i][name];
      if (group != null) return group;
    }
    return null;
  }

  String? _lookupType(String name) {
    for (var i = _typeScopes.length - 1; i >= 0; i--) {
      final typeName = _typeScopes[i][name];
      if (typeName != null) return typeName;
    }
    return null;
  }

  void _popScope() {
    _groupScopes.removeLast();
    _typeScopes.removeLast();
  }

  void _pushScope() {
    _groupScopes.add({});
    _typeScopes.add({});
  }

  String? _step(String group, String member) {
    final next = catalog.groupChildren[group]?[member];
    if (next == null) return null;
    final leaf = catalog.leafAt[next];
    if (leaf != null) {
      usedIds.add(leaf);
      return null;
    }
    return next;
  }

  static bool _isCurrentContextExpression(Expression? expr) {
    if (expr == null) return false;
    var current = expr.unParenthesized;
    while (current is PostfixExpression && current.operator.lexeme == '!') {
      current = current.operand.unParenthesized;
    }
    return switch (current) {
      PrefixedIdentifier(:final identifier) =>
        identifier.name == 'currentContext',
      PropertyAccess(:final propertyName) =>
        propertyName.name == 'currentContext',
      _ => false,
    };
  }

  static bool _isImplicitContextName(String name) =>
      name == 'context' || name == 'ctx' || name.endsWith('Context');

  static String? _typeNameOf(TypeAnnotation? type) {
    if (type is NamedType) return type.name.lexeme;
    return null;
  }
}

class _SemanticReferenceVisitor extends RecursiveAstVisitor<void> {
  final Map<(String, String), String> constMap;
  final Map<(String, String), String> accessorMap;
  final Set<String> allIds;
  final Set<String> found;

  _SemanticReferenceVisitor({
    required this.constMap,
    required this.accessorMap,
    required this.allIds,
    required this.found,
  });

  @override
  void visitMethodInvocation(MethodInvocation node) {
    _record(node.methodName.element);
    super.visitMethodInvocation(node);
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    _record(node.element);
    super.visitPrefixedIdentifier(node);
  }

  @override
  void visitPropertyAccess(PropertyAccess node) {
    _record(node.propertyName.element);
    super.visitPropertyAccess(node);
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    _record(node.element);
    super.visitSimpleIdentifier(node);
  }

  void _record(Element? element) {
    if (element == null) return;
    final libUri = element.library?.uri.toString() ?? '';
    if (!libUri.startsWith('package:foxy_i18n/')) return;

    final enclosing = element.enclosingElement?.name;
    final name = element.name;
    if (enclosing == null || name == null) return;

    if (enclosing == 'FoxyMessageId' && allIds.contains(name)) {
      found.add(name);
      return;
    }
    final constId = constMap[(enclosing, name)];
    if (constId != null) {
      found.add(constId);
      return;
    }
    final accessorId = accessorMap[(enclosing, name)];
    if (accessorId != null) {
      found.add(accessorId);
    }
  }
}
