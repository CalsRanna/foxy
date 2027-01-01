import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_statistics.dart';
import 'package:foxy/feature/shell/page/dashboard/component/frequent_module.dart';
import 'package:foxy/feature/shell/page/dashboard/dashboard_page.dart';
import 'package:foxy/feature/shell/repository/version_repository.dart';
import 'package:foxy/feature/shell/view_model/dashboard_read_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('Dashboard pins the title and statistics above the workspace', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1200, 480);
    addTearDown(tester.view.reset);

    final getIt = GetIt.instance;
    addTearDown(() => getIt.reset());
    getIt.registerSingleton(VersionRepository());
    getIt.registerSingleton(ActivityLogRepository());
    getIt.registerSingleton(EventBus(), dispose: (bus) => bus.destroy());
    final viewModel = _DashboardViewModel();
    getIt.registerSingleton<DashboardReadViewModel>(viewModel);
    getIt.registerSingleton(
      FeatureStateViewModel(repository: FeatureRepository()),
    );
    getIt.registerSingleton(RouterFacade());
    getIt.registerSingleton(UpdateViewModel(autoCheckEnabled: () => false));

    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: const Scaffold(body: DashboardPage()),
      ),
    );
    await tester.pumpAndSettle();

    final header = find.byType(FoxyPageHeader);
    final title = find.byType(FoxyHeader);
    final statistics = find.byType(DashboardStatistics);
    final version = find.text(FoxyTexts.chinese.shell.dashboard.versionSummary);
    final workspace = find.byType(FrequentModuleComponent);
    final headerRect = tester.getRect(header);
    final titleRect = tester.getRect(title);
    final versionRect = tester.getRect(version);
    final statsRect = tester.getRect(statistics);
    final workspaceTop = tester.getTopLeft(workspace).dy;
    expect(
      titleRect.center.dy,
      FoxyTheme.spacingLg + FoxyTheme.buttonSizeMd / 2,
    );
    expect(versionRect.left, titleRect.left);
    expect(
      versionRect.top,
      FoxyTheme.spacingLg + FoxyTheme.buttonSizeMd + FoxyTheme.spacingSm,
    );
    expect(headerRect.bottom, versionRect.bottom + FoxyTheme.spacingLg);
    expect(statsRect.center.dy, headerRect.center.dy);
    expect(statsRect.right, headerRect.right - FoxyTheme.spacingLg);
    expect(workspaceTop, headerRect.bottom + FoxyTheme.spacingLg);

    await tester.drag(workspace, const Offset(0, -120));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(workspace).dy, lessThan(workspaceTop));
    expect(tester.getRect(title), titleRect);
    expect(tester.getRect(version), versionRect);
    expect(tester.getRect(statistics), statsRect);

    viewModel.activityCount.value = 12345;
    await tester.pump();
    expect(find.text('12345'), findsOneWidget);
    expect(tester.getRect(header), headerRect);
    expect(tester.getTopRight(statistics), statsRect.topRight);
  });
}

class _DashboardViewModel extends DashboardReadViewModel {
  @override
  Future<void> initSignals() async {}
}
