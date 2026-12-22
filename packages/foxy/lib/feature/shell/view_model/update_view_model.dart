/// Update view model: a three-stage state machine of check → download →
/// restart.
///
/// Shared by the update dialog ([UpdateDialog]) and the startup auto-check
/// ([DashboardPage]).
/// Failure messages are mapped to Chinese copy via [FoxyExceptions.message] and
/// written into [errorMessage].
library;

import 'dart:io';

import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/platform/shared_preferences_util.dart';
import 'package:foxy/shared/platform/update_service.dart';
import 'package:foxy/shared/platform/update_swapper.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:signals/signals.dart';

class UpdateViewModel {
  /// Silent-check throttle: at most one check per 24h at startup.
  static const silentCheckInterval = Duration(hours: 24);

  final UpdateService _service;

  final SharedPreferencesUtil _preferences;

  final Directory Function() _resolveAppDir;

  final Future<void> Function(
    String executable,
    List<String> arguments, {
    ProcessStartMode mode,
  })
  _startProcess;

  final void Function(int code) _exitProcess;

  /// Whether the silent startup check is enabled (settings preference).
  final bool Function() _autoCheckEnabled;
  final ReleaseChannel Function() _updateChannel;

  UpdateCancelToken _cancelToken = UpdateCancelToken();

  /// Currently installed version (format `1.0.0+628`, loaded from
  /// package_info_plus).
  final currentVersion = signal<String?>(null);

  /// Whether an update check is in progress.
  final checking = signal<bool>(false);

  /// New version found by the check; null = none found.
  final availableUpdate = signal<UpdateManifestInfo?>(null);

  /// The last check confirmed "up to date".
  final upToDate = signal<bool>(false);

  /// Download progress 0..1; null = not downloading.
  final downloadProgress = signal<double?>(null);

  /// Whether download cancellation has been requested and is winding down.
  final cancelling = signal<bool>(false);

  /// Whether launching the update helper to restart is in progress.
  final restarting = signal<bool>(false);

  /// New version downloaded and extracted; a restart completes the update.
  final readyToRestart = signal<bool>(false);

  /// Failure message (Chinese copy already mapped via
  /// [FoxyExceptions.message]).
  final errorMessage = signal<String?>(null);

  /// Extracted new-version payload root (passed to the helper program on
  /// restart).
  Directory? _payloadRoot;

  UpdateViewModel({
    UpdateService? service,
    SharedPreferencesUtil? preferences,
    Directory Function()? resolveAppDir,
    Future<void> Function(
      String executable,
      List<String> arguments, {
      ProcessStartMode mode,
    })?
    startProcess,
    void Function(int code)? exitProcess,
    bool Function()? autoCheckEnabled,
    ReleaseChannel Function()? updateChannel,
  }) : _service = service ?? UpdateService(),
       _preferences = preferences ?? SharedPreferencesUtil.instance,
       _resolveAppDir = resolveAppDir ?? _defaultResolveAppDir,
       _startProcess = startProcess ?? _defaultStartProcess,
       _exitProcess = exitProcess ?? exit,
       _autoCheckEnabled = autoCheckEnabled ?? _defaultAutoCheckEnabled,
       _updateChannel = updateChannel ?? (() => ReleaseChannel.installed);

  /// Cancels an in-progress download.
  void cancelDownload() {
    if (downloadProgress.value == null || cancelling.value) return;
    cancelling.value = true;
    _cancelToken.cancel();
  }

  /// Manual check from the settings page: every outcome feeds back into
  /// the signals.
  Future<bool> checkManually() => _check(manual: true);

  /// Runs the silent startup check: disabled by preference, 24h throttle,
  /// failures only logged. Returns whether a new version was found.
  Future<bool> checkSilently() async {
    if (!_autoCheckEnabled()) return false;
    final last = await _preferences.getLastUpdateCheckAt(_updateChannel());
    if (last != null && DateTime.now().difference(last) < silentCheckInterval) {
      return false;
    }
    return _check(manual: false);
  }

  /// Downloads and extracts the new version, writing progress to
  /// [downloadProgress]. Returns whether it succeeded.
  Future<bool> downloadAndPrepare() async {
    final update = availableUpdate.value;
    if (update == null || downloadProgress.value != null) return false;
    _cancelToken = UpdateCancelToken();
    cancelling.value = false;
    readyToRestart.value = false;
    errorMessage.value = null;
    try {
      downloadProgress.value = 0;
      _payloadRoot = await _service.prepareUpdate(
        update,
        appDir: _resolveAppDir(),
        onProgress: (fraction) => downloadProgress.value = fraction,
        cancelToken: _cancelToken,
      );
      downloadProgress.value = null;
      cancelling.value = false;
      readyToRestart.value = true;
      return true;
    } catch (error) {
      downloadProgress.value = null;
      cancelling.value = false;
      if (error is UpdateException && error.code == UpdateErrorKind.canceled) {
        return false;
      }
      errorMessage.value = FoxyExceptions.message(error);
      return false;
    }
  }

