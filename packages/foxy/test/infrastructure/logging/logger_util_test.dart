import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tempDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_logger_test_');
  });

  tearDown(() {
    tempDir.deleteSync(recursive: true);
  });

  test(
    'openErrorLog creates missing directories and truncates old content',
    () {
      final path = p.join(tempDir.path, 'data', 'error.log');
      Directory(p.dirname(path)).createSync(recursive: true);
      File(path).writeAsStringSync('stale entry from last run\n');

      LoggerUtil.instance.openErrorLog(path);

      expect(File(path).readAsStringSync(), isEmpty);
    },
  );

  test('Only warnings and errors are written to the error log', () {
    final path = p.join(tempDir.path, 'data', 'error.log');
    LoggerUtil.instance.openErrorLog(path);

    LoggerUtil.instance.d('debug message');
    LoggerUtil.instance.i('info message');
    LoggerUtil.instance.w('warning message');
    LoggerUtil.instance.e('error message', error: StateError('boom'));

    final content = File(path).readAsStringSync();
    expect(content, isNot(contains('debug message')));
    expect(content, isNot(contains('info message')));
    expect(content, contains('[WARNING]'));
    expect(content, contains('warning message'));
    expect(content, contains('[ERROR]'));
    expect(content, contains('error message'));
    expect(content, contains('Bad state: boom'));
  });
}
