import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/feature/shell/page/bootstrap/bootstrap_simulator_form.dart';
import 'package:foxy/feature/shell/page/bootstrap/bootstrap_window_header.dart';
import 'package:foxy/feature/shell/view_model/bootstrap_workflow_view_model.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/platform/shared_preferences_util.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class BootstrapPage extends StatefulWidget {
  const BootstrapPage({super.key});

  @override
  State<BootstrapPage> createState() => _BootstrapPageState();
}

class _BootstrapPageState extends State<BootstrapPage> {
  final viewModel = GetIt.instance.get<BootstrapWorkflowViewModel>();

  /// User-chosen cover image, picked once when the page opens; null falls
  /// back to the built-in asset.
  File? _coverFile;
  var _connecting = false;
  var _noticePending = FoxyBuild.isNightly;

  @override
  Widget build(BuildContext context) {
    var stack = Stack(
      children: [_buildInformationPanel(), _buildWorkspacePanel()],
    );
    var children = [
      Expanded(child: _buildCoverPanel()),
      Expanded(child: stack),
    ];
    final colors = FoxyTheme.colorsOf(context);
    return Material(
      animationDuration: Duration.zero,
      color: colors.background,
      child: Stack(
        children: [
          Row(children: children),
          BootstrapWindowHeader(),
        ],
      ),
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
    try {
      final coverDir = Directory(CoverSelector.defaultDirPath);
      if (!coverDir.existsSync()) coverDir.createSync(recursive: true);
    } on FileSystemException {
      // Best effort: pick() treats a missing directory as "no candidate".
    }
    _coverFile = CoverSelector.pick(CoverSelector.defaultDirPath);
    LoggerUtil.instance.d(
      _coverFile == null ? CoverSelector.defaultDirPath : _coverFile!.path,
    );
    _prepare();
    if (_noticePending) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showNightlyNotice());
    }
  }

  /// Built-in fallback when no user cover is available or decoding fails.
  Widget _buildAssetCover() {
    return Image.asset(
      'asset/image/cover.webp',
      fit: BoxFit.cover,
      height: double.infinity,
      width: double.infinity,
    );
  }

  Widget _buildCoverPanel() {
    final surfaceColor = FoxyTheme.colorsOf(context).card;
    var image = _coverFile == null
        ? _buildAssetCover()
        : Image.file(
            _coverFile!,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
            // Decode at screen width so arbitrary user images (possibly 4K)
            // do not consume full-resolution memory.
            cacheWidth: MediaQuery.sizeOf(context).width.round(),
            errorBuilder: (context, error, stackTrace) => _buildAssetCover(),
          );
    var linearGradient = LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const [0.45, 0.78, 1.0],
      colors: [
        surfaceColor.withValues(alpha: 0),
        surfaceColor.withValues(alpha: FoxyTheme.alphaMuted),
        surfaceColor,
      ],
    );
    var boxDecoration = BoxDecoration(gradient: linearGradient);
    return Stack(
      children: [
        image,
        Container(decoration: boxDecoration),
      ],
    );
  }

  Widget _buildInformationPanel() {
    final colors = FoxyTheme.colorsOf(context);
    var column = Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SignalBuilder(
          builder: (_) => Text(
            viewModel.version.value,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              color: colors.mutedForeground,
            ),
          ),
        ),
      ],
    );
    return Container(
      color: colors.card,
      height: double.infinity,
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      width: double.infinity,
      child: column,
    );
  }

  Widget _buildWorkspacePanel() {
    return SignalBuilder(
      builder: (_) {
        final status = viewModel.status.value;
        final busy =
            _noticePending ||
            _connecting ||
            status == WorkflowStatus.preparing ||
            status == WorkflowStatus.running ||
            status == WorkflowStatus.cancelling;
        return BootstrapSimulatorForm(
          key: const ValueKey('form'),
          hostController: viewModel.hostController,
          portController: viewModel.portController,
          databaseController: viewModel.databaseController,
          usernameController: viewModel.usernameController,
          passwordController: viewModel.passwordController,
          onConnect: busy ? null : _connect,
        );
      },
    );
  }

  Future<void> _connect() async {
    if (_connecting) return;
    setState(() => _connecting = true);
    var loadingShown = false;
    try {
      DialogUtil.instance.loading(message: '正在连接数据库');
      loadingShown = true;
      await viewModel.start();
      final result = viewModel.result.value;
      if (result == null) {
        throw StateError('database bootstrap flow ended without a result');
      }

      GetIt.instance.get<FoxyStateViewModel>().setLocaleSettings(
        hasLocaleTables: result.hasLocaleTables,
        localeEnabled: result.localeEnabled,
      );
      GetIt.instance.get<FeatureStateViewModel>().replaceFeatures(
        result.features,
      );

      await DialogUtil.instance.dismiss();
      loadingShown = false;
      if (!mounted) return;
      if (!result.configSaved) {
        await DialogUtil.instance.alert(
          title: '警告',
          message: '数据库连接成功，但配置文件保存失败。本次可继续使用；下次启动可能需要重新填写连接信息。',
        );
      }
      if (!mounted) return;
      AutoRouter.of(context).replaceAll([const DashboardRoute()]);
    } catch (error) {
      if (loadingShown) {
        await DialogUtil.instance.dismiss();
      }
      if (!mounted) return;
      DialogUtil.instance.error(
        viewModel.errorMessage.value ?? FoxyExceptions.message(error),
      );
    } finally {
      if (mounted) {
        setState(() => _connecting = false);
      }
    }
  }

  Future<void> _prepare() async {
    try {
      await viewModel.prepare();
    } catch (_) {
      if (!mounted) return;
      DialogUtil.instance.error(viewModel.errorMessage.value ?? '加载连接配置失败');
    }
  }

  Future<void> _showNightlyNotice() async {
    final preferences = SharedPreferencesUtil.instance;
    try {
      if (await preferences.getNightlyNoticeSeen() || !mounted) return;
      await DialogUtil.instance.alert(
        title: '欢迎使用 Foxy Nightly',
        message:
            'Nightly 使用独立的 foxy_nightly 数据库。首次使用需重新导入 DBC，收藏和活动日志与正式版分开保存。'
            '两个版本仍可编辑同一世界库，建议使用测试环境并提前备份。',
      );
      await preferences.setNightlyNoticeSeen();
    } finally {
      if (mounted) setState(() => _noticePending = false);
    }
  }
}
