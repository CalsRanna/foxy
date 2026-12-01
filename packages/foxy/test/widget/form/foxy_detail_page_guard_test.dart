import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('All detail pages use standard first tab label and #key format', () {
    final pageDir = _pageDir();
    final offenders = <String>[];
    final firstTabPattern = RegExp(
      r"(?:tabs\s*=\s*(?:const\s*)?\[|tabs:\s*(?:const\s*)?\[)\s*Text\('([^']+)'\)",
    );
    final recordKeyPattern = RegExp(r'recordKey:\s*([^,\n]+)');

    for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('_detail_page.dart')) continue;
      final source = file.readAsStringSync();
      final normalized = p.normalize(file.path);

      if (!source.contains('FoxyDetailPageLayout(')) {
        offenders.add('$normalized: missing FoxyDetailPageLayout');
      }

      final tabMatch = firstTabPattern.firstMatch(source);
      if (tabMatch == null || tabMatch.group(1) != '基本信息') {
        offenders.add(
          '$normalized: first tab label must be 基本信息 (found ${tabMatch?.group(1)})',
        );
      }

      final keyMatch = recordKeyPattern.firstMatch(source);
      if (keyMatch != null && keyMatch.group(1)!.contains('·')) {
        offenders.add('$normalized: composite recordKey must use #a:b format');
      }
    }

    expect(
      offenders,
      isEmpty,
      reason:
          'Detail pages must use FoxyDetailPageLayout, name the first tab 基本信息, '
          'and format composite record keys as #a:b.',
    );
  });

  test('Detail form views use unified save toast and section title', () {
    final pageDir = _pageDir();
    final offenders = <String>[];
    final legacyToastPattern = RegExp(
      r"DialogUtil\.instance\.success\('[^']*已保存'\)",
    );
    final legacySectionPattern = RegExp(
      r"FoxyFormSection\([^)]*title:\s*'基础信息'",
      dotAll: true,
    );

    for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('_view.dart')) continue;
      final source = file.readAsStringSync();
      if (!source.contains('FoxyDetailFormScope(')) continue;
      final normalized = p.normalize(file.path);

      if (legacyToastPattern.hasMatch(source)) {
        offenders.add('$normalized: use unified save success toast 保存成功');
      }
      if (legacySectionPattern.hasMatch(source)) {
        offenders.add('$normalized: rename section title 基础信息 to 基本信息');
      }
    }

    expect(
      offenders,
      isEmpty,
      reason:
          'Detail form views must toast 保存成功 after persisting and use 基本信息 '
          'instead of 基础信息 for the primary section.',
    );
  });
}

Directory _pageDir() {
  for (final candidate in ['lib/page', 'packages/foxy/lib/page']) {
    final dir = Directory(candidate);
    if (dir.existsSync()) return dir;
  }
  fail('Could not locate lib/page to run detail page guard checks.');
}
