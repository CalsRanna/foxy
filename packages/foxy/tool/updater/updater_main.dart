/// Foxy update helper (compiled standalone, no Flutter runtime).
///
/// Build:
/// `dart compile exe tool/updater/updater_main.dart -o <Release>/foxy_updater.exe`
///
/// Execution flow:
/// 1. If not already under `%TEMP%`, self-copy to `%TEMP%` and restart
///    detached with `--wait-updater-pid <pid>`; the old instance exits
///    immediately (so the running binary is never locked during replacement);
/// 2. Clean up historical helper copies under `%TEMP%`;
/// 3. Poll-wait for the main process (`--wait-pid`, up to 10 minutes; on
///    timeout, skip the swap and restart the app directly) and the launcher
///    updater (`--wait-updater-pid`, up to 30 seconds) to exit;
/// 4. Use [UpdateSwapper.applyUpdate] to mirror the new version onto the
///    app directory, retaining the paths in [UpdateSwapper.preservedRelPaths];
/// 5. Delete the update temp directory;
/// 6. Restart the main program detached with the app directory as its working
///    directory so the helper exits immediately.
///
/// Diagnostic logs throughout are written to `%TEMP%\foxy_updater.log`
/// (English).
library;

import 'dart:io';

import 'package:foxy/shared/platform/update_swapper.dart';
import 'package:path/path.dart' as p;

Future<void> main(List<String> args) => UpdaterMain.run(args);

abstract final class UpdaterMain {
  /// Log path: `%TEMP%\foxy_updater.log`.
  static final String updaterLogPath = p.join(
    Directory.systemTemp.path,
    'foxy_updater.log',
  );

  /// Cap on waiting for the main process to exit.
  static const waitTimeout = Duration(minutes: 10);

  /// Cap on waiting for the launcher updater process to exit.
  static const launcherWaitTimeout = Duration(seconds: 30);

  static Future<void> run(
    List<String> args, {
    String? resolvedExecutable,
    Directory? tempDir,
    int? currentPid,
    String? logPath,
    Future<void> Function(
      String executable,
      List<String> arguments, {
      String? workingDirectory,
      ProcessStartMode mode,
    })?
    startProcess,
    Future<bool> Function(int pid, Duration timeout)? waitForProcessExit,
    void Function(int code)? exitProcess,
  }) async {
    final options = _parseArgs(args);
    final log = _Logger(logPath ?? updaterLogPath);
    final executable = resolvedExecutable ?? Platform.resolvedExecutable;
    final workTempDir = tempDir ?? Directory.systemTemp;
    final activePid = currentPid ?? pid;
    final launcher = startProcess ?? _defaultStartProcess;
    final waitExit = waitForProcessExit ?? _waitForProcessExit;
    final terminate = exitProcess ?? exit;

    final appDir = options['--app-dir'];
    final updateDir = options['--update-dir'];
    final waitPid = int.tryParse(options['--wait-pid'] ?? '');
    final waitUpdaterPid = int.tryParse(options['--wait-updater-pid'] ?? '');
    final appExe = options['--app-exe'] ?? UpdateSwapper.appExeName;
    if (appDir == null || updateDir == null || waitPid == null) {
      log.e(
        'Usage: foxy_updater --app-dir <dir> --update-dir <dir> '
        '--wait-pid <pid> [--app-exe <name>] [--wait-updater-pid <pid>]',
      );
      terminate(2);
      return;
    }

    // 1. Self-copy to %TEMP% and restart detached so this process exits
    //    immediately and does not lock its own binary during the swap.
    if (!_isInDir(executable, workTempDir.path)) {
      final copyPath = p.join(workTempDir.path, 'foxy_updater_$activePid.exe');
      log.i('Self-copy to $copyPath');
      await File(executable).copy(copyPath);
      await launcher(copyPath, [
        ...args,
        '--wait-updater-pid',
        '$activePid',
      ], mode: ProcessStartMode.detached);
      return;
    }

    // 2. Clean up historical copies (keeping itself).
    await _cleanupStaleCopies(log, workTempDir, executable);

    // 3. Wait for the main process and launcher updater to exit.
    log.i('Waiting for main process (pid=$waitPid) to exit');
    final exited = await waitExit(waitPid, waitTimeout);
    if (!exited) {
      log.e('Timed out waiting for main process; skipping swap');
      await _relaunchApp(log, appDir, appExe, launcher);
      terminate(3);
      return;
    }
    if (waitUpdaterPid != null) {
      log.i('Waiting for launcher updater (pid=$waitUpdaterPid) to exit');
      final launcherExited = await waitExit(
        waitUpdaterPid,
        launcherWaitTimeout,
      );
      if (!launcherExited) {
        log.e('Timed out waiting for launcher updater; continuing swap');
      }
    }

    // 4. Mirror-replace.
    log.i('Applying update from $updateDir to $appDir');
    final result = await UpdateSwapper.applyUpdate(
      appDir: Directory(appDir),
      payloadRoot: Directory(updateDir),
    );
    if (result.hasFailures) {
      final detail = result.failures
          .map((failure) => failure.toString())
          .join('; ');
      log.e('Swap completed with failures: $detail');
    } else {
      log.i('Swap completed');
    }

    // 5. Delete the update temp directory.
    await _deleteWithRetry(
      Directory(p.join(appDir, UpdateSwapper.tempDirName)),
      log,
    );

    // 6. Restart the main program detached so the helper exits immediately.
    await _relaunchApp(log, appDir, appExe, launcher);
    log.i('Updater finished');
  }

