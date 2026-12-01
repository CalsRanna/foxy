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

  test(
    'Table pages use FoxyContextMenu.showRecordActions and standard copy',
    () {
      final pageDir = _pageDir();
      final offenders = <String>[];
      final confirmPattern = RegExp(
        r'DialogUtil\.instance\.confirm\(([^;]+?)\);',
        dotAll: true,
      );

      for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
        final isListPage = file.path.endsWith('_list_page.dart');
        final isView = file.path.endsWith('_view.dart');
        if (!isListPage && !isView) continue;
        final source = file.readAsStringSync();
        if (!source.contains('FoxyDataTable<')) continue;

        final normalized = p.normalize(file.path);
        if (source.contains('FoxyContextMenu.show(')) {
          offenders.add('$normalized: use FoxyContextMenu.showRecordActions');
        }
        for (final match in confirmPattern.allMatches(source)) {
          final body = match.group(1)!;
          if (body.contains("title: '确认删除'") &&
              !body.contains("description: '确定要删除这条记录吗？此操作不可撤销。'")) {
            offenders.add('$normalized: non-standard delete confirmation copy');
          }
          if (body.contains("title: '确认复制'") &&
              !body.contains("description: '确定要复制这条记录吗？'")) {
            offenders.add('$normalized: non-standard copy confirmation copy');
          }
        }
      }

      expect(
        offenders,
        isEmpty,
        reason:
            'Tables must use FoxyContextMenu.showRecordActions and standard '
            'delete/copy confirmation wording.',
      );
    },
  );
}

Directory _pageDir() {
  for (final candidate in ['lib/page', 'packages/foxy/lib/page']) {
    final dir = Directory(candidate);
    if (dir.existsSync()) return dir;
  }
  fail('Could not locate lib/page to run table layout guard checks.');
}
