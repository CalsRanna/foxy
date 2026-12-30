import 'dart:io';

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:path/path.dart' as p;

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

/// Scans workspace packages using Dart's static analyzer to find i18n entries
/// that are never referenced in non-generated `lib/` code.
///
/// Tracks `Foxy*Messages.*` constants, direct `FoxyMessageId.*` references,
/// fluent `*Terms` accessor calls (including local-variable aliases and
/// tear-offs), and single-hop `@common.*` YAML references from active entries.
abstract final class UnusedI18nScanner {
  static final _accessorGetterPattern = RegExp(
    r'^\s+R get (\w+) => _emit\(FoxyMessageId\.(\w+)\);',
  );
  static final _accessorMethodPattern = RegExp(
    r'^\s+R (\w+)\(.*\) => _emit\(FoxyMessageId\.(\w+),',
  );
  static final _accessorTypePattern = RegExp(
    r'^(?:class|extension type) (\w+)<R>',
  );
  static final _constClassPattern = RegExp(r'abstract final class (\w+)');
  static final _constMemberPattern = RegExp(
    r'static const (\w+) = FoxyMessage\.of\(FoxyMessageId\.(\w+)\);',
  );
  static final _idPattern = RegExp(r'^\s+(\w+)\("([^"]+)"', multiLine: true);

  /// Scans all packages under [workspaceRoot] (excluding `foxy_i18n` itself)
  /// and returns an [UnusedI18nReport] sorted by catalog path.
  static Future<UnusedI18nReport> scanWorkspace(
    String workspaceRoot, {
    String? sdkPath,
  }) async {
    final root = p.normalize(p.absolute(workspaceRoot));
    final i18nDir = p.join(root, 'packages', 'foxy_i18n');
    final catalog = _loadCatalog(i18nDir);

    final packagesDir = Directory(p.join(root, 'packages'));
    final includedPaths = <String>[
      for (final entity in packagesDir.listSync().whereType<Directory>())
        if (p.basename(entity.path) != 'foxy_i18n')
          if (Directory(p.join(entity.path, 'lib')).existsSync())
            p.normalize(p.absolute(p.join(entity.path, 'lib'))),
    ]..sort();

    final usedIds = <String>{};
    var scannedFiles = 0;

    if (includedPaths.isNotEmpty) {
      final collection = AnalysisContextCollection(
        includedPaths: includedPaths,
        sdkPath: sdkPath,
      );
      try {
        for (final context in collection.contexts) {
          for (final filePath in context.contextRoot.analyzedFiles()) {
            if (!filePath.endsWith('.dart')) continue;
            if (filePath.endsWith('.g.dart') || filePath.endsWith('.gr.dart')) {
              continue;
            }
            final result = await context.currentSession.getResolvedUnit(
              filePath,
            );
            if (result is! ResolvedUnitResult) continue;
            scannedFiles++;
            result.unit.accept(
              _ReferenceVisitor(
                constMap: catalog.constMap,
                accessorMap: catalog.accessorMap,
                allIds: catalog.allIds,
                found: usedIds,
              ),
            );
          }
        }
      } finally {
        await collection.dispose();
      }
    }

    // Propagate single-hop `@common.*` YAML references only from active entries.
    final inherited = <String>{};
    for (final id in usedIds) {
      final target = catalog.yamlRefTargets[id];
      if (target != null) inherited.add(target);
    }
    usedIds.addAll(inherited);

    final unusedPaths = [
      for (final entry in catalog.idToPath.entries)
        if (!usedIds.contains(entry.key)) entry.value,
    ]..sort();

    return UnusedI18nReport(
      scannedFiles: scannedFiles,
      totalEntries: catalog.idToPath.length,
      usedEntries: usedIds.length,
      unusedPaths: List.unmodifiable(unusedPaths),
    );
  }

  static _CatalogIndex _loadCatalog(String i18nDir) {
    final l10nDir = p.join(i18nDir, 'lib', 'src', 'l10n');

    final idToPath = <String, String>{};
    final pathToId = <String, String>{};
    final idsContent = File(p.join(l10nDir, 'foxy_message_ids.g.dart'))
        .readAsStringSync();
    for (final match in _idPattern.allMatches(idsContent)) {
      final id = match[1]!;
      final path = match[2]!;
      idToPath[id] = path;
      pathToId[path] = id;
    }

    final constMap = <(String, String), String>{};
    final constDir = Directory(p.join(l10nDir, 'const'));
    if (constDir.existsSync()) {
      for (final file in constDir.listSync().whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final text = file.readAsStringSync();
        final className = _constClassPattern.firstMatch(text)?[1];
        if (className == null) continue;
        for (final match in _constMemberPattern.allMatches(text)) {
          constMap[(className, match[1]!)] = match[2]!;
        }
      }
    }

    final accessorMap = <(String, String), String>{};
    final accessorsContent = File(
      p.join(l10nDir, 'foxy_message_accessors.g.dart'),
    ).readAsStringSync();
    String? currentType;
    for (final line in accessorsContent.split('\n')) {
      final typeMatch = _accessorTypePattern.firstMatch(line);
      if (typeMatch != null) {
        currentType = typeMatch[1]!;
        continue;
      }
      if (currentType == null) continue;
      final getterMatch = _accessorGetterPattern.firstMatch(line);
      if (getterMatch != null) {
        accessorMap[(currentType, getterMatch[1]!)] = getterMatch[2]!;
        continue;
      }
      final methodMatch = _accessorMethodPattern.firstMatch(line);
      if (methodMatch != null) {
        accessorMap[(currentType, methodMatch[1]!)] = methodMatch[2]!;
      }
    }

    final zhDir = Directory(p.join(i18nDir, 'locales', 'zh-CN'));
    final zhFiles = {
      for (final file
          in zhDir
              .listSync(recursive: true, followLinks: false)
              .whereType<File>())
        if (file.path.endsWith('.yaml'))
          p.relative(file.path, from: zhDir.path).split(p.separator).join('/'):
              file.readAsStringSync(),
    };
    final parsed = LanguageSchema.parse(zhFiles);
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
      accessorMap: accessorMap,
      yamlRefTargets: yamlRefTargets,
    );
  }
}

final class _CatalogIndex {
  final Map<String, String> idToPath;
  final Set<String> allIds;
  final Map<(String, String), String> constMap;
  final Map<(String, String), String> accessorMap;
  final Map<String, String> yamlRefTargets;

  const _CatalogIndex({
    required this.idToPath,
    required this.allIds,
    required this.constMap,
    required this.accessorMap,
    required this.yamlRefTargets,
  });
}

class _ReferenceVisitor extends RecursiveAstVisitor<void> {
  final Map<(String, String), String> constMap;
  final Map<(String, String), String> accessorMap;
  final Set<String> allIds;
  final Set<String> found;

  _ReferenceVisitor({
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