  /// Cleans up historical `foxy_updater_*.exe` copies under [tempDir]
  /// (keeping [currentExecutable]).
  static Future<void> _cleanupStaleCopies(
    _Logger log,
    Directory tempDir,
    String currentExecutable,
  ) async {
    final current = p.normalize(currentExecutable).toLowerCase();
    try {
      final entities = await tempDir.list().toList();
      for (final entity in entities) {
        if (entity is! File) continue;
        final name = p.basename(entity.path);
        final entityPath = p.normalize(entity.path).toLowerCase();
        if (name.startsWith('foxy_updater_') && entityPath != current) {
          try {
            await entity.delete();
            log.i('Cleaned up stale copy $name');
          } catch (error) {
            log.e('Failed to clean $name: $error');
          }
        }
      }
    } catch (error) {
      log.e('Failed to list temp dir: $error');
    }
  }

  static Future<void> _defaultStartProcess(
    String executable,
    List<String> arguments, {
    String? workingDirectory,
    ProcessStartMode mode = ProcessStartMode.normal,
  }) async {
    await Process.start(
      executable,
      arguments,
      workingDirectory: workingDirectory,
      mode: mode,
    );
  }

  /// Deletes a directory (3 retries, 300ms apart).
  static Future<void> _deleteWithRetry(Directory dir, _Logger log) async {
    for (var attempt = 0; attempt < 3; attempt += 1) {
      try {
        if (await dir.exists()) {
          await dir.delete(recursive: true);
        }
        log.i('Removed ${dir.path}');
        return;
      } catch (error) {
        if (attempt == 2) {
          log.e('Failed to remove ${dir.path}: $error');
        }
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }
    }
  }

  /// Whether [path] is located under [dirPath].
  static bool _isInDir(String path, String dirPath) {
    final normalized = p.normalize(path).toLowerCase();
    final dir = p.normalize(dirPath).toLowerCase();
    return p.dirname(normalized) == dir;
  }

  /// Parses `--key value` style arguments.
  static Map<String, String> _parseArgs(List<String> args) {
    final options = <String, String>{};
    for (var index = 0; index < args.length; index += 2) {
      if (index + 1 < args.length && args[index].startsWith('--')) {
        options[args[index]] = args[index + 1];
      }
    }
    return options;
  }

  /// Restarts the main program detached with the app directory as its working
  /// directory.
  static Future<void> _relaunchApp(
    _Logger log,
    String appDir,
    String appExe,
    Future<void> Function(
      String executable,
      List<String> arguments, {
      String? workingDirectory,
      ProcessStartMode mode,
    })
    startProcess,
  ) async {
    final exePath = p.join(appDir, appExe);
    log.i('Relaunching $exePath');
    try {
      await startProcess(
        exePath,
        const [],
        workingDirectory: appDir,
        mode: ProcessStartMode.detached,
      );
    } catch (error) {
      log.e('Failed to relaunch $exePath: $error');
    }
  }

  /// Polls tasklist waiting for the process to exit; returns whether it
  /// exited before the timeout.
  static Future<bool> _waitForProcessExit(
    int targetPid,
    Duration timeout,
  ) async {
    final deadline = DateTime.now().add(timeout);
    final pidPattern = RegExp('(^|\\s)$targetPid(\\s|\$)');
    while (DateTime.now().isBefore(deadline)) {
      try {
        final result = await Process.run('tasklist', [
          '/FI',
          'PID eq $targetPid',
          '/NH',
        ]);
        final alive =
            result.exitCode == 0 &&
            pidPattern.hasMatch(result.stdout.toString());
        if (!alive) return true;
      } catch (error) {
        // On tasklist failure, wait conservatively rather than swapping
        // early.
      }
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    return false;
  }
}

/// Appends to the log.
class _Logger {
  final String path;

  _Logger(this.path);

  void e(String message) => _write('ERROR', message);

  void i(String message) => _write('INFO', message);

  void _write(String level, String message) {
    try {
      File(path).writeAsStringSync(
        '[${DateTime.now().toIso8601String()}][$level] $message\n',
        mode: FileMode.append,
      );
    } catch (_) {
      // A logging failure never affects the update flow.
    }
  }
}
