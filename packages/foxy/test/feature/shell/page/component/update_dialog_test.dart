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
import 'package:foxy/shared/ui/common/foxy_markdown.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(body: Center(child: child)),
    );
  }

  testWidgets(
    'Status dialogs use medium width while release notes use large width with right-aligned actions',
    (tester) async {
      final vm = UpdateViewModel();
      vm.currentVersion.value = '1.0.0+628';
      vm.checking.value = true;

      await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
      expect(find.text('正在检查更新'), findsOneWidget);
      final checkingFrame = _dialogFrame(tester);
      expect(checkingFrame.width, DialogSize.medium.width);

      vm.upToDate.value = true;
      vm.checking.value = false;
      await tester.pump();
      expect(find.text('已是最新版本'), findsOneWidget);
      _expectRightAligned(tester, '确定');

      vm.upToDate.value = false;
      vm.availableUpdate.value = UpdateManifestInfo(
        version: '1.1.0',
        buildNumber: '630',
        zipUrl: Uri.parse('https://example.com/foxy.zip'),
        sizeBytes: 42,
        sha256: 'a',
        notes: '更新说明',
      );
      await tester.pump();
      expect(find.text('发现新版本 1.1.0'), findsOneWidget);
      _expectRightAligned(
        tester,
        '下载并更新',
        expectedWidth: DialogSize.large.width,
      );

      vm.downloadProgress.value = 0.5;
      await tester.pump();
      expect(find.text('正在下载更新'), findsOneWidget);
      _expectRightAligned(tester, '取消下载');
    },
  );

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

      expect(find.byType(FoxyMarkdown), findsOneWidget);
      expect(find.text('### 新增', findRichText: true), findsNothing);
      expect(find.textContaining('新增', findRichText: true), findsOneWidget);
      expect(
        find.textContaining('Markdown', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('**Markdown**', findRichText: true),
        findsNothing,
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

      expect(find.byType(FoxyMarkdown), findsNothing);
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
      expect(frame.width, DialogSize.large.width);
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
    'After dismissing a check error, Confirm is right-aligned with no Retry',
    (tester) async {
      final vm = UpdateViewModel();
      vm.errorMessage.value = '无法连接更新服务器，请检查网络后重试';

      await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定').last);
      await tester.pumpAndSettle();

      expect(find.text('检查更新'), findsOneWidget);
      expect(find.text('重试'), findsNothing);
      _expectRightAligned(tester, '确定');
    },
  );

  testWidgets(
    'An update ready to install restarts directly without a second confirmation dialog',
    (tester) async {
      final vm = _SpyRestartUpdateViewModel();
      vm.readyToRestart.value = true;

      await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
      await tester.pump();

      expect(find.text('更新已就绪'), findsOneWidget);
      expect(find.textContaining('请先保存正在编辑的内容'), findsOneWidget);
      _expectRightAligned(tester, '立即重启');

      await tester.tap(find.widgetWithText(ShadButton, '立即重启'));
      await tester.pumpAndSettle();

      expect(find.text('重启完成更新'), findsNothing);
      expect(vm.restartCalls, 1);
    },
  );

  testWidgets('A failed restart displays the reason and hides Restart Now', (
    tester,
  ) async {
    const error = '更新程序文件缺失，请重新下载完整版本';
    final vm = UpdateViewModel();
    vm.readyToRestart.value = true;
    vm.errorMessage.value = error;

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsOneWidget);
    expect(find.text(error), findsOneWidget);

    await tester.tapAt(const Offset(5, 5));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsOneWidget);

    await tester.tap(find.text('确定').last);
    await tester.pumpAndSettle();
    expect(find.text('软件更新'), findsOneWidget);
    expect(find.text(error), findsNothing);
    expect(find.text('立即重启'), findsNothing);
    _expectRightAligned(tester, '确定');

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsNothing);

    vm.errorMessage.value = null;
    vm.errorMessage.value = error;
    vm.errorMessage.value = '启动更新程序失败，请重试';
    await tester.pumpAndSettle();
    expect(find.text(error), findsOneWidget);
    await tester.tap(find.text('确定').last);
    await tester.pumpAndSettle();
    expect(find.text(error), findsNothing);
    expect(find.text('启动更新程序失败，请重试'), findsOneWidget);
    await tester.tap(find.text('确定').last);
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsNothing);
  });

  testWidgets('Canceling the download restores the downloadable state', (
    tester,
  ) async {
    final service = _PendingDownloadService();
    final vm = UpdateViewModel(service: service);
    vm.currentVersion.value = '1.0.0+628';
    vm.availableUpdate.value = UpdateManifestInfo(
      version: '1.1.0',
      buildNumber: '630',
      zipUrl: Uri.parse('https://example.com/foxy.zip'),
      sizeBytes: 42,
      sha256: 'a',
      notes: '更新说明',
    );

    await tester.pumpWidget(wrap(UpdateDialog(vm: vm)));
    final download = find.widgetWithText(ShadButton, '下载并更新');
    await tester.tap(download);
    await tester.pump();
    expect(find.text('正在下载更新'), findsOneWidget);

    await tester.tap(find.widgetWithText(ShadButton, '取消下载'));
    service.finish.complete();
    await tester.pumpAndSettle();

    expect(find.text('错误'), findsNothing);
    expect(find.text('发现新版本 1.1.0'), findsOneWidget);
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

void _expectRightAligned(
  WidgetTester tester,
  String buttonText, {
  double expectedWidth = 480,
}) {
  final frame = _dialogFrame(tester);
  final button = tester.getRect(find.widgetWithText(ShadButton, buttonText));
  expect(frame.width, expectedWidth);
  expect(button.right, frame.right - 24);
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
