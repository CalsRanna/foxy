import 'dart:io';

import 'package:foxy/shared/platform/update_swapper.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../../../tool/updater/updater_main.dart';

void main() {
  late Directory baseDir;
  late Directory appDir;
  late Directory tempDir;
  late Directory updateDir;
  late String logPath;

  setUp(() {
    baseDir = Directory.systemTemp.createTempSync('foxy_updater_main_test_');
    appDir = Directory(p.join(baseDir.path, 'app'))..createSync();
    tempDir = Directory(p.join(baseDir.path, 'temp'))..createSync();
    updateDir = Directory(p.join(appDir.path, UpdateSwapper.tempDirName))
      ..createSync(recursive: true);
    logPath = p.join(tempDir.path, 'foxy_updater.log');
  });

  tearDown(() {
    baseDir.deleteSync(recursive: true);
  });

  test('Self-copy phase launches detached copy with launcher PID and does not swap', () async {
    final stagedUpdater = File(
      p.join(updateDir.path, UpdateSwapper.updaterExeName),
    )..writeAsStringSync('new-updater-binary');
    File(p.join(appDir.path, 'foxy.exe')).writeAsStringSync('old-app');
    File(p.join(updateDir.path, 'foxy.exe')).writeAsStringSync('new-app');

    String? launchedExe;
    List<String>? launchedArgs;
    ProcessStartMode? launchedMode;

    await UpdaterMain.run(
      [
        '--app-dir',
        appDir.path,
        '--update-dir',
        updateDir.path,
        '--wait-pid',
        '4321',
        '--app-exe',
        UpdateSwapper.appExeName,
      ],
      resolvedExecutable: stagedUpdater.path,
      tempDir: tempDir,
      currentPid: 9876,
      logPath: logPath,
      startProcess:
          (
            exe,
            args, {
            workingDirectory,
            mode = ProcessStartMode.normal,
          }) async {
            launchedExe = exe;
            launchedArgs = args;
            launchedMode = mode;
          },
    );

    final expectedCopy = File(p.join(tempDir.path, 'foxy_updater_9876.exe'));
    expect(expectedCopy.existsSync(), isTrue);
    expect(expectedCopy.readAsStringSync(), 'new-updater-binary');
    expect(launchedExe, expectedCopy.path);
    expect(launchedMode, ProcessStartMode.detached);
    expect(
      launchedArgs,
      containsAllInOrder([
        '--app-dir',
        appDir.path,
        '--update-dir',
        updateDir.path,
        '--wait-pid',
        '4321',
        '--app-exe',
        UpdateSwapper.appExeName,
        '--wait-updater-pid',
        '9876',
      ]),
    );
    // App directory must remain untouched until the detached temp copy runs.
    expect(File(p.join(appDir.path, 'foxy.exe')).readAsStringSync(), 'old-app');
  });

  test('Temp copy waits for app and launcher updater, swaps updater and preserves sessions, then relaunches detached', () async {
    final runningCopy = File(p.join(tempDir.path, 'foxy_updater_9876.exe'))
      ..writeAsStringSync('running-copy');
    final staleCopy = File(p.join(tempDir.path, 'foxy_updater_1111.exe'))
      ..writeAsStringSync('stale-copy');

    File(p.join(appDir.path, 'foxy.exe')).writeAsStringSync('old-app');
    File(p.join(appDir.path, UpdateSwapper.updaterExeName))
        .writeAsStringSync('old-updater');
    File(p.join(appDir.path, 'data', 'session', 'chat.jsonl'))
      ..createSync(recursive: true)
      ..writeAsStringSync('saved chat');

    File(p.join(updateDir.path, 'foxy.exe')).writeAsStringSync('new-app');
    File(p.join(updateDir.path, UpdateSwapper.updaterExeName))
        .writeAsStringSync('new-updater');

    final waitedPids = <int>[];
    String? relaunchedExe;
    String? relaunchedWorkingDir;
    ProcessStartMode? relaunchedMode;

    await UpdaterMain.run(
      [
        '--app-dir',
        appDir.path,
        '--update-dir',
        updateDir.path,
        '--wait-pid',
        '4321',
        '--app-exe',
        UpdateSwapper.appExeName,
        '--wait-updater-pid',
        '9876',
      ],
      resolvedExecutable: runningCopy.path,
      tempDir: tempDir,
      currentPid: 9999,
      logPath: logPath,
      waitForProcessExit: (targetPid, timeout) async {
        waitedPids.add(targetPid);
        return true;
      },
      startProcess:
          (
            exe,
            args, {
            workingDirectory,
            mode = ProcessStartMode.normal,
          }) async {
            relaunchedExe = exe;
            relaunchedWorkingDir = workingDirectory;
            relaunchedMode = mode;
          },
    );

    expect(waitedPids, [4321, 9876]);
    expect(staleCopy.existsSync(), isFalse);
    expect(runningCopy.existsSync(), isTrue);
    expect(File(p.join(appDir.path, 'foxy.exe')).readAsStringSync(), 'new-app');
    expect(
      File(p.join(appDir.path, UpdateSwapper.updaterExeName))
          .readAsStringSync(),
      'new-updater',
    );
    expect(
      File(p.join(appDir.path, 'data', 'session', 'chat.jsonl'))
          .readAsStringSync(),
      'saved chat',
    );
    expect(updateDir.existsSync(), isFalse);
    expect(relaunchedExe, p.join(appDir.path, UpdateSwapper.appExeName));
    expect(relaunchedWorkingDir, appDir.path);
    expect(relaunchedMode, ProcessStartMode.detached);
  });

  test(
    'Timeout waiting for main process skips swap and relaunches detached',
    () async {
      final runningCopy = File(p.join(tempDir.path, 'foxy_updater_9876.exe'))
        ..writeAsStringSync('running-copy');
      File(p.join(appDir.path, 'foxy.exe')).writeAsStringSync('old-app');
      File(p.join(updateDir.path, 'foxy.exe')).writeAsStringSync('new-app');

      ProcessStartMode? relaunchedMode;
      int? exitCode;

      await UpdaterMain.run(
        [
          '--app-dir',
          appDir.path,
          '--update-dir',
          updateDir.path,
          '--wait-pid',
          '4321',
          '--app-exe',
          UpdateSwapper.appExeName,
        ],
        resolvedExecutable: runningCopy.path,
        tempDir: tempDir,
        currentPid: 9999,
        logPath: logPath,
        waitForProcessExit: (targetPid, timeout) async => false,
        startProcess:
            (
              exe,
              args, {
              workingDirectory,
              mode = ProcessStartMode.normal,
            }) async {
              relaunchedMode = mode;
            },
        exitProcess: (code) => exitCode = code,
      );

      expect(
        File(p.join(appDir.path, 'foxy.exe')).readAsStringSync(),
        'old-app',
      );
      expect(relaunchedMode, ProcessStartMode.detached);
      expect(exitCode, 3);
    },
  );
}
