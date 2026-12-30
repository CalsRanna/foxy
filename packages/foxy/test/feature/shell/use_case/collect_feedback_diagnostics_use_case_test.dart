import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/repository/version_repository.dart';
import 'package:foxy/feature/shell/use_case/collect_feedback_diagnostics_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tempDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_feedback_diag_');
  });

  tearDown(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('collects version, DB, DBC summary, and sanitized error log', () async {
    final logFile = File(p.join(tempDir.path, 'data', 'error.log'));
    logFile.parent.createSync(recursive: true);
    logFile.writeAsStringSync(
      '[WARNING][2026-12-28 15:10:00] client=${tempDir.path}/client\n'
      '[ERROR][2026-12-28 15:11:00] password=topsecret\n',
    );

    final useCase = CollectFeedbackDiagnosticsUseCase(
      configUtil: _MemoryConfigUtil({
        'client_dir': '${tempDir.path}/client',
        'server_dir': '${tempDir.path}/server',
      }),
      versionRepository: VersionRepository(),
      loadAppVersion: () async => '1.5.4+154',
      loadDatabaseVersion: () async => '10.6.18-MariaDB',
      loadDbcSummary: () async => (26, 28),
      errorLogPathProvider: () => logFile.path,
      operatingSystemProvider: () => 'windows (11)',
      environmentProvider: () => const {'HOME': '/Users/tester'},
      workingDirectoryProvider: () => tempDir.path,
    );

    final diagnostics = await useCase.execute(localeEnabled: true);

    expect(diagnostics.appVersion, '1.5.4+154');
    expect(diagnostics.operatingSystem, 'windows (11)');
    expect(diagnostics.databaseVersion, '10.6.18-MariaDB');
    expect(diagnostics.localeEnabled, isTrue);
    expect(diagnostics.dbcImportedCount, 26);
    expect(diagnostics.dbcTotalCount, 28);
    expect(diagnostics.hasErrorLog, isTrue);
    expect(diagnostics.errorLogLineCount, 2);
    expect(diagnostics.errorLog, contains('client=<client_dir>'));
    expect(diagnostics.errorLog, contains('password=<redacted>'));
    expect(diagnostics.errorLog, isNot(contains('topsecret')));
  });

  test('degrades gracefully when probes fail and log file is absent', () async {
    final useCase = CollectFeedbackDiagnosticsUseCase(
      configUtil: _FailingConfigUtil(),
      versionRepository: VersionRepository(),
      loadAppVersion: () async => throw StateError('no package info'),
      loadDatabaseVersion: () async => throw StateError('db offline'),
      loadDbcSummary: () async => throw StateError('dbc check failed'),
      errorLogPathProvider: () => p.join(tempDir.path, 'missing.log'),
      operatingSystemProvider: () => 'macos (15)',
      environmentProvider: () => const {},
      workingDirectoryProvider: () => tempDir.path,
    );

    final diagnostics = await useCase.execute(localeEnabled: false);

    expect(diagnostics.appVersion, isNull);
    expect(FoxyTexts.chinese.resolve(diagnostics.appVersionLabel), '未知版本');
    expect(
      FoxyTexts.english.resolve(diagnostics.appVersionLabel),
      'Unknown version',
    );
    expect(FoxyTexts.chinese.resolve(diagnostics.databaseLabel), '未连接');
    expect(diagnostics.dbcStatus(FoxyTexts.chinese), '未检测');
    expect(FoxyTexts.chinese.resolve(diagnostics.localeLabel), '未启用');
    expect(diagnostics.hasErrorLog, isFalse);
    expect(diagnostics.errorLogLineCount, 0);
  });
}

class _FailingConfigUtil extends ConfigUtil {
  @override
  Future<Map<String, dynamic>> load() async =>
      throw const FileSystemException('denied');
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> _data;

  _MemoryConfigUtil(this._data);

  @override
  Future<Map<String, dynamic>> load() async => Map<String, dynamic>.from(_data);
}
