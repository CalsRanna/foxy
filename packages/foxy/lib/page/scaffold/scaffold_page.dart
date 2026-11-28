import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/page/scaffold/dbc_reminder_dialog.dart';
import 'package:foxy/page/scaffold/server_dir_reminder_dialog.dart';
import 'package:foxy/page/scaffold/setup_wizard_dialog.dart';
import 'package:foxy/page/setting/combined_export_dialog.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/use_case/dbc/check_dbc_reminder_use_case.dart';
import 'package:foxy/view_model/feature_state_view_model.dart';
import 'package:foxy/view_model/setup_status_view_model.dart';
import 'package:foxy/view_model/workflow/combined_export_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/dbc_export_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/dbc_import_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/icon_extract_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/mpq_export_workflow_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/window/window_button.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';
import 'package:window_manager/window_manager.dart';

@RoutePage()
class ScaffoldPage extends StatefulWidget {
  const ScaffoldPage({super.key});

  @override
  State<ScaffoldPage> createState() => _ScaffoldPageState();
}

class _CombinedExportIntent extends Intent {}

class _ExitAppAction extends CallbackAction<_ExitAppIntent> {
  _ExitAppAction() : super(onInvoke: handleInvoke);

  static Object? handleInvoke(_ExitAppIntent intent) {
    exit(0);
  }
}

class _ExitAppIntent extends Intent {}

class _NavigateSettingAction extends CallbackAction<_NavigateSettingIntent> {
  _NavigateSettingAction() : super(onInvoke: handleInvoke);

  static Object? handleInvoke(_NavigateSettingIntent intent) {
    GetIt.instance.get<RouterFacade>().navigateToMenu(RouterMenu.setting);
    return null;
  }
}

class _NavigateSettingIntent extends Intent {}

class _SaveIntent extends Intent {}

class _ScaffoldPageState extends State<ScaffoldPage> {
  final featureState = GetIt.instance.get<FeatureStateViewModel>();
  final setupViewModel = GetIt.instance.get<SetupStatusViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();
  Future<bool> Function()? _previousConfirmLeave;

  List<RouterMenu> get _menus => RouterMenu.sidebarMenus(
    featureState.pinnedFeatures.value.map(
      (feature) => RouterMenu.values.byName(feature.routerMenu),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    var rightColumnChildren = [
      SignalBuilder(builder: (_) => _buildBreadcrumb()),
      Expanded(child: AutoRouter()),
    ];
    final children = [
      SignalBuilder(builder: (_) => _buildLeftBar()),
      VerticalDivider(color: colors.border, thickness: 1, width: 1),
      Expanded(child: Column(children: rightColumnChildren)),
    ];
    final topWorkspace = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
    var scaffold = Scaffold(body: topWorkspace);
    if (kIsWeb) return scaffold;
    if (Platform.isAndroid || Platform.isIOS) return scaffold;
    return Actions(
      actions: {
        ..._ShortcutManager.instance.actions,
        _CombinedExportIntent: CallbackAction<_CombinedExportIntent>(
          onInvoke: (_) {
            _showCombinedExportDialog();
            return null;
          },
        ),
        _SaveIntent: CallbackAction<_SaveIntent>(
          onInvoke: (_) {
            _saveActiveForm();
            return null;
          },
        ),
      },
      child: Shortcuts(
        shortcuts: _ShortcutManager.instance.shortcuts,
        child: Focus(autofocus: true, child: scaffold),
      ),
    );
  }

  @override
  void dispose() {
    routerFacade.confirmLeave = _previousConfirmLeave;
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _previousConfirmLeave = routerFacade.confirmLeave;
    routerFacade.confirmLeave = _confirmLeave;
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkSetup());
  }

