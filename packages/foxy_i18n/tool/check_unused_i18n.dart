import 'dart:io';

import 'package:path/path.dart' as p;

import 'src/unused_i18n_scanner.dart';

Future<void> main(List<String> args) async {
  final workspaceRoot = args.isNotEmpty
      ? p.normalize(p.absolute(args.first))
      : _findWorkspaceRoot();
  final report = await UnusedI18nScanner.scanWorkspace(workspaceRoot);

  if (report.hasUnused) {
    stderr.writeln(
      'Found ${report.unusedPaths.length} unused i18n '
      '${report.unusedPaths.length == 1 ? 'entry' : 'entries'} '
      '(scanned ${report.scannedFiles} files, '
      '${report.usedEntries}/${report.totalEntries} active):',
    );
    for (final path in report.unusedPaths) {
      stderr.writeln('  - $path');
    }
    stderr.writeln(
      'Remove unused keys from locales/{zh-CN,en-US}/ and run '
      '`dart run tool/generate_i18n.dart` in packages/foxy_i18n.',
    );
    exitCode = 1;
    return;
  }

  stdout.writeln(
    'All ${report.totalEntries} i18n entries are referenced '
    '(scanned ${report.scannedFiles} files).',
  );
}

String _findWorkspaceRoot() {
  var current = Directory.current.absolute;
  while (true) {
    if (Directory(p.join(current.path, 'packages', 'foxy_i18n')).existsSync()) {
      return current.path;
    }
    final parent = current.parent;
    if (parent.path == current.path) {
      throw StateError(
        'Could not locate workspace root containing packages/foxy_i18n '
        'from ${Directory.current.path}.',
      );
    }
    current = parent;
  }
}
