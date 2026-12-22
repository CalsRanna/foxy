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
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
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
              ? SelectionArea(child: FoxyDialog.body('（本次更新没有说明）'))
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

  @override
  ReadonlySignal<String?> get dialogError => _vm.errorMessage;

  @override
  bool get showInitialDialogError => true;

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
            title: '检查更新',
            child: FoxyDialog.loadingPanel(
              context,
              label: '正在检查更新',
              detail: _currentVersion.value != null
                  ? '当前版本 ${_currentVersion.value}'
                  : null,
            ),
          );
        }

        if (downloading) {
          final progress = vm.downloadProgress.value ?? 0;
          return FoxyDialog(
            size: DialogSize.medium,
            title: '正在下载更新',
            dismissible: false,
            actions: [
              ShadButton.outline(
                enabled: !cancelling,
                onPressed: vm.cancelDownload,
                child: Text(cancelling ? '正在取消' : '取消下载'),
              ),
            ],
            child: FoxyDialog.progressPanel(
              context,
              ratio: progress,
              label: '正在下载 Foxy ${update?.displayVersion ?? ''}',
              detail: '下载完成后需要重启应用以完成更新',
            ),
          );
        }

        if (readyToRestart) {
          final restartFailed = error != null;
          return FoxyDialog(
            size: DialogSize.medium,
            title: restartFailed ? '软件更新' : '更新已就绪',
            dismissible: !restarting,
            actions: restartFailed
                ? [
                    ShadButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('确定'),
                    ),
                  ]
                : [
                    ShadButton.outline(
                      enabled: !restarting,
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('稍后再说'),
                    ),
                    ShadButton(
                      enabled: !restarting,
                      onPressed: _vm.restartToApply,
                      child: Text(restarting ? '正在重启' : '立即重启'),
                    ),
                  ],
            child: SelectionArea(
              child: FoxyDialog.body(
                restartFailed
                    ? '未能启动自动更新程序，请稍后重试。'
                    : '新版本 ${update?.displayVersion ?? ''} 已下载并校验完毕。'
                          '点击「立即重启」将关闭 Foxy 并自动完成更新，请先保存正在编辑的内容。',
              ),
            ),
          );
        }

        if (update != null) {
          final switching = update.channel != ReleaseChannel.installed.name;
          final nightly = update.channel == ReleaseChannel.nightly.name;
          final target = nightly ? 'Nightly' : '正式版';
          final notice = nightly
              ? '重启后使用 foxy_nightly 库，首次使用需重新导入 DBC。'
              : '重启后使用 foxy 库，部分测试功能可能不可用。';
          return FoxyDialog(
            size: DialogSize.large,
            title: switching ? '切换至 $target' : '发现新版本 ${update.displayVersion}',
            description: switching
                ? '当前版本 ${_currentVersion.value ?? '未知'} → $target ${update.version}（${update.buildNumber}）\n'
                      '$notice'
                      '对共享世界库的改动会保留。'
                : '当前版本 ${_currentVersion.value ?? '未知'} → '
                      '新版本 ${update.version}（${update.buildNumber}）',
            scrollable: false,
            actions: [
              ShadButton.outline(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('稍后再说'),
              ),
              ShadButton(
                onPressed: _download,
                child: Text(switching ? '下载并切换' : '下载并更新'),
              ),
            ],
            child: _ReleaseNotes(notes: update.notes),
          );
        }

        if (error != null) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: '检查更新',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body('未能完成检查更新，请稍后再试。')),
          );
        }

        if (upToDate) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: '已是最新版本',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body('当前已是最新版本，无需更新。')),
          );
        }

        // Fallback: theoretically unreachable (check not triggered yet or
        // state was reset).
        return FoxyDialog(
          size: DialogSize.medium,
          title: '检查更新',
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
