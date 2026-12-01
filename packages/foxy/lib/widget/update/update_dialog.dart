/// Update dialog: live-renders the [UpdateViewModel] state.
///
/// State flow: checking → new version found (downloadable) → downloading
/// (cancellable) → ready (restart to finish); check-failed / up-to-date
/// are standalone states. The dialog never initiates a check itself —
/// callers trigger `checkManually` / `checkSilently` first, then open it.
library;

import 'package:flutter/material.dart';
import 'package:foxy/view_model/update_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/setting_dialog_shell.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class UpdateDialog extends StatefulWidget {
  final UpdateViewModel vm;
  const UpdateDialog({super.key, required this.vm});

  @override
  State<UpdateDialog> createState() => _UpdateDialogState();
}

/// Update-notes display block: scrollable within a fixed-height area.
class _ReleaseNotes extends StatelessWidget {
  final String notes;

  const _ReleaseNotes({required this.notes});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Container(
      height: DialogContentHeight.medium.height,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.border),
      ),
      child: SingleChildScrollView(
        child: SelectableText(
          notes.isEmpty ? '（本次更新没有说明）' : notes,
          style: const TextStyle(fontSize: 13, height: 1.5),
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
        final readyToRestart = vm.readyToRestart.value;
        final error = vm.errorMessage.value;
        final upToDate = vm.upToDate.value;
        final theme = ShadTheme.of(context);

        if (checking) {
          return SettingDialogShell(
            size: DialogSize.medium,
            title: '检查更新',
            child: SizedBox(
              height: DialogContentHeight.small.height,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 12,
                  children: [
                    const FoxyLoadingIndicator(),
                    const Text('正在检查更新…', style: TextStyle(fontSize: 13)),
                    if (_currentVersion.value != null)
                      Text(
                        '当前版本 ${_currentVersion.value}',
                        style: theme.textTheme.muted.copyWith(fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
          );
        }

        if (downloading) {
          final progress = vm.downloadProgress.value ?? 0;
          return SettingDialogShell(
            size: DialogSize.medium,
            title: '正在下载更新',
            actions: [
              ShadButton.outline(
                onPressed: vm.cancelDownload,
                child: const Text('取消下载'),
              ),
            ],
            child: SettingDialogShell.progressPanel(
              context,
              ratio: progress,
              label: '正在下载 Foxy ${update?.version ?? ''}',
              detail: '下载完成后需要重启应用以完成更新',
            ),
          );
        }

        if (readyToRestart) {
          final restartFailed = error != null;
          return SettingDialogShell(
            size: DialogSize.medium,
            title: restartFailed ? '软件更新' : '更新已就绪',
            actions: restartFailed
                ? [
                    ShadButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('确定'),
                    ),
                  ]
                : [
                    ShadButton.outline(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('稍后再说'),
                    ),
                    ShadButton(
                      onPressed: _confirmRestart,
                      child: const Text('立即重启'),
                    ),
                  ],
            child: restartFailed
                ? const SizedBox.shrink()
                : SelectableText(
                    '新版本 ${update?.version ?? ''} 已下载并校验完毕。'
                    '点击「立即重启」将关闭 Foxy 并自动完成更新，重启后即为新版本。',
                  ),
          );
        }

        if (update != null) {
          return SettingDialogShell(
            size: DialogSize.medium,
            title: '发现新版本 ${update.version}',
            actions: [
              ShadButton.outline(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('稍后再说'),
              ),
              ShadButton(onPressed: _download, child: const Text('下载并更新')),
            ],
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                SettingDialogShell.mutedHint(
                  context,
                  '当前版本 ${_currentVersion.value ?? '未知'} → '
                  '新版本 ${update.version}（${update.buildNumber}）',
                ),
                _ReleaseNotes(notes: update.notes),
              ],
            ),
          );
        }

        if (error != null) {
          return SettingDialogShell(
            size: DialogSize.medium,
            title: '检查更新',
            actions: [
              ShadButton.outline(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('取消'),
              ),
              ShadButton(onPressed: _retry, child: const Text('重试')),
            ],
            child: const SizedBox.shrink(),
          );
        }

        if (upToDate) {
          return SettingDialogShell(
            size: DialogSize.medium,
            title: '已是最新版本',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: const SelectableText('当前已是最新版本，无需更新。'),
          );
        }

        // Fallback: theoretically unreachable (check not triggered yet or
        // state was reset).
        return SettingDialogShell(
          size: DialogSize.medium,
          title: '检查更新',
          child: SizedBox(height: DialogContentHeight.small.height),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadCurrentVersion();
  }

  Future<void> _confirmRestart() async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '重启完成更新',
      description: '更新会关闭并重启 Foxy，请先保存正在编辑的内容。',
      confirmText: '立即重启',
    );
    if (!confirmed || !mounted) return;
    await _vm.restartToApply();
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
      _currentVersion.value = '${info.version}+${info.buildNumber}';
    } catch (_) {
      // When the view layer has no version number, only the "current
      // version" row is omitted.
    }
  }

  Future<void> _retry() async {
    try {
      await _vm.checkManually();
    } catch (_) {
      // Failures are reported through the errorMessage signal.
    }
  }
}
