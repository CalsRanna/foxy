import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/page/scaffold/dbc_reminder_dialog.dart';
import 'package:foxy/page/scaffold/quick_jump_dialog.dart';
import 'package:foxy/page/scaffold/server_dir_reminder_dialog.dart';
import 'package:foxy/page/scaffold/setup_wizard_dialog.dart';
import 'package:foxy/page/setting/combined_export_dialog.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/use_case/dbc/check_dbc_reminder_use_case.dart';
import 'package:foxy/view_model/feature_state_view_model.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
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

class _QuickJumpIntent extends Intent {}

class _QuickJumpTrigger extends StatefulWidget {
  final VoidCallback onPressed;

  const _QuickJumpTrigger({required this.onPressed});

  @override
  State<_QuickJumpTrigger> createState() => _QuickJumpTriggerState();
}

class _QuickJumpTriggerState extends State<_QuickJumpTrigger> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final shortcutLabel = !kIsWeb && Platform.isMacOS ? '⌘K' : 'Ctrl+K';

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        label: '快速跳转',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            padding: const EdgeInsets.fromLTRB(10, 4, 6, 4),
            decoration: BoxDecoration(
              color: _hovered ? colors.accent : colors.card,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: colors.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Icon(
                  LucideIcons.search,
                  size: 13,
                  color: colors.mutedForeground,
                ),
                Text(
                  '快速跳转',
                  style: TextStyle(fontSize: 12, color: colors.mutedForeground),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: colors.muted,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: colors.border),
                  ),
                  child: Text(
                    shortcutLabel,
                    style: FoxyTheme.monoStyle.copyWith(
                      fontSize: 10.5,
                      color: colors.mutedForeground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SaveIntent extends Intent {}

class _ScaffoldPageState extends State<ScaffoldPage> {
  static const _headerHeight = 48.0;
  static const _collapsedSidebarWidth = 60.0;
  static const _expandedSidebarWidth = 188.0;

  final featureState = GetIt.instance.get<FeatureStateViewModel>();
  final setupViewModel = GetIt.instance.get<SetupStatusViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();
  final FoxyStateViewModel? _stateViewModel =
      GetIt.instance.isRegistered<FoxyStateViewModel>()
      ? GetIt.instance.get<FoxyStateViewModel>()
      : null;
  var _localSidebarExpanded = false;
  Future<bool> Function()? _previousConfirmLeave;

  bool get _sidebarExpanded =>
      _stateViewModel?.sidebarExpanded.value ?? _localSidebarExpanded;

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
        _QuickJumpIntent: CallbackAction<_QuickJumpIntent>(
          onInvoke: (_) {
            _showQuickJumpDialog();
            return null;
          },
        ),
        _SaveIntent: CallbackAction<_SaveIntent>(
          onInvoke: (_) {
            _saveActiveForm();
            return null;
          },
        ),
        _ToggleSidebarIntent: CallbackAction<_ToggleSidebarIntent>(
          onInvoke: (_) {
            _toggleSidebarExpanded();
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
        height: _headerHeight,
        decoration: BoxDecoration(
          color: FoxyTheme.shellBackgroundOf(context),
          border: Border(bottom: borderSide),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        width: double.infinity,
        child: Row(
          spacing: 8,
          children: [
            ShadBreadcrumb(children: children),
            const Spacer(),
            _QuickJumpTrigger(onPressed: _showQuickJumpDialog),
            const WindowButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildLeftBar() {
    final colors = ShadTheme.of(context).colorScheme;
    final expanded = _sidebarExpanded;
    // Read here rather than inside LayoutBuilder: SignalBuilder only tracks
    // signals read during build, so a read during layout would never rebuild
    // the sidebar when the active menu changes.
    final activeMenu = routerFacade.activeMenu;
    final pinnedFeatures = featureState.pinnedFeatures.value;
    final featureLabels = {
      for (final feature in pinnedFeatures) feature.routerMenu: feature.name,
    };
    final menus = RouterMenu.sidebarMenus(
      pinnedFeatures.map(
        (feature) => RouterMenu.values.byName(feature.routerMenu),
      ),
    );
    final bottomSet = const {RouterMenu.agent, RouterMenu.setting};
    final topMenus = menus.where((m) => !bottomSet.contains(m)).toList();
    final bottomMenus = menus.where(bottomSet.contains).toList();

    final brandMark = SizedBox(
      width: 32,
      height: 32,
      child: Center(
        child: Image.asset(
          'asset/image/logo.png',
          fit: BoxFit.contain,
          width: 30,
          height: 30,
        ),
      ),
    );

    return ColoredBox(
      color: FoxyTheme.shellBackgroundOf(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        width: expanded ? _expandedSidebarWidth : _collapsedSidebarWidth,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final showLabels = expanded && constraints.maxWidth >= 110;
            final brandHeader = Container(
              height: _headerHeight,
              width: double.infinity,
              alignment: showLabels ? Alignment.centerLeft : Alignment.center,
              padding: showLabels
                  ? const EdgeInsets.symmetric(horizontal: 14)
                  : EdgeInsets.zero,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: colors.border)),
              ),
              child: showLabels
                  ? Row(
                      spacing: 10,
                      children: [
                        brandMark,
                        Expanded(
                          child: Text(
                            'FOXY',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colors.foreground,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    )
                  : brandMark,
            );

            final bottomWidgets = <Widget>[
              if (bottomMenus.contains(RouterMenu.agent))
                _buildLeftBarTile(
                  RouterMenu.agent,
                  showLabels,
                  activeMenu,
                  featureLabels,
                ),
              if (bottomMenus.contains(RouterMenu.setting))
                _buildLeftBarTile(
                  RouterMenu.setting,
                  showLabels,
                  activeMenu,
                  featureLabels,
                ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                child: Divider(height: 1, thickness: 1, color: colors.border),
              ),
              _SidebarToggleTile(
                expanded: showLabels,
                onPressed: _toggleSidebarExpanded,
              ),
            ];

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: brandHeader,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: topMenus
                            .map(
                              (menu) => _buildLeftBarTile(
                                menu,
                                showLabels,
                                activeMenu,
                                featureLabels,
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Divider(
                      height: 1,
                      thickness: 1,
                      color: colors.border,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: bottomWidgets,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLeftBarTile(
    RouterMenu menu,
    bool expanded,
    RouterMenu active,
    Map<String, String> featureLabels,
  ) {
    final featureName = featureLabels[menu.name];
    final label = (featureName != null && featureName.isNotEmpty)
        ? featureName
        : menu.title;
    return _SidebarTile(
      menu: menu,
      label: label,
      active: active == menu,
      expanded: expanded,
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

  void _showQuickJumpDialog() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    DialogUtil.show<void>(
      context: context,
      builder: (_) => QuickJumpDialog(
        features: featureState.allFeatures.value,
        activeMenu: routerFacade.activeMenu,
        onSelect: (menu, {parentMenu}) {
          routerFacade.navigateToMenu(menu, parentMenu: parentMenu);
        },
      ),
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

  void _toggleSidebarExpanded() {
    final next = !_sidebarExpanded;
    if (_stateViewModel case final vm?) {
      vm.setSidebarExpanded(next);
    } else {
      setState(() => _localSidebarExpanded = next);
    }
    if (GetIt.instance.isRegistered<ConfigUtil>()) {
      GetIt.instance
          .get<ConfigUtil>()
          .update({FoxyStateViewModel.sidebarExpandedConfigKey: next})
          .catchError((Object _) {});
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
    final quickJumpActivator = SingleActivator(
      LogicalKeyboardKey.keyK,
      control: control,
      meta: meta,
      includeRepeats: false,
    );
    final saveActivator = SingleActivator(
      LogicalKeyboardKey.keyS,
      control: control,
      meta: meta,
      includeRepeats: false,
    );
    final toggleSidebarActivator = SingleActivator(
      LogicalKeyboardKey.keyB,
      control: control,
      meta: meta,
      includeRepeats: false,
    );
    return {
      commaActivator: _NavigateSettingIntent(),
      keyQActivator: _ExitAppIntent(),
      exportActivator: _CombinedExportIntent(),
      quickJumpActivator: _QuickJumpIntent(),
      saveActivator: _SaveIntent(),
      toggleSidebarActivator: _ToggleSidebarIntent(),
    };
  }
}

class _SidebarTile extends StatefulWidget {
  final RouterMenu menu;
  final String label;
  final bool active;
  final bool expanded;
  final VoidCallback onPressed;

  const _SidebarTile({
    required this.menu,
    required this.label,
    required this.active,
    required this.expanded,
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
    final expanded = widget.expanded;
    final hoverBackground = colors.foreground.withValues(alpha: 0.08);
    final backgroundColor = active
        ? colors.primary.withValues(alpha: 0.12)
        : _hovered
        ? hoverBackground
        : hoverBackground.withValues(alpha: 0);
    final foregroundColor = active
        ? colors.primary
        : _hovered
        ? colors.foreground
        : colors.mutedForeground;

    final tile = SizedBox(
      width: double.infinity,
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
              label: widget.label,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onPressed,
                child: expanded
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          height: 38,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            spacing: 10,
                            children: [
                              Icon(
                                widget.menu.icon,
                                size: 17,
                                color: foregroundColor,
                              ),
                              Expanded(
                                child: Text(
                                  widget.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: active
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: foregroundColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : AnimatedContainer(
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
                          color: foregroundColor,
                          semanticLabel: widget.label,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );

    if (expanded) return tile;

    return ShadTooltip(
      anchor: const ShadAnchor(
        childAlignment: Alignment.centerLeft,
        overlayAlignment: Alignment.centerRight,
        offset: Offset(6, 0),
      ),
      builder: (_) => Text(widget.label),
      child: ShadGestureDetector(child: tile),
    );
  }
}

class _SidebarToggleTile extends StatefulWidget {
  final bool expanded;
  final VoidCallback onPressed;

  const _SidebarToggleTile({required this.expanded, required this.onPressed});

  @override
  State<_SidebarToggleTile> createState() => _SidebarToggleTileState();
}

class _SidebarToggleTileState extends State<_SidebarToggleTile> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final expanded = widget.expanded;
    final label = expanded ? '收起' : '展开';
    final tooltipLabel = expanded ? '收起侧栏' : '展开侧栏';
    final icon = expanded
        ? LucideIcons.panelLeftClose
        : LucideIcons.panelLeftOpen;
    final hoverBackground = colors.foreground.withValues(alpha: 0.08);
    final backgroundColor = _hovered
        ? hoverBackground
        : hoverBackground.withValues(alpha: 0);
    final foregroundColor = _hovered
        ? colors.foreground
        : colors.mutedForeground;

    final tile = SizedBox(
      width: double.infinity,
      height: 38,
      child: Center(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Semantics(
            button: true,
            label: tooltipLabel,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onPressed,
              child: expanded
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          spacing: 10,
                          children: [
                            Icon(icon, size: 17, color: foregroundColor),
                            Expanded(
                              child: Text(
                                label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: foregroundColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      width: 38,
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        icon,
                        size: 17,
                        color: foregroundColor,
                        semanticLabel: tooltipLabel,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );

    if (expanded) return tile;

    return ShadTooltip(
      anchor: const ShadAnchor(
        childAlignment: Alignment.centerLeft,
        overlayAlignment: Alignment.centerRight,
        offset: Offset(6, 0),
      ),
      builder: (_) => Text(tooltipLabel),
      child: ShadGestureDetector(child: tile),
    );
  }
}

class _ToggleSidebarIntent extends Intent {}
