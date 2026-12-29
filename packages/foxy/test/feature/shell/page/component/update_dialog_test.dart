/// Widget tests for the download and restart states of [UpdateDialog].
///
/// Restart failures are reported through `errorMessage` while
/// `readyToRestart` stays set; the dialog must surface the failure instead
/// of silently keeping the ready view (regression: the restart button
/// appeared to do nothing).
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/shell/page/component/update_dialog.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/update_service.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  final sameChannelUpdate = UpdateManifestInfo(
    channel: ReleaseChannel.installed.name,
    isPrerelease: ReleaseChannel.installed == ReleaseChannel.nightly,
    version: '1.1.0',
    buildNumber: '630',
    zipUrl: Uri.parse('https://example.com/foxy.zip'),
    sizeBytes: 42,
    sha256: 'a',
    notes: '更新说明',
  );

  Widget wrap(Widget child) {
    return ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(body: Center(child: child)),
    );
  }

  testWidgets('Shows the current update status and available actions', (
    tester,
  ) async {
    final vm = UpdateViewModel();
    vm.currentVersion.value = '1.0.0+628';
    vm.checking.value = true;

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    expect(find.text('正在检查更新'), findsOneWidget);

    vm.upToDate.value = true;
    vm.checking.value = false;
    await tester.pump();
    expect(find.text('已是最新版本'), findsOneWidget);
    expect(find.widgetWithText(ShadButton, '确定'), findsOneWidget);

    vm.upToDate.value = false;
    vm.availableUpdate.value = sameChannelUpdate;
    await tester.pump();
    expect(
      find.text('发现新版本 ${sameChannelUpdate.displayVersion}'),
      findsOneWidget,
    );
    expect(find.widgetWithText(ShadButton, '下载并更新'), findsOneWidget);

    vm.downloadProgress.value = 0.5;
    await tester.pump();
    expect(find.text('正在下载更新'), findsOneWidget);
    expect(find.widgetWithText(ShadButton, '取消下载'), findsOneWidget);
  });

  testWidgets('Nightly updates display the date and short SHA label', (
    tester,
  ) async {
    final vm = UpdateViewModel();
    vm.currentVersion.value = '1.0.0+628';
    vm.availableUpdate.value = UpdateManifestInfo(
      channel: ReleaseChannel.nightly.name,
      isPrerelease: true,
      version: '1.5.1',
      buildNumber: '42',
      label: '20261224 · f8ec600',
      zipUrl: Uri.parse('https://example.com/foxy.zip'),
      sizeBytes: 42,
      sha256: 'a',
      notes: '- feat: 新功能',
    );

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    await tester.pump();

    expect(find.textContaining('Nightly 20261224 · f8ec600'), findsOneWidget);
    expect(find.textContaining('1.5.1'), findsNothing);
  });

  testWidgets(
    'Release notes render Markdown and show fallback text when empty',
    (tester) async {
      final vm = UpdateViewModel();
      vm.currentVersion.value = '1.0.0+628';
      vm.availableUpdate.value = UpdateManifestInfo(
        version: '1.4.2',
        buildNumber: '1016',
        zipUrl: Uri.parse('https://example.com/foxy.zip'),
        sizeBytes: 42,
        sha256: 'a',
        notes: '### 新增\n\n- 支持 **Markdown** 与 `data/error.log`',
      );

      await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
      await tester.pump();

      expect(find.text('新增', findRichText: true), findsOneWidget);
      expect(
        find.textContaining('支持 Markdown 与', findRichText: true),
        findsOneWidget,
      );

      vm.availableUpdate.value = UpdateManifestInfo(
        version: '1.4.2',
        buildNumber: '1016',
        zipUrl: Uri.parse('https://example.com/foxy.zip'),
        sizeBytes: 42,
        sha256: 'a',
        notes: '   ',
      );
      await tester.pump();

      expect(find.text('（本次更新没有说明）'), findsOneWidget);
    },
  );

  testWidgets(
    'Long release notes expand up to dialog max height without double scrolling',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final longNotes = [
        '### 新增',
        ...List.filled(30, '- 新增一项详细的功能改进说明，用于测试长更新日志的自适应高度与滚动行为。'),
      ].join('\n');

      final vm = UpdateViewModel();
      vm.currentVersion.value = '1.4.1+1000';
      vm.availableUpdate.value = UpdateManifestInfo(
        version: '1.4.2',
        buildNumber: '1016',
        zipUrl: Uri.parse('https://example.com/foxy.zip'),
        sizeBytes: 42,
        sha256: 'a',
        notes: longNotes,
      );

      await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
      await tester.pump();

      final frame = _dialogFrame(tester);
      expect(frame.height, greaterThan(DialogContentHeight.large));
      expect(frame.height, lessThanOrEqualTo(900 * DialogUtil.maxHeightRatio));
      expect(
        find.descendant(
          of: find.byType(UpdateDialog),
          matching: find.byType(SingleChildScrollView),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Long release notes remain readable via scrolling and action buttons stay reachable on shorter windows',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final longNotes = [
        '### 更新内容',
        '- 首条更新说明：用于验证顶部内容可见。',
        for (var i = 1; i <= 50; i++) '- 第 $i 项详细更新说明，涵盖桌面端界面、交互反馈与稳定性改进。',
        '- 末条更新说明：滚动到底部后应清晰可读。',
      ].join('\n');

      final vm = UpdateViewModel();
      vm.currentVersion.value = '1.5.3+1200';
      vm.availableUpdate.value = UpdateManifestInfo(
        channel: ReleaseChannel.nightly.name,
        isPrerelease: true,
        version: '1.5.4',
        buildNumber: '1250',
        label: '20261225 · abc1234',
        zipUrl: Uri.parse('https://example.com/foxy.zip'),
        sizeBytes: 42,
        sha256: 'a',
        notes: longNotes,
      );

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ShadButton(
                  onPressed: () => DialogUtil.show<void>(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => UpdateDialog(vm: vm),
                  ),
                  child: const Text('打开更新'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('打开更新'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final frame = _dialogFrame(tester);
      expect(frame.height, lessThanOrEqualTo(600 * DialogUtil.maxHeightRatio));

      expect(find.textContaining('首条更新说明', findRichText: true), findsOneWidget);

      final notesScroll = find.descendant(
        of: find.byType(UpdateDialog),
        matching: find.byType(SingleChildScrollView),
      );
      expect(notesScroll, findsOneWidget);
      final scrollState = tester.widget<SingleChildScrollView>(notesScroll);
      expect(scrollState.child, isNotNull);

      // Scroll inside the release-notes panel to verify the final item is readable.
      await tester.drag(notesScroll, const Offset(0, -3000));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('末条更新说明', findRichText: true).hitTestable(),
        findsOneWidget,
      );

      // Both action buttons remain visible inside the dialog and reachable.
      final laterButton = find.widgetWithText(ShadButton, '稍后再说');
      final actionButton = find.widgetWithText(
        ShadButton,
        ReleaseChannel.installed == ReleaseChannel.nightly ? '下载并更新' : '下载并切换',
      );
      expect(laterButton.hitTestable(), findsOneWidget);
      expect(actionButton.hitTestable(), findsOneWidget);
      expect(
        tester.getRect(laterButton).bottom,
        lessThanOrEqualTo(frame.bottom),
      );
      expect(
        tester.getRect(actionButton).bottom,
        lessThanOrEqualTo(frame.bottom),
      );

      // Dismissing via the defer button closes the dialog without starting a download.
      await tester.tap(laterButton);
      await tester.pumpAndSettle();
      expect(find.byType(UpdateDialog), findsNothing);
      expect(vm.downloadProgress.value, isNull);
    },
  );

  testWidgets('A failed check needs only one confirmation', (tester) async {
    final vm = UpdateViewModel();
    const error = '无法连接更新服务器，请检查网络后重试';
    vm.checking.value = true;
    await tester.pumpWidget(wrap(const SizedBox.shrink()));
    DialogUtil.show<void>(
      context: tester.element(find.byType(Scaffold)),
      barrierDismissible: false,
      builder: (_) => UpdateDialog(vm: vm),
    );
    await tester.pump();
    expect(find.text('正在检查更新'), findsOneWidget);

    vm.errorMessage.value = FoxyTexts.msg.errors.detail(error);
    vm.checking.value = false;
    await tester.pumpAndSettle();
    expect(find.text(error), findsOneWidget);
    expect(find.byType(ShadDialog), findsOneWidget);

    await tester.tap(find.widgetWithText(ShadButton, '确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
  });

  testWidgets(
    'An update ready to install restarts directly without a second confirmation dialog',
    (tester) async {
      final vm = _SpyRestartUpdateViewModel();
      vm.readyToRestart.value = true;

      await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
      await tester.pump();

      expect(find.text('更新已就绪'), findsOneWidget);
      expect(find.textContaining('请先保存正在编辑的内容'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '立即重启'));
      await tester.pumpAndSettle();

      expect(vm.restartCalls, 1);
    },
  );

  testWidgets('A failed restart displays the reason and hides Restart Now', (
    tester,
  ) async {
    const error = '更新程序文件缺失，请重新下载完整版本';
    final vm = UpdateViewModel();
    vm.readyToRestart.value = true;
    vm.errorMessage.value = FoxyTexts.msg.errors.detail(error);

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    await tester.pumpAndSettle();
    expect(find.text(error), findsOneWidget);
    expect(find.byType(ShadDialog), findsOneWidget);
    expect(find.text('立即重启'), findsNothing);

    await tester.tapAt(const Offset(5, 5));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsOneWidget);
  });

  testWidgets('Download errors are queued and leave the update retryable', (
    tester,
  ) async {
    const error = '下载失败，请重试';
    final vm = UpdateViewModel();
    vm.availableUpdate.value = sameChannelUpdate;
    vm.errorMessage.value = FoxyTexts.msg.errors.detail(error);
    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    await tester.pumpAndSettle();
    expect(find.text(error), findsOneWidget);

    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('下载并更新').hitTestable(), findsOneWidget);

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsNothing);

    vm.errorMessage.value = null;
    vm.errorMessage.value = FoxyTexts.msg.errors.detail(error);
    vm.errorMessage.value = FoxyTexts.msg.errors.detail('更新文件校验失败');
    await tester.pumpAndSettle();
    expect(find.text(error), findsOneWidget);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('更新文件校验失败'), findsOneWidget);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsNothing);
  });

  testWidgets('Canceling the download restores the downloadable state', (
    tester,
  ) async {
    final service = _PendingDownloadService();
    final vm = UpdateViewModel(service: service);
    vm.currentVersion.value = '1.0.0+628';
    vm.availableUpdate.value = sameChannelUpdate;

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    final download = find.widgetWithText(ShadButton, '下载并更新');
    await tester.tap(download);
    await tester.pump();
    expect(find.text('正在下载更新'), findsOneWidget);

    await tester.tap(find.widgetWithText(ShadButton, '取消下载'));
    service.finish.complete();
    await tester.pumpAndSettle();

    expect(
      find.text('发现新版本 ${sameChannelUpdate.displayVersion}'),
      findsOneWidget,
    );
    expect(download.hitTestable(), findsOneWidget);
  });
}

Rect _dialogFrame(WidgetTester tester) {
  return tester.getRect(
    find
        .descendant(
          of: find.byType(ShadDialog),
          matching: find.byType(ConstrainedBox),
        )
        .first,
  );
}

final class _PendingDownloadService extends UpdateService {
  final finish = Completer<void>();

  @override
  Future<Directory> prepareUpdate(
    UpdateManifestInfo update, {
    required Directory appDir,
    void Function(double fraction)? onProgress,
    UpdateCancelToken? cancelToken,
  }) async {
    await finish.future;
    if (cancelToken?.isCanceled ?? false) {
      throw const UpdateException(UpdateErrorKind.canceled, 'canceled by user');
    }
    return appDir;
  }
}

final class _SpyRestartUpdateViewModel extends UpdateViewModel {
  var restartCalls = 0;

  @override
  Future<void> restartToApply() async {
    restartCalls++;
  }
}
