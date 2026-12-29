import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('every generated i18n default constant and namespace is referenced', () {
    final current = Directory.current.path.replaceAll('\\', '/');
    final repoRoot = current.endsWith('/packages/foxy')
        ? p.normalize(p.join(Directory.current.path, '..', '..'))
        : Directory.current.path;
    final idFile = File(
      p.join(
        repoRoot,
        'packages',
        'foxy_i18n',
        'lib',
        'src',
        'l10n',
        'foxy_text_id.g.dart',
      ),
    );
    expect(idFile.existsSync(), isTrue);

    final idPattern = RegExp(
      r'^\s+([a-zA-Z0-9_]+)\("([^"]+)"',
      multiLine: true,
    );
    final entries = [
      for (final m in idPattern.allMatches(idFile.readAsStringSync()))
        (symbol: m.group(1)!, path: m.group(2)!),
    ];
    expect(entries, isNotEmpty);

    final packagesDir = Directory(p.join(repoRoot, 'packages'));
    final tokens = <String>{};
    final buffer = StringBuffer();
    for (final entity in packagesDir.listSync(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final normalized = entity.path.replaceAll('\\', '/');
      if (!normalized.contains('/lib/')) continue;
      if (normalized.contains('packages/foxy_i18n/lib/src/l10n/') &&
          normalized.endsWith('.g.dart')) {
        continue;
      }
      if (normalized.endsWith('foxy_defaults.g.dart') ||
          normalized.endsWith('game_defaults.g.dart') ||
          normalized.endsWith('foxy_ui_defaults.g.dart')) {
        continue;
      }
      final content = entity.readAsStringSync();
      buffer.writeln(content);
      for (final m in RegExp(
        r'\b[a-zA-Z_][a-zA-Z0-9_]*\b',
      ).allMatches(content)) {
        tokens.add(m.group(0)!);
      }
    }
    final compact = buffer.toString().replaceAll(RegExp(r'\s*\.\s*'), '.');

    final unusedDefaults = <String>[];
    final namespaces = <String>{};
    for (final entry in entries) {
      final parts = entry.path.split('.');
      final root = parts.first;
      final leaf = parts.last;
      switch (root) {
        case 'metadata' || 'filters' || 'definitions' || 'uiDefaults':
          if (!tokens.contains(entry.symbol)) unusedDefaults.add(entry.path);
        case 'tabs':
          if (!tokens.contains(entry.symbol) && !tokens.contains(leaf)) {
            unusedDefaults.add(entry.path);
          }
        case 'assets':
          if (!tokens.contains(entry.symbol) && !tokens.contains(leaf)) {
            unusedDefaults.add(entry.path);
          }
        case 'game':
          break;
        default:
          namespaces.add(parts.sublist(0, parts.length - 1).join('.'));
      }
    }

    final deadNamespaces = <String>[
      for (final ns in namespaces)
        if (!compact.contains('.${ns.split('.').last}') &&
            !compact.contains('${ns.split('.').last}.'))
          ns,
    ];

    expect(unusedDefaults, isEmpty);
    expect(deadNamespaces, isEmpty);
  });
}