  Widget _buildBreadcrumb() {
    final colors = ShadTheme.of(context).colorScheme;
    final nodes = routerFacade.path.value;
    var children = <Widget>[];
    for (var i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final isLast = i == nodes.length - 1;
      var text = Text(
        node.label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: isLast ? FontWeight.w500 : FontWeight.w400,
          color: isLast ? colors.foreground : colors.mutedForeground,
        ),
      );
      if (!isLast) {
        final index = i;
        var item = ShadBreadcrumbLink(
          onPressed: () => routerFacade.navigateToBreadcrumb(index),
          child: text,
        );
        children.add(item);
      } else {
        children.add(text);
      }
    }
    var borderSide = BorderSide(color: colors.border);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (details) {
        windowManager.startDragging();
      },
      onDoubleTap: _toggleMaximize,
      child: Container(
        decoration: BoxDecoration(
          color: colors.card,
          border: Border(bottom: borderSide),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        width: double.infinity,
        child: Row(
          children: [
            ShadBreadcrumb(children: children),
            const Spacer(),
            const WindowButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildLeftBar() {
    final colors = ShadTheme.of(context).colorScheme;
    final menus = _menus;
    final bottomSet = const {RouterMenu.agent, RouterMenu.setting};
    final topMenus = menus.where((m) => !bottomSet.contains(m)).toList();
    final bottomMenus = menus.where(bottomSet.contains).toList();

    final brandMark = Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        'F',
        style: TextStyle(
          color: colors.primaryForeground,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );

    return ColoredBox(
      color: FoxyTheme.shellBackground,
      child: SizedBox(
        width: 60,
        child: Column(
          children: [
            const SizedBox(height: 12),
            brandMark,
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: topMenus.map(_buildLeftBarTile).toList(),
                ),
              ),
            ),
            if (bottomMenus.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Divider(height: 1, thickness: 1, color: colors.border),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: bottomMenus.map(_buildLeftBarTile).toList(),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLeftBarTile(RouterMenu menu) {
    final active = routerFacade.activeMenu == menu;
    return _SidebarTile(
      menu: menu,
      active: active,
      onPressed: () => routerFacade.navigateToMenu(menu),
    );
  }

  /// Startup reminder for DBC tables that were never imported (e.g. after
  /// an upgrade adds new definitions). Best-effort: any failure is silently
  /// ignored so it never disturbs startup.
  Future<void> _checkDbcReminder() async {
    try {
      final reminder = await GetIt.instance
          .get<CheckDbcReminderUseCase>()
          .execute();
      if (!mounted || !reminder.shouldRemind) return;
      _showDbcReminderDialog(reminder);
    } catch (_) {
      // The reminder is best-effort; failures must not affect startup.
    }
  }

  /// Opens the wizard for setup steps that have not been completed or skipped.
  ///
  /// Exception: when the client directory is already configured but the
  /// server directory is missing (e.g. an existing installation upgraded
  /// before `server_dir` existed), a lighter dismissable reminder opens
  /// instead, guiding the user to the settings page.
  Future<void> _checkSetup() async {
    try {
      await setupViewModel.prepare();
    } catch (_) {
      // A config read failure counts as incomplete; the wizard will show
      // again.
    }
    if (!mounted) return;
    if (!setupViewModel.isSetupComplete) {
      if (!setupViewModel.isClientDirConfigured) {
        _showSetupWizard();
        return;
      }
      if (!setupViewModel.isServerSetupComplete) {
        _showServerDirReminderDialog();
        return;
      }
      _showSetupWizard();
      return;
    }
    if (!setupViewModel.serverSetupSkipped.value) {
      await _checkDbcReminder();
    }
  }

  Future<bool> _confirmLeave() async {
    if (!mounted) return true;
    return DialogUtil.instance.confirm(
      context: context,
      title: '未保存的更改',
      description: '当前页面有尚未保存的更改，确定离开吗？离开后未保存的内容将丢失。',
      confirmText: '放弃更改',
      cancelText: '留下',
      destructive: true,
    );
  }

  void _saveActiveForm() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    FoxyDetailFormScope.saveActive();
  }

  void _showCombinedExportDialog() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    final combinedVm = GetIt.instance.get<CombinedExportWorkflowViewModel>();
    if (combinedVm.isRunning ||
        GetIt.instance.get<DbcImportWorkflowViewModel>().isRunning ||
        GetIt.instance.get<DbcExportWorkflowViewModel>().isRunning ||
        GetIt.instance.get<MpqExportWorkflowViewModel>().isRunning) {
      return;
    }
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => CombinedExportDialog(vm: combinedVm),
    );
  }

  void _showDbcReminderDialog(DbcReminderCheckResult result) {
    DialogUtil.show(
      context: context,
      builder: (ctx) => DbcReminderDialog(result: result),
    );
  }

  void _showServerDirReminderDialog() {
    DialogUtil.show(
      context: context,
      builder: (ctx) => const ServerDirReminderDialog(),
    );
  }

  void _showSetupWizard() {
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => SetupWizardDialog(
        setupVm: setupViewModel,
        importVm: GetIt.instance.get<DbcImportWorkflowViewModel>(),
        iconVm: GetIt.instance.get<IconExtractWorkflowViewModel>(),
      ),
    );
  }

  Future<void> _toggleMaximize() async {
    if (kIsWeb || Platform.isAndroid || Platform.isIOS) return;
    if (await windowManager.isMaximized()) {
      await windowManager.unmaximize();
    } else {
      await windowManager.maximize();
    }
  }
}

class _ShortcutManager {
  static final _ShortcutManager instance = _ShortcutManager._internal();
  factory _ShortcutManager() => instance;
  _ShortcutManager._internal();

  Map<Type, Action<Intent>> get actions {
    return {
      _NavigateSettingIntent: _NavigateSettingAction(),
      _ExitAppIntent: _ExitAppAction(),
    };
  }

  Map<ShortcutActivator, Intent> get shortcuts {
    final comma = LogicalKeyboardKey.comma;
    final keyQ = LogicalKeyboardKey.keyQ;
    final control = Platform.isMacOS ? false : true;
    final meta = Platform.isMacOS ? true : false;
    final commaActivator = SingleActivator(comma, control: control, meta: meta);
    final keyQActivator = SingleActivator(keyQ, control: control, meta: meta);
    final exportActivator = SingleActivator(
      LogicalKeyboardKey.keyE,
      control: control,
      meta: meta,
      shift: true,
      includeRepeats: false,
    );
    final saveActivator = SingleActivator(
      LogicalKeyboardKey.keyS,
      control: control,
      meta: meta,
      includeRepeats: false,
    );
    return {
      commaActivator: _NavigateSettingIntent(),
      keyQActivator: _ExitAppIntent(),
      exportActivator: _CombinedExportIntent(),
      saveActivator: _SaveIntent(),
    };
  }
}

class _SidebarTile extends StatefulWidget {
  final RouterMenu menu;
  final bool active;
  final VoidCallback onPressed;

  const _SidebarTile({
    required this.menu,
    required this.active,
    required this.onPressed,
  });

  @override
  State<_SidebarTile> createState() => _SidebarTileState();
}

class _SidebarTileState extends State<_SidebarTile> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final active = widget.active;
    final hoverBackground = colors.foreground.withValues(alpha: 0.08);
    final backgroundColor = active
        ? colors.primary.withValues(alpha: 0.12)
        : _hovered
        ? hoverBackground
        : hoverBackground.withValues(alpha: 0);
    final iconColor = active
        ? colors.primary
        : _hovered
        ? colors.foreground
        : colors.mutedForeground;

    final tile = SizedBox(
      width: 60,
      height: 38,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (active)
            Positioned(
              left: 0,
              child: Container(
                width: 3,
                height: 18,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(3),
                  ),
                ),
              ),
            ),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: Semantics(
              button: true,
              selected: active,
              label: widget.menu.label,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onPressed,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    widget.menu.icon,
                    size: 17,
                    color: iconColor,
                    semanticLabel: widget.menu.label,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    return ShadTooltip(
      anchor: const ShadAnchor(
        childAlignment: Alignment.centerLeft,
        overlayAlignment: Alignment.centerRight,
        offset: Offset(6, 0),
      ),
      builder: (_) => Text(widget.menu.label),
      child: ShadGestureDetector(child: tile),
    );
  }
}
