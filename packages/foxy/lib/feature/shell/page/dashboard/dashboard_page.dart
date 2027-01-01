import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/component/update_dialog.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_statistics.dart';
import 'package:foxy/feature/shell/page/dashboard/component/frequent_module.dart';
import 'package:foxy/feature/shell/page/dashboard/component/introduction.dart';
import 'package:foxy/feature/shell/page/dashboard/component/shortcut_guide.dart';
import 'package:foxy/feature/shell/page/dashboard/component/trend.dart';
import 'package:foxy/feature/shell/page/dashboard/component/version.dart';
import 'package:foxy/feature/shell/view_model/dashboard_read_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageRoute();
}

class _DashboardPageRoute extends State<DashboardPage> {
  final viewModel = GetIt.instance.get<DashboardReadViewModel>();
  final featureState = GetIt.instance.get<FeatureStateViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FoxyPageHeader(
          title: context.t.shell.dashboard.dashboard,
          showBottomBorder: true,
          bottom: Text(
            context.t.shell.dashboard.versionSummary,
            style: TextStyle(
              color: FoxyTheme.colorsOf(context).mutedForeground,
              fontSize: FoxyTheme.fontSizeSmall,
            ),
          ),
          trailing: SignalBuilder(
            builder: (_) => DashboardStatistics(
              activityLogCount: viewModel.activityCount.value,
              featureCount: featureState.allFeatures.value.length,
              loading: viewModel.loading.value,
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(FoxyTheme.spacingLg),
            child: _buildWorkspace(),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Widget _buildWorkspace() {
    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingLg,
      children: [
        SignalBuilder(
          builder: (_) => FrequentModuleComponent(
            features: featureState.favoriteFeatures.value,
            onMenuTap: _navigateToMenu,
          ),
        ),
        SignalBuilder(
          builder: (_) => Trend(
            activities: viewModel.recentActivities.value,
            loading: viewModel.loading.value,
          ),
        ),
      ],
    );
    final rightColumn = SizedBox(
      width: 340,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          const Introduction(),
          SignalBuilder(
            builder: (_) => Version(
              coreVersion: viewModel.coreVersion.value,
              revision: viewModel.coreRevision.value,
              databaseVersion: viewModel.databaseVersion.value,
              softwareVersion: viewModel.softwareVersion.value,
            ),
          ),
          const ShortcutGuide(),
        ],
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        Expanded(child: leftColumn),
        rightColumn,
      ],
    );
  }

  /// Kicks off the silent update check (24h throttle); opens the update
  /// dialog when a new version is found.
  Future<void> _checkForUpdate() async {
    final updateViewModel = GetIt.instance.get<UpdateViewModel>();
    final found = await updateViewModel.checkSilently();
    if (!mounted || !found) return;
    if (ModalRoute.of(context)?.isCurrent != true) return;
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => UpdateDialog(vm: updateViewModel),
    );
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.dashboard.dashboardDataLoadFailed(
          FoxyExceptions.describe(error),
        ),
      );
    }
    _checkForUpdate();
  }

  void _navigateToMenu(RouterMenu menu) {
    final feature = featureState.allFeatures.value
        .where((feature) => feature.menu == menu)
        .firstOrNull;
    routerFacade.navigateToMenu(
      menu,
      parentMenu: feature?.isPinned ?? true ? null : RouterMenu.more,
    );
  }
}
