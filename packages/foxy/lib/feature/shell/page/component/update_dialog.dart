/// Update dialog: live-renders the [UpdateViewModel] state.
///
/// State flow: checking → new version found (downloadable) → downloading
/// (cancellable) → ready (restart to finish); check-failed / up-to-date
/// are standalone states. The dialog never initiates a check itself —
/// callers trigger `checkManually` / `checkSilently` first, then open it.
library;

import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/ui/common/foxy_markdown.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:signals/signals_flutter.dart';

class UpdateDialog extends StatefulWidget {
  final UpdateViewModel vm;
  const UpdateDialog({super.key, required this.vm});

  @override
  State<UpdateDialog> createState() => _UpdateDialogState();
}

/// Update-notes display block: renders Markdown inside a scrollable panel that
/// grows with its content up to the dialog's max height.
class _ReleaseNotes extends StatelessWidget {
  final String notes;

  const _ReleaseNotes({required this.notes});

  @override
  Widget build(BuildContext context) {
    final trimmed = notes.trim();
    return FoxyDialog.panel(
      context,
      readOnly: true,
      child: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(FoxyTheme.spacingLg),
          child: trimmed.isEmpty
              ? SelectionArea(
                  child: FoxyDialog.body(
                    context.t.shell.updateDialog.notSpecifiedInThisUpdate,
                  ),
                )
              : FoxyMarkdown(trimmed),
        ),
      ),
    );
  }
}

class _UpdateDialogState extends State<UpdateDialog> with DialogErrorState {
  /// The current-version display uses a signal: SignalBuilder subscribes directly,
  /// avoiding a parent setState rebuilding the SignalBuilder and triggering
  /// signals_flutter's didUpdateWidget→recompute chain that would break the
  /// subscription.
  final _currentVersion = signal<String?>(null);

  // Only a failed download needs an overlay so the user can retry underneath.
  @override
  late final dialogError = computed(() {
    final message = dialogFailure;
    return message == null ? null : FoxyTexts.chinese.resolve(message);
  });

  @override
  FoxyMessage? get dialogFailure =>
      _canRetryDownload ? _vm.errorMessage.value : null;

  @override
  bool get showInitialDialogError => true;

  bool get _canRetryDownload =>
      _vm.availableUpdate.value != null && !_vm.readyToRestart.value;

  UpdateViewModel get _vm => widget.vm;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final vm = _vm;
        final checking = vm.checking.value;
        final update = vm.availableUpdate.value;
        final downloading = vm.downloadProgress.value != null;
        final cancelling = vm.cancelling.value;
        final restarting = vm.restarting.value;
        final readyToRestart = vm.readyToRestart.value;
        final error = vm.errorMessage.value;
        final upToDate = vm.upToDate.value;

        if (checking) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.shell.updateDialog.checkForUpdates,
            child: FoxyDialog.loadingPanel(
              context,
              label: context.t.shell.updateDialog.checkingForUpdates,
              detail: _currentVersion.value != null
                  ? context.t.shell.updateDialog.currentVersion(
                      '${_currentVersion.value}',
                    )
                  : null,
            ),
          );
        }

        if (downloading) {
          final progress = vm.downloadProgress.value ?? 0;
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.shell.updateDialog.downloadingUpdate,
            dismissible: false,
            actions: [
              FoxyButton.outline(
                enabled: !cancelling,
                onPressed: vm.cancelDownload,
                child: Text(
                  cancelling
                      ? context.t.common.canceling
                      : context.t.shell.updateDialog.cancelDownload,
                ),
              ),
            ],
            child: FoxyDialog.progressPanel(
              context,
              ratio: progress,
              label: context.t.shell.updateDialog.downloadingFoxy(
                update?.displayVersion ?? '',
              ),
              detail: context
                  .t
                  .shell
                  .updateDialog
                  .rebootApplicationToCompleteUpdateAfter,
            ),
          );
        }

        if (error != null && !_canRetryDownload) {
          return DialogUtil.errorDialog(context, context.t.resolve(error));
        }

        if (readyToRestart) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.shell.updateDialog.updateReady,
            dismissible: !restarting,
            actions: [
              FoxyButton.outline(
                enabled: !restarting,
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.shell.updateDialog.later),
              ),
              FoxyButton(
                enabled: !restarting,
                onPressed: _vm.restartToApply,
                child: Text(
                  restarting
                      ? context.t.shell.updateDialog.restarting
                      : context.t.shell.updateDialog.rebootImmediately,
                ),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                context.t.shell.updateDialog.theNewVersionHasBeenDownloaded(
                  update?.displayVersion ?? '',
                ),
              ),
            ),
          );
        }

        if (update != null) {
          final switching = update.channel != ReleaseChannel.installed.name;
          final nightly = update.channel == ReleaseChannel.nightly.name;
          final target = nightly
              ? 'Nightly'
              : context.t.shell.updateDialog.stable;
          final versionText = nightly
              ? update.displayVersion
              : '${update.version}（${update.buildNumber}）';
          final notice = nightly
              ? context.t.shell.updateDialog.useTheFoxyNightlyLibraryAfter
              : context.t.shell.updateDialog.useTheFoxyLibraryAfterRestart;
          return FoxyDialog(
            size: DialogSize.large,
            title: switching
                ? context.t.shell.updateDialog.switchTo(target)
                : context.t.shell.updateDialog.newVersionFound(
                    update.displayVersion,
                  ),
            description: switching
                ? context.t.shell.updateDialog.currentVersionChangesToTheShared(
                    value: _currentVersion.value ?? context.t.common.unknown,
                    versionText: nightly ? versionText : '$target $versionText',
                    notice: notice,
                  )
                : context.t.shell.updateDialog.currentVersionValue(
                    value: _currentVersion.value ?? context.t.common.unknown,
                    versionText: versionText,
                  ),
            scrollable: false,
            actions: [
              FoxyButton.outline(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.shell.updateDialog.later),
              ),
              FoxyButton(
                onPressed: _download,
                child: Text(
                  switching
                      ? context.t.shell.updateDialog.downloadAndSwitch
                      : context.t.shell.updateDialog.downloadAndUpdate,
                ),
              ),
            ],
            child: _ReleaseNotes(notes: update.notes),
          );
        }

        if (upToDate) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.shell.updateDialog.itSTheLatestVersion,
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                context.t.shell.updateDialog.theCurrentVersionIsTheLatest,
              ),
            ),
          );
        }

        // Fallback: theoretically unreachable (check not triggered yet or
        // state was reset).
        return FoxyDialog(
          size: DialogSize.medium,
          title: context.t.shell.updateDialog.checkForUpdates,
          child: const SizedBox(height: DialogContentHeight.small),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadCurrentVersion();
  }

  Future<void> _download() async {
    try {
      await _vm.downloadAndPrepare();
    } catch (_) {
      // Failures are reported through the errorMessage signal.
    }
  }

  Future<void> _loadCurrentVersion() async {
    final version = _vm.currentVersion.value;
    if (version != null) {
      _currentVersion.value = version;
      return;
    }
    try {
      final info = await PackageInfo.fromPlatform();
      if (!mounted) return;
      _currentVersion.value = FoxyBuild.versionLabel(info);
    } catch (_) {
      // When the view layer has no version number, only the "current
      // version" row is omitted.
    }
  }
}
