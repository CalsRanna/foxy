import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/data_sync/page/icon_extract_dialog.dart';
import 'package:foxy/feature/data_sync/use_case/extract_game_icons_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:path/path.dart' as p;
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late ConfigUtil configUtil;
  late IconExtractWorkflowViewModel vm;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_icon_dialog_test_');
    configUtil = _SyncConfigUtil(tempDir.path);
    vm = IconExtractWorkflowViewModel(
      useCase: ExtractGameIconsUseCase(
        configUtil: configUtil,
        outputDir: p.join(tempDir.path, 'out'),
      ),
      configUtil: configUtil,
    );
  });

  tearDown(() {
    vm.dispose();
    tempDir.deleteSync(recursive: true);
  });

  Future<void> pumpDialog(WidgetTester tester) async {
    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(body: IconExtractDialog(vm: vm)),
      ),
    );
    await tester.pump(); // finish _prepare (synchronous config microtask)
    await tester.pump();
  }

  testWidgets('Extraction shows a progress bar and count', (tester) async {
    await pumpDialog(tester);

    // Drive the VM signals manually, simulating worker progress events
    vm.status.value = WorkflowStatus.running;
    vm.progress.value = 0.5;
    vm.progressLabel.value = 'inv_sword_01';
    vm.progressDetail.value = '已处理 3000 / 6000 个图标';
    await tester.pump();
    // Let the progress bar/counter tween settle at the target ratio.
    await tester.pumpAndSettle();

    expect(find.text('正在提取图标'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('已处理 3000 / 6000 个图标'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('取消提取'), findsOneWidget);
  });

  testWidgets('Scanning shows an indeterminate indicator and status text', (
    tester,
  ) async {
    await pumpDialog(tester);

    vm.status.value = WorkflowStatus.running;
    vm.progress.value = null;
    vm.progressLabel.value = '正在扫描 zhCN 客户端归档';
    vm.progressDetail.value = '';
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('正在扫描 zhCN 客户端归档'), findsOneWidget);
  });

  testWidgets('An extraction failure requires closing only one dialog', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShadApp(
        navigatorKey: FoxyRouter.router.navigatorKey,
        home: Scaffold(
          body: Builder(
            builder: (context) => ShadButton(
              onPressed: () => DialogUtil.show<void>(
                context: context,
                barrierDismissible: false,
                builder: (_) => IconExtractDialog(vm: vm),
              ),
              child: const Text('提取'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('提取'));
    await tester.pumpAndSettle();

    const message = '未在客户端目录中找到 MPQ 归档';
    vm.errorMessage.value = message;
    vm.status.value = WorkflowStatus.failed;
    await tester.pumpAndSettle();
    expect(find.text(message), findsOneWidget);
    expect(find.text('重试'), findsNothing);
    final dialogFrame = find
        .descendant(
          of: find.byType(ShadDialog),
          matching: find.byType(ConstrainedBox),
        )
        .first;
    expect(tester.getSize(dialogFrame).width, 480.0);

    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
    expect(find.text('提取').hitTestable(), findsOneWidget);
  });
}

/// Synchronous ConfigUtil: load does no real IO (no runAsync needed in
/// tests).
final class _SyncConfigUtil extends ConfigUtil {
  final String _dir;

  _SyncConfigUtil(this._dir);

  @override
  String get configPath => p.join(_dir, 'config.yaml');

  @override
  Future<Map<String, dynamic>> load() async => {};
}
