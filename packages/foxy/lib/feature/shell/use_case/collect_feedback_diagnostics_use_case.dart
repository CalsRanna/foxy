import 'dart:io';

import 'package:foxy/feature/shell/model/feedback_report.dart';
import 'package:foxy/feature/shell/repository/version_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Collects non-sensitive runtime diagnostics and the sanitized tail of
/// `data/error.log` for the in-app feedback dialog.
///
/// Every probe is best-effort so a missing log file, disconnected database, or
/// failed platform query never blocks the user from writing feedback.
class CollectFeedbackDiagnosticsUseCase {
  final ConfigUtil _configUtil;
  final VersionRepository _versionRepository;
  final Future<String?> Function()? _loadAppVersion;
  final Future<(int imported, int total)?> Function()? _loadDbcSummary;
  final Future<String?> Function()? _loadDatabaseVersion;
  final String Function() _errorLogPathProvider;
  final String Function() _operatingSystemProvider;
  final Map<String, String> Function() _environmentProvider;
  final String Function() _workingDirectoryProvider;

  CollectFeedbackDiagnosticsUseCase({
    required this._configUtil,
    VersionRepository? versionRepository,
    this._loadAppVersion,
    this._loadDbcSummary,
    this._loadDatabaseVersion,
    String Function()? errorLogPathProvider,
    String Function()? operatingSystemProvider,
    Map<String, String> Function()? environmentProvider,
    String Function()? workingDirectoryProvider,
  }) : _versionRepository = versionRepository ?? VersionRepository(),
       _errorLogPathProvider =
           errorLogPathProvider ?? (() => LoggerUtil.defaultErrorLogPath),
       _operatingSystemProvider =
           operatingSystemProvider ?? _defaultOperatingSystem,
       _environmentProvider =
           environmentProvider ?? (() => Platform.environment),
       _workingDirectoryProvider =
           workingDirectoryProvider ?? (() => Directory.current.path);

  Future<FeedbackDiagnostics> execute({required bool localeEnabled}) async {
    final config = await _safeLoadConfig();
    final results = await Future.wait<Object?>([
      _safeLoadAppVersion(),
      _safeLoadDatabaseVersion(),
      _safeLoadDbcSummary(),
      _safeReadErrorLog(config),
    ]);

    final appVersion = results[0] as String;
    final databaseVersion = results[1] as String?;
    final dbcSummary = results[2] as (int, int)?;
    final logTail = results[3] as ({String text, int lineCount});

    return FeedbackDiagnostics(
      appVersion: appVersion,
      channel: ReleaseChannel.installed.name,
      operatingSystem: _operatingSystemProvider(),
      databaseVersion: databaseVersion,
      localeEnabled: localeEnabled,
      dbcImportedCount: dbcSummary?.$1,
      dbcTotalCount: dbcSummary?.$2,
      errorLog: logTail.text,
      errorLogLineCount: logTail.lineCount,
    );
  }

  Future<String> _safeLoadAppVersion() async {
    final loader = _loadAppVersion;
    if (loader == null) {
      return FoxyTexts.chinese.resolve(
        FoxyMsg.metadataCollectFeedbackDiagnosticsUseCaseUnknownVersion,
      );
    }
    try {
      final version = (await loader())?.trim();
      if (version == null || version.isEmpty) {
        return FoxyTexts.chinese.resolve(
          FoxyMsg.metadataCollectFeedbackDiagnosticsUseCaseUnknownVersion,
        );
      }
      return version;
    } catch (_) {
      return FoxyTexts.chinese.resolve(
        FoxyMsg.metadataCollectFeedbackDiagnosticsUseCaseUnknownVersion,
      );
    }
  }

  Future<Map<String, dynamic>> _safeLoadConfig() async {
    try {
      return await _configUtil.load();
    } catch (_) {
      return const {};
    }
  }

  Future<String?> _safeLoadDatabaseVersion() async {
    try {
      if (_loadDatabaseVersion case final loader?) {
        return await loader();
      }
      if (Database.instance.config == null) return null;
      return await _versionRepository.getDatabaseVersion();
    } catch (_) {
      return null;
    }
  }

  Future<(int, int)?> _safeLoadDbcSummary() async {
    final loader = _loadDbcSummary;
    if (loader == null) return null;
    try {
      return await loader();
    } catch (_) {
      return null;
    }
  }

  Future<({String text, int lineCount})> _safeReadErrorLog(
    Map<String, dynamic> config,
  ) async {
    try {
      final file = File(_errorLogPathProvider());
      if (!await file.exists()) return (text: '', lineCount: 0);
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return (text: '', lineCount: 0);

      final env = _environmentProvider();
      final replacements = <String, String>{};
      void addPath(String? path, String placeholder) {
        final trimmed = path?.trim();
        if (trimmed != null && trimmed.isNotEmpty) {
          replacements[trimmed] = placeholder;
        }
      }

      addPath(config['client_dir']?.toString(), '<client_dir>');
      addPath(config['server_dir']?.toString(), '<server_dir>');
      addPath(config['dbc_dir']?.toString(), '<dbc_dir>');
      addPath(config['mpq_dir']?.toString(), '<mpq_dir>');
      addPath(_workingDirectoryProvider(), '<app_dir>');
      addPath(env['HOME'], '<home>');
      addPath(env['USERPROFILE'], '<home>');

      return FeedbackReport.extractSanitizedLogTail(
        raw,
        pathReplacements: replacements,
      );
    } catch (_) {
      return (text: '', lineCount: 0);
    }
  }

  static String _defaultOperatingSystem() {
    final os = Platform.operatingSystem;
    final version = Platform.operatingSystemVersion.trim();
    if (version.isEmpty) return os;
    return '$os ($version)';
  }
}
