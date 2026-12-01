import 'dart:io';

import 'package:logger/logger.dart';
import 'package:path/path.dart' as p;

class LoggerUtil {
  static final instance = LoggerUtil._();

  /// Error log location: `data/error.log` under the runtime working
  /// directory, next to config.yaml.
  static String get defaultErrorLogPath =>
      p.join(Directory.current.path, 'data', 'error.log');

  final _logger = Logger(printer: _PlainPrinter());

  /// Mirrors warnings and errors into the error log file once
  /// [openErrorLog] has been called; null until then (e.g. in tests).
  Logger? _errorFileLogger;

  LoggerUtil._();

  void d(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.d(message, time: time, error: error, stackTrace: stackTrace);
  }

  void e(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.e(message, time: time, error: error, stackTrace: stackTrace);
    _errorFileLogger?.e(
      message,
      time: time,
      error: error,
      stackTrace: stackTrace,
    );
  }

  void i(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.i(message, time: time, error: error, stackTrace: stackTrace);
  }

  /// Truncates the file at [path] and appends every later warning and error
  /// to it, in debug and release builds alike, so users can attach it to
  /// bug reports.
  void openErrorLog(String path) {
    final file = File(path);
    try {
      file.parent.createSync(recursive: true);
      file.writeAsStringSync('');
    } on FileSystemException catch (error) {
      _logger.w('Failed to open error log $path: $error');
      return;
    }
    _errorFileLogger = Logger(
      filter: ProductionFilter(),
      printer: _PlainPrinter(),
      output: _ErrorFileOutput(file),
      level: Level.warning,
    );
  }

  void w(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.w(message, time: time, error: error, stackTrace: stackTrace);
    _errorFileLogger?.w(
      message,
      time: time,
      error: error,
      stackTrace: stackTrace,
    );
  }
}

class _ErrorFileOutput extends LogOutput {
  final File file;

  _ErrorFileOutput(this.file);

  @override
  void output(OutputEvent event) {
    try {
      // Synchronous flushed append so entries survive a crash right after.
      file.writeAsStringSync(
        '${event.lines.join('\n')}\n',
        mode: FileMode.append,
        flush: true,
      );
    } on FileSystemException {
      // Logging must never break the app; the console copy still exists.
    }
  }
}

class _PlainPrinter extends LogPrinter {
  @override
  List<String> log(LogEvent event) {
    final level = event.level.name.toUpperCase();
    final time = event.time.toString().substring(0, 19);
    final error = event.error;
    var message = '[$level][$time] ${event.message}';
    if (error != null) {
      message += '\nError: $error';
    }
    if (const bool.fromEnvironment(
      'FOXY_LOG_STACK_TRACES',
      defaultValue: true,
    )) {
      final stackTrace =
          event.stackTrace ?? (error is Error ? error.stackTrace : null);
      if (stackTrace != null) {
        message += '\n$stackTrace';
      }
    }
    return [message];
  }
}
