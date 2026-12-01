import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('All list pages use FoxyListPageLayout and FoxyTableSection', () {
    final pageDir = _pageDir();
    final offenders = <String>[];

    for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('_list_page.dart')) continue;
      final source = file.readAsStringSync();
      if (!source.contains('FoxyListPageLayout(') ||
          !source.contains('FoxyTableSection(')) {
        offenders.add(p.normalize(file.path));
      }
    }

    expect(
      offenders,
      isEmpty,
      reason: 'Use FoxyListPageLayout and FoxyTableSection in every list page.',
    );
  });

  test('All sub-table views pin toolbar and header without shrinkWrap', () {
    final pageDir = _pageDir();
    final offenders = <String>[];

    for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('_view.dart')) continue;
      final source = file.readAsStringSync();
      if (!source.contains('FoxyDataTable<')) continue;

      final normalized = p.normalize(file.path);
      if (!source.contains('FoxyTableSection(') ||
          !source.contains('card: false')) {
        offenders.add('$normalized: missing FoxyTableSection(card: false)');
      }
      if (source.contains('shrinkWrap: true')) {
        offenders.add('$normalized: still sets shrinkWrap: true');
      }
      if (!source.contains('pinnedRowCount: 1')) {
        offenders.add('$normalized: missing pinnedRowCount: 1');
      }
    }

    expect(
      offenders,
      isEmpty,
      reason:
          'Sub-table views must use FoxyTableSection(card: false) with '
          'pinnedRowCount: 1 so toolbars and headers stay pinned.',
    );
  });

  test('Detail pages do not wrap tab views in SingleChildScrollView', () {
    final pageDir = _pageDir();
    final offenders = <String>[];

    for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('_detail_page.dart')) continue;
      final source = file.readAsStringSync();
      if (source.contains('SingleChildScrollView')) {
        offenders.add(p.normalize(file.path));
      }
    }

    expect(
      offenders,
      isEmpty,
      reason:
          'Detail pages must pass tab views directly to FoxyTab so sub-table '
          'views scroll within their bounded viewport.',
    );
  });
}

Directory _pageDir() {
  for (final candidate in ['lib/page', 'packages/foxy/lib/page']) {
    final dir = Directory(candidate);
    if (dir.existsSync()) return dir;
  }
  fail('Could not locate lib/page to run table layout guard checks.');
}