  /// Loads the current version info (for the settings page and update
  /// dialog; loaded once).
  Future<void> prepare() async {
    if (currentVersion.value != null) return;
    try {
      final info = await PackageInfo.fromPlatform();
      currentVersion.value = FoxyBuild.versionLabel(info);
    } catch (error) {
      LoggerUtil.instance.w('Failed to read version information: $error');
    }
  }

  /// Launches the update helper detached and exits the app; the helper
  /// completes the file swap and restarts.
  ///
  /// Prefers the newly extracted helper inside the staged payload so newly
  /// added preserve rules and updater fixes take effect on the current update,
  /// falling back to the installed helper in the app directory. When neither
  /// exists or launching fails, writes [errorMessage] and keeps the app open.
  Future<void> restartToApply() async {
    if (restarting.value) return;
    restarting.value = true;
    try {
      final appDir = _resolveAppDir();
      final updateDir =
          _payloadRoot?.path ?? p.join(appDir.path, UpdateSwapper.tempDirName);
      final stagedUpdater = File(
        p.join(updateDir, UpdateSwapper.updaterExeName),
      );
      final installedUpdater = File(
        p.join(appDir.path, UpdateSwapper.updaterExeName),
      );
      final updaterExe = await stagedUpdater.exists()
          ? stagedUpdater
          : installedUpdater;
      if (!await updaterExe.exists()) {
        errorMessage.value = '更新程序文件缺失，请重新下载完整版本';
        LoggerUtil.instance.e(
          'Update helper is missing: ${stagedUpdater.path} and '
          '${installedUpdater.path}',
        );
        return;
      }
      try {
        await _startProcess(updaterExe.path, [
          '--app-dir',
          appDir.path,
          '--update-dir',
          updateDir,
          '--wait-pid',
          '$pid',
          '--app-exe',
          UpdateSwapper.appExeName,
        ], mode: ProcessStartMode.detached);
        _exitProcess(0);
      } catch (error) {
        errorMessage.value = '启动更新程序失败，请重试';
        LoggerUtil.instance.e('Failed to launch update helper: $error');
      }
    } finally {
      restarting.value = false;
    }
  }

  /// Check the target before saving it, keeping the dialog in its checking
  /// state until the preference has been written.
  Future<bool> switchChannel(
    ReleaseChannel channel,
    Future<void> Function() saveChannel,
  ) => _check(manual: true, targetChannel: channel, saveChannel: saveChannel);

  Future<bool> _check({
    required bool manual,
    ReleaseChannel? targetChannel,
    Future<void> Function()? saveChannel,
  }) async {
    if (checking.value || downloadProgress.value != null || restarting.value) {
      return false;
    }
    final channel = targetChannel ?? _updateChannel();
    checking.value = true;
    availableUpdate.value = null;
    _payloadRoot = null;
    upToDate.value = false;
    readyToRestart.value = false;
    errorMessage.value = null;
    try {
      final result = await _service.checkForUpdates(targetChannel: channel);
      await _preferences.setLastUpdateCheckAt(channel, DateTime.now());
      if (saveChannel != null) {
        try {
          await saveChannel();
        } catch (error) {
          errorMessage.value = '保存更新渠道失败：${FoxyExceptions.message(error)}';
          return false;
        }
      }
      switch (result) {
        case UpdateAvailable(:final update):
          availableUpdate.value = update;
          return true;
        case UpToDate():
          availableUpdate.value = null;
          upToDate.value = true;
          return false;
      }
    } catch (error) {
      availableUpdate.value = null;
      errorMessage.value = FoxyExceptions.message(error);
      if (!manual) {
        LoggerUtil.instance.w('Automatic update check failed: $error');
      }
      return false;
    } finally {
      checking.value = false;
    }
  }

  static bool _defaultAutoCheckEnabled() => true;

  static Directory _defaultResolveAppDir() => Directory.current;

  static Future<void> _defaultStartProcess(
    String executable,
    List<String> arguments, {
    ProcessStartMode mode = ProcessStartMode.normal,
  }) async {
    await Process.start(executable, arguments, mode: mode);
  }
}
