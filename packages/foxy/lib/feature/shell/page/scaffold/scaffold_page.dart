import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/page/ask_agent_action_button.dart';
import 'package:foxy/feature/data_sync/page/combined_export_dialog.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/integrity/page/where_used_action_button.dart';
import 'package:foxy/feature/shell/page/component/foxy_logo.dart';
import 'package:foxy/feature/shell/page/scaffold/dbc_reminder_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/quick_jump_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/server_dir_reminder_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/setup_wizard_dialog.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/common/window_button.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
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

class _AskAgentIntent extends Intent {}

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
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final shortcutLabel = FoxyShortcut.quickJump.displayLabel(
      isMac: !kIsWeb && Platform.isMacOS,
    );

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onPressed();
            return null;
          },
        ),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: Semantics(
          button: true,
          label: '快速跳转',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onPressed,
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                FoxyTheme.spacingMd,
                FoxyTheme.spacingXs,
                FoxyTheme.spacingSm,
                FoxyTheme.spacingXs,
              ),
              decoration: BoxDecoration(
                color: _hovered || _focused ? colors.accent : colors.card,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                border: Border.all(
                  color: _focused
                      ? colors.ring.withValues(alpha: FoxyTheme.alphaStrong)
                      : colors.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: FoxyTheme.spacingSm,
                children: [
                  Icon(
                    LucideIcons.search,
                    size: FoxyTheme.iconSizeSm,
                    color: colors.mutedForeground,
                  ),
                  Text(
                    '快速跳转',
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeSmall,
                      color: colors.mutedForeground,
                    ),
                  ),
                  FoxyKbd(shortcutLabel),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SaveIntent extends Intent {}

class _ScaffoldPageState extends State<ScaffoldPage>
    with SingleTickerProviderStateMixin {
  static const _headerHeight = 48.0;
  static const _collapsedSidebarWidth = 64.0;
  static const _expandedSidebarWidth = 180.0;
  static const _indicatorBarWidth = 3.0;
  static const _indicatorBarHeight = 18.0;

  static const _menuToEntityType = <RouterMenu, String>{
    RouterMenu.itemTemplate: 'item',
    RouterMenu.creatureTemplate: 'creature',
    RouterMenu.questTemplate: 'quest',
    RouterMenu.spell: 'spell',
  };
  static const _entityTypeToMenu = <String, RouterMenu>{
    'item': RouterMenu.itemTemplate,
    'creature': RouterMenu.creatureTemplate,
    'quest': RouterMenu.questTemplate,
    'spell': RouterMenu.spell,
  };
  final featureState = GetIt.instance.get<FeatureStateViewModel>();
  final setupViewModel = GetIt.instance.get<SetupStatusViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();
  final FoxyStateViewModel? _stateViewModel =
      GetIt.instance.isRegistered<FoxyStateViewModel>()
      ? GetIt.instance.get<FoxyStateViewModel>()
      : null;
  final GlobalKey _sidebarStackKey = GlobalKey();
  final GlobalKey _topMenuViewportKey = GlobalKey();
  final Map<RouterMenu, GlobalKey> _sidebarTileKeys = {};
  final ScrollController _topMenuScrollController = ScrollController();
  late final AnimationController _sidebarIndicatorController;
  double _sidebarPillFromTop = 0;
  double _sidebarPillFromHeight = 0;
  double _sidebarPillToTop = 0;
  double _sidebarPillToHeight = 0;
  double _topMenuClipTop = 0;
  double _topMenuClipBottom = 0;
  RouterMenu? _sidebarIndicatorMenu;
  bool _sidebarIndicatorInTopMenu = false;
  bool _sidebarIndicatorReady = false;
  bool _sidebarMeasureScheduled = false;
  bool _sidebarMeasureSyncOnly = false;
  var _localSidebarExpanded = false;

  var _sidebarAnimating = false;

  Future<bool> Function()? _previousConfirmLeave;

  bool get _sidebarExpanded =>
      _stateViewModel?.sidebarExpanded.value ?? _localSidebarExpanded;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    var rightColumnChildren = [
      SignalBuilder(builder: (_) => _buildBreadcrumb()),
      Expanded(
        child: FoxyDetailHeaderActionsScope(
          builder: _buildDetailHeaderActions,
          child: const AutoRouter(),
        ),
      ),
    ];
    final children = [
      SignalBuilder(builder: (_) => _buildLeftBar()),
      const VerticalDivider(width: 1),
      Expanded(child: Column(children: rightColumnChildren)),
    ];
    final topWorkspace = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
    var scaffold = Material(
      animationDuration: Duration.zero,
      color: colors.background,
      child: topWorkspace,
    );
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
        _WhereUsedIntent: CallbackAction<_WhereUsedIntent>(
          onInvoke: (_) {
            _openActiveWhereUsed();
            return null;
          },
        ),
        _AskAgentIntent: CallbackAction<_AskAgentIntent>(
          onInvoke: (_) {
            _openActiveAskAgent();
            return null;
          },
        ),
        _NavigateSettingIntent: CallbackAction<_NavigateSettingIntent>(
          onInvoke: (_) {
            if (ModalRoute.of(context)?.isCurrent != true) return null;
            routerFacade.navigateToMenu(RouterMenu.setting);
            return null;
          },
        ),
        _ExitAppIntent: CallbackAction<_ExitAppIntent>(
          onInvoke: (_) {
            _requestExitApp();
            return null;
          },
        ),
        _ToggleSidebarIntent: CallbackAction<_ToggleSidebarIntent>(
          onInvoke: (_) {
            if (ModalRoute.of(context)?.isCurrent != true) return null;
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
    _sidebarIndicatorController.dispose();
    _topMenuScrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _previousConfirmLeave = routerFacade.confirmLeave;
    routerFacade.confirmLeave = _confirmLeave;
    _sidebarIndicatorController = AnimationController(
      vsync: this,
      duration: FoxyTheme.motionNormal,
    );
    _topMenuScrollController.addListener(_handleTopMenuScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkSetup());
  }

  Widget _buildBreadcrumb() {
    final colors = FoxyTheme.colorsOf(context);
    final nodes = routerFacade.path.value;
    var children = <Widget>[];
    for (var i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final isLast = i == nodes.length - 1;
      var text = Text(
        node.label,
        style: TextStyle(
          fontSize: FoxyTheme.fontSizeBody,
          fontWeight: isLast
              ? FoxyTheme.fontWeightMedium
              : FoxyTheme.fontWeightRegular,
          color: isLast ? colors.foreground : null,
        ),
      );
      if (!isLast) {
        final index = i;
        var item = ShadBreadcrumbLink(
          normalColor: colors.mutedForeground,
          hoverColor: colors.foreground,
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
          color: colors.shellBackground,
          border: Border(bottom: borderSide),
        ),
        padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingLg),
        width: double.infinity,
        child: Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ShadBreadcrumb(children: children),
                ),
              ),
            ),
            if (FoxyBuild.isNightly) const FoxyBadge.neutral('Nightly'),
            _QuickJumpTrigger(onPressed: _showQuickJumpDialog),
            const WindowButton(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDetailHeaderActions(
    BuildContext context, {
    required String title,
    required String? recordKey,
    required String? recordName,
    required bool isNew,
  }) {
    if (isNew || recordKey == null) return const [];
    if (!GetIt.instance.isRegistered<RouteResolver>()) return const [];

    RouteData? routeData;
    try {
      routeData = RouteData.of(context);
    } catch (_) {
      routeData = null;
    }
    if (routeData == null) return const [];

    final resolver = GetIt.instance.get<RouteResolver>();
    final target = resolver.targetForRouteName(routeData.name);
    if (target == null || target.keyColumns.isEmpty) return const [];

    final id = resolver.parsePrimaryId(recordKey);
    final keyValues = resolver.extractRecordKeys(
      routeData.name,
      routeArgs: routeData.args,
      recordKey: recordKey,
    );
    final recordContext = AgentRecordContext(
      table: target.table,
      tableLabel: resolver.tableDisplayName(target.table),
      recordKey: recordKey,
      recordName: recordName,
      keyValues: keyValues,
    );

    final showWhereUsed =
        id != null &&
        id > 0 &&
        GetIt.instance.isRegistered<ReferenceGraph>() &&
        GetIt.instance.get<ReferenceGraph>().hasIncomingReferences(
          target.table,
          targetColumn: target.keyColumns.first,
        );

    return [
      if (showWhereUsed)
        WhereUsedActionButton(
          table: target.table,
          column: target.keyColumns.first,
          id: id,
          recordKey: recordKey,
          recordName: recordName,
        ),
      AskAgentActionButton(
        recordContext: recordContext,
        routerFacade: routerFacade,
      ),
    ];
  }

  Widget _buildLeftBar() {
    final colors = FoxyTheme.colorsOf(context);
    final expanded = _sidebarExpanded;
    final showText = expanded || _sidebarAnimating;
    // Read state here rather than inside a layout callback: SignalBuilder only
    // tracks signals read during build, so a read during layout would never
    // rebuild the sidebar when the active menu changes.
    final activeMenu = routerFacade.activeMenu;
    final pinnedFeatures = featureState.pinnedFeatures.value;
    final featureLabels = {
      for (final feature in pinnedFeatures) feature.menu: feature.name,
    };
    final menus = RouterMenu.sidebarMenus(
      pinnedFeatures.map((feature) => feature.menu),
    );
    final bottomSet = const {
      RouterMenu.integrityCheck,
      RouterMenu.agent,
      RouterMenu.setting,
    };
    final topMenus = menus.where((m) => !bottomSet.contains(m)).toList();
    final bottomMenus = menus.where(bottomSet.contains).toList();
    _scheduleSidebarMeasure();

    const brandMark = SizedBox.square(
      dimension: 32,
      child: Center(child: FoxyLogo(size: 30)),
    );

    final brandHeader = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (_) => windowManager.startDragging(),
      onDoubleTap: _toggleMaximize,
      child: Container(
        height: _headerHeight,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingLg),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.border)),
        ),
        child: Row(
          children: [
            brandMark,
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: FoxyTheme.spacingSm),
                child: AnimatedOpacity(
                  opacity: expanded ? 1 : 0,
                  duration: FoxyTheme.motionDuration(
                    context,
                    FoxyTheme.motionFast,
                  ),
                  child: showText
                      ? Text(
                          'FOXY',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: colors.foreground,
                            fontSize: FoxyTheme.fontSizeBody,
                            fontWeight: FoxyTheme.fontWeightSemibold,
                          ),
                        )
                      : const SizedBox(),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final bottomWidgets = <Widget>[
      if (bottomMenus.contains(RouterMenu.integrityCheck))
        _buildLeftBarTile(
          RouterMenu.integrityCheck,
          showText,
          activeMenu,
          featureLabels,
        ),
      if (bottomMenus.contains(RouterMenu.agent))
        _buildLeftBarTile(
          RouterMenu.agent,
          showText,
          activeMenu,
          featureLabels,
        ),
      if (bottomMenus.contains(RouterMenu.setting))
        _buildLeftBarTile(
          RouterMenu.setting,
          showText,
          activeMenu,
          featureLabels,
        ),
      const Padding(
        padding: EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingMd,
          vertical: FoxyTheme.spacingSm,
        ),
        child: Divider(height: 1),
      ),
      _SidebarToggleTile(
        expanded: expanded,
        showText: showText,
        onPressed: _toggleSidebarExpanded,
      ),
    ];

    return ColoredBox(
      color: colors.shellBackground,
      child: NotificationListener<SizeChangedLayoutNotification>(
        onNotification: (_) {
          _scheduleSidebarMeasure(animate: false);
          return false;
        },
        child: SizeChangedLayoutNotifier(
          child: AnimatedContainer(
            duration: FoxyTheme.motionDuration(context, FoxyTheme.motionNormal),
            curve: FoxyTheme.motionCurve,
            width: expanded ? _expandedSidebarWidth : _collapsedSidebarWidth,
            onEnd: _handleSidebarAnimationEnd,
            child: Stack(
              key: _sidebarStackKey,
              children: [
                _buildSidebarIndicator(colors.primary),
                Padding(
                  padding: const EdgeInsets.only(bottom: FoxyTheme.spacingSm),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: FoxyTheme.spacingSm,
                        ),
                        child: brandHeader,
                      ),
                      Expanded(
                        key: _topMenuViewportKey,
                        child: SingleChildScrollView(
                          controller: _topMenuScrollController,
                          padding: const EdgeInsets.symmetric(
                            vertical: FoxyTheme.spacingXs,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: FoxyTheme.spacingXs,
                            children: topMenus
                                .map(
                                  (menu) => _buildLeftBarTile(
                                    menu,
                                    showText,
                                    activeMenu,
                                    featureLabels,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: FoxyTheme.spacingMd,
                          vertical: FoxyTheme.spacingSm,
                        ),
                        child: Divider(height: 1),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: FoxyTheme.spacingXs,
                        children: bottomWidgets,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeftBarTile(
    RouterMenu menu,
    bool showText,
    RouterMenu active,
    Map<RouterMenu, String> featureLabels,
  ) {
    final featureName = featureLabels[menu];
    final label = (featureName != null && featureName.isNotEmpty)
        ? featureName
        : menu.title;
    return _SidebarTile(
      key: _sidebarTileKeys.putIfAbsent(menu, () => GlobalKey()),
      menu: menu,
      label: label,
      active: active == menu,
      expanded: _sidebarExpanded,
      showText: showText,
      onPressed: () => routerFacade.navigateToMenu(menu),
    );
  }

  Widget _buildSidebarIndicator(Color primary) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _sidebarIndicatorController,
          builder: (context, _) {
            final indicator = _currentSidebarIndicator();
            if (indicator.height <= 0) return const SizedBox.shrink();
            final stack = Stack(
              children: [
                Positioned(
                  left: FoxyTheme.spacingMd,
                  right: FoxyTheme.spacingMd,
                  top: indicator.top,
                  height: indicator.height,
                  child: DecoratedBox(
                    key: const ValueKey('foxy-sidebar-indicator'),
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: FoxyTheme.alphaSubtle),
                      borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  top:
                      indicator.top +
                      indicator.height / 2 -
                      _indicatorBarHeight / 2,
                  width: _indicatorBarWidth,
                  height: _indicatorBarHeight,
                  child: DecoratedBox(
                    key: const ValueKey('foxy-sidebar-bar'),
                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(FoxyTheme.radiusSm),
                      ),
                    ),
                  ),
                ),
              ],
            );
            if (_sidebarIndicatorInTopMenu &&
                _topMenuClipBottom > _topMenuClipTop) {
              return ClipRect(
                clipper: _VerticalBandClipper(
                  top: _topMenuClipTop,
                  bottom: _topMenuClipBottom,
                ),
                child: stack,
              );
            }
            return stack;
          },
        ),
      ),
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

  ({double top, double height}) _currentSidebarIndicator() {
    final progress = FoxyTheme.motionCurve.transform(
      _sidebarIndicatorController.value,
    );
    return (
      top:
          _sidebarPillFromTop +
          (_sidebarPillToTop - _sidebarPillFromTop) * progress,
      height:
          _sidebarPillFromHeight +
          (_sidebarPillToHeight - _sidebarPillFromHeight) * progress,
    );
  }

  void _handleSidebarAnimationEnd() {
    if (!mounted || !_sidebarAnimating) return;
    setState(() => _sidebarAnimating = false);
  }

  void _handleTopMenuScroll() {
    _scheduleSidebarMeasure(animate: false);
  }

  void _measureSidebarIndicator({required bool syncOnly}) {
    final stackBox =
        _sidebarStackKey.currentContext?.findRenderObject() as RenderBox?;
    if (stackBox == null || !stackBox.hasSize) return;
    final viewportBox =
        _topMenuViewportKey.currentContext?.findRenderObject() as RenderBox?;
    var clipTop = 0.0;
    var clipBottom = 0.0;
    if (viewportBox != null && viewportBox.hasSize) {
      final viewportOffset = viewportBox.localToGlobal(
        Offset.zero,
        ancestor: stackBox,
      );
      clipTop = viewportOffset.dy;
      clipBottom = viewportOffset.dy + viewportBox.size.height;
    }
    final rects = <RouterMenu, ({double top, double height})>{};
    for (final entry in _sidebarTileKeys.entries) {
      final tileContext = entry.value.currentContext;
      if (tileContext == null) continue;
      final box = tileContext.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final offset = box.localToGlobal(Offset.zero, ancestor: stackBox);
      rects[entry.key] = (top: offset.dy, height: box.size.height);
    }
    _sidebarTileKeys.removeWhere((menu, _) => !rects.containsKey(menu));

    final active = routerFacade.activeMenu;
    final inTopMenu =
        active != RouterMenu.integrityCheck &&
        active != RouterMenu.agent &&
        active != RouterMenu.setting;
    final rect = rects[active];
    final targetWidth = rect?.height ?? 0;
    if (rect == null || targetWidth <= 0) {
      if (_sidebarIndicatorMenu == null && _sidebarPillToHeight == 0) {
        return;
      }
      setState(() {
        _sidebarIndicatorMenu = null;
        _sidebarIndicatorInTopMenu = false;
        _topMenuClipTop = clipTop;
        _topMenuClipBottom = clipBottom;
        _sidebarPillFromTop = 0;
        _sidebarPillFromHeight = 0;
        _sidebarPillToTop = 0;
        _sidebarPillToHeight = 0;
        _sidebarIndicatorReady = false;
        _sidebarIndicatorController.stop();
        _sidebarIndicatorController.value = 0;
      });
      return;
    }

    final targetLeft = rect.top;
    if (_sidebarIndicatorMenu != active) {
      final current = _currentSidebarIndicator();
      final disableAnimations = FoxyTheme.disableAnimationsOf(context);
      final canAnimate =
          _sidebarIndicatorReady &&
          !syncOnly &&
          !disableAnimations &&
          current.height > 0;
      setState(() {
        _sidebarIndicatorMenu = active;
        _sidebarIndicatorInTopMenu = inTopMenu;
        _topMenuClipTop = clipTop;
        _topMenuClipBottom = clipBottom;
        if (canAnimate) {
          _sidebarPillFromTop = current.top;
          _sidebarPillFromHeight = current.height;
          _sidebarPillToTop = targetLeft;
          _sidebarPillToHeight = targetWidth;
          _sidebarIndicatorController.forward(from: 0);
        } else {
          _sidebarPillFromTop = _sidebarPillToTop = targetLeft;
          _sidebarPillFromHeight = _sidebarPillToHeight = targetWidth;
          _sidebarIndicatorReady = true;
          _sidebarIndicatorController.stop();
          _sidebarIndicatorController.value = 0;
        }
      });
      return;
    }

    if (_sidebarIndicatorController.isAnimating) return;
    final current = _currentSidebarIndicator();
    final needsSync =
        !_sidebarIndicatorReady ||
        _sidebarIndicatorInTopMenu != inTopMenu ||
        _topMenuClipTop != clipTop ||
        _topMenuClipBottom != clipBottom ||
        current.top != targetLeft ||
        current.height != targetWidth;
    if (needsSync) {
      setState(() {
        _sidebarIndicatorInTopMenu = inTopMenu;
        _topMenuClipTop = clipTop;
        _topMenuClipBottom = clipBottom;
        _sidebarPillFromTop = _sidebarPillToTop = targetLeft;
        _sidebarPillFromHeight = _sidebarPillToHeight = targetWidth;
        _sidebarIndicatorReady = true;
        _sidebarIndicatorController.value = 0;
      });
    }
  }

  void _openActiveAskAgent() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    AskAgentActionButton.triggerActive();
  }

  void _openActiveWhereUsed() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    WhereUsedActionButton.triggerActive();
  }

  Future<void> _requestExitApp() async {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    final anyWorkflowRunning =
        GetIt.instance.isRegistered<CombinedExportWorkflowViewModel>() &&
            GetIt.instance.get<CombinedExportWorkflowViewModel>().isRunning ||
        GetIt.instance.isRegistered<DbcImportWorkflowViewModel>() &&
            GetIt.instance.get<DbcImportWorkflowViewModel>().isRunning ||
        GetIt.instance.isRegistered<DbcExportWorkflowViewModel>() &&
            GetIt.instance.get<DbcExportWorkflowViewModel>().isRunning ||
        GetIt.instance.isRegistered<MpqExportWorkflowViewModel>() &&
            GetIt.instance.get<MpqExportWorkflowViewModel>().isRunning;
    if (anyWorkflowRunning) {
      DialogUtil.instance.error('有正在进行的同步任务，请等待完成或取消后再退出。');
      return;
    }
    if (routerFacade.hasUnsavedChanges) {
      final canLeave = await _confirmLeave();
      if (!canLeave) return;
    }
    exit(0);
  }

  void _saveActiveForm() {
    if (ModalRoute.of(context)?.isCurrent != true) return;
    FoxyDetailFormScope.saveActive();
  }

  void _scheduleSidebarMeasure({bool animate = true}) {
    if (!animate) _sidebarMeasureSyncOnly = true;
    if (_sidebarMeasureScheduled) return;
    _sidebarMeasureScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _sidebarMeasureScheduled = false;
      if (!mounted) return;
      final syncOnly = _sidebarMeasureSyncOnly;
      _sidebarMeasureSyncOnly = false;
      _measureSidebarIndicator(syncOnly: syncOnly);
    });
  }

  Future<QuickJumpEntitySearchPage> _searchQuickJumpEntities(
    String query, {
    List<RouterMenu>? types,
    Map<RouterMenu, int> offsetByMenu = const {},
  }) async {
    final searchUseCase = GetIt.instance.get<GlobalEntitySearchUseCase>();
    final resolver = GetIt.instance.get<RouteResolver>();
    final entityTypes = types == null
        ? GlobalEntitySearchUseCase.searchableTypes
        : [for (final menu in types) ?_menuToEntityType[menu]];
    final offsetByType = <String, int>{
      for (final entry in offsetByMenu.entries)
        ?_menuToEntityType[entry.key]: entry.value,
    };
    final page = await searchUseCase.searchPage(
      query,
      types: entityTypes,
      offsetByType: offsetByType,
    );
    final entries = <QuickJumpEntityEntry>[];
    for (final match in page.matches) {
      final resolved = resolver.resolveById(match.table, match.id);
      if (resolved == null) continue;
      final subtitleParts = <String>[
        '#${match.id}',
        if (match.subtext case final subtext? when subtext.isNotEmpty) subtext,
        if (match.localizedName != null &&
            match.name.isNotEmpty &&
            match.name != match.localizedName)
          match.name,
      ];
      entries.add(
        QuickJumpEntityEntry(
          id: match.id,
          menu: resolved.menu,
          route: resolved.route,
          typeLabel: resolved.menu.title,
          title: match.displayName,
          subtitle: subtitleParts.join(' · '),
        ),
      );
    }
    final hasMoreMenus = <RouterMenu>{
      for (final type in page.hasMoreTypes) ?_entityTypeToMenu[type],
    };
    return QuickJumpEntitySearchPage(
      entries: entries,
      hasMoreMenus: hasMoreMenus,
    );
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
    final hasEntitySearch =
        GetIt.instance.isRegistered<GlobalEntitySearchUseCase>() &&
        GetIt.instance.isRegistered<RouteResolver>();
    DialogUtil.show<void>(
      context: context,
      builder: (_) => QuickJumpDialog(
        features: featureState.allFeatures.value,
        activeMenu: routerFacade.activeMenu,
        onSelect: (menu, {parentMenu}) {
          routerFacade.navigateToMenu(menu, parentMenu: parentMenu);
        },
        onSearchEntities: hasEntitySearch ? _searchQuickJumpEntities : null,
        onSelectEntity: hasEntitySearch
            ? (entry) {
                routerFacade.pushDetail(route: entry.route, menu: entry.menu);
              }
            : null,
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
    final animating = !FoxyTheme.disableAnimationsOf(context);
    setState(() => _sidebarAnimating = animating);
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
    final isMac = Platform.isMacOS;
    return {
      FoxyShortcut.openSettings.activator(isMac: isMac):
          _NavigateSettingIntent(),
      FoxyShortcut.exitApp.activator(isMac: isMac): _ExitAppIntent(),
      FoxyShortcut.combinedExport.activator(isMac: isMac):
          _CombinedExportIntent(),
      FoxyShortcut.quickJump.activator(isMac: isMac): _QuickJumpIntent(),
      FoxyShortcut.saveForm.activator(isMac: isMac): _SaveIntent(),
      FoxyShortcut.whereUsed.activator(isMac: isMac): _WhereUsedIntent(),
      FoxyShortcut.askAgent.activator(isMac: isMac): _AskAgentIntent(),
      FoxyShortcut.toggleSidebar.activator(isMac: isMac):
          _ToggleSidebarIntent(),
    };
  }
}

class _SidebarTile extends StatefulWidget {
  final RouterMenu menu;
  final String label;
  final bool active;
  final bool expanded;
  final bool showText;
  final VoidCallback onPressed;

  const _SidebarTile({
    super.key,
    required this.menu,
    required this.label,
    required this.active,
    required this.expanded,
    required this.showText,
    required this.onPressed,
  });

  @override
  State<_SidebarTile> createState() => _SidebarTileState();
}

class _SidebarTileState extends State<_SidebarTile> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final active = widget.active;
    final expanded = widget.expanded;
    final hoverBackground = colors.accent;
    final backgroundColor = !active && (_hovered || _focused)
        ? hoverBackground
        : FoxyTheme.transparent;
    final foregroundColor = active
        ? colors.primary
        : _hovered || _focused
        ? colors.foreground
        : colors.mutedForeground;

    final tile = SizedBox(
      width: double.infinity,
      height: FoxyTheme.buttonSizeLg,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowFocusHighlight: (focused) {
          if (_focused != focused) setState(() => _focused = focused);
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed();
              return null;
            },
          ),
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            if (!_hovered) setState(() => _hovered = true);
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: Semantics(
            button: true,
            selected: active,
            label: widget.label,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onPressed,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: FoxyTheme.spacingMd,
                ),
                child: Container(
                  height: FoxyTheme.buttonSizeLg,
                  padding: const EdgeInsets.symmetric(
                    horizontal: FoxyTheme.spacingMd,
                  ),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                  ),
                  foregroundDecoration: _focused
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            FoxyTheme.radiusMd,
                          ),
                          border: Border.all(
                            color: colors.ring.withValues(
                              alpha: FoxyTheme.alphaStrong,
                            ),
                          ),
                        )
                      : null,
                  child: Row(
                    children: [
                      Icon(
                        widget.menu.icon,
                        size: FoxyTheme.iconSizeMd,
                        color: foregroundColor,
                        semanticLabel: expanded ? null : widget.label,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: FoxyTheme.spacingSm,
                          ),
                          child: AnimatedOpacity(
                            opacity: expanded ? 1 : 0,
                            duration: FoxyTheme.motionDuration(
                              context,
                              FoxyTheme.motionFast,
                            ),
                            child: widget.showText
                                ? Text(
                                    widget.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: FoxyTheme.fontSizeBody,
                                      fontWeight: FoxyTheme.fontWeightMedium,
                                      color: foregroundColor,
                                    ),
                                  )
                                : const SizedBox(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (expanded) return tile;

    // The collapsed sidebar hides the module name.
    // ignore: foxy_lint/no_unapproved_tooltip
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
  final bool showText;
  final VoidCallback onPressed;

  const _SidebarToggleTile({
    required this.expanded,
    required this.showText,
    required this.onPressed,
  });

  @override
  State<_SidebarToggleTile> createState() => _SidebarToggleTileState();
}

class _SidebarToggleTileState extends State<_SidebarToggleTile> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final expanded = widget.expanded;
    final label = expanded ? '收起' : '展开';
    final tooltipLabel = expanded ? '收起侧栏' : '展开侧栏';
    final icon = expanded
        ? LucideIcons.panelLeftClose
        : LucideIcons.panelLeftOpen;
    final hoverBackground = colors.accent;
    final backgroundColor = _hovered || _focused
        ? hoverBackground
        : hoverBackground.withValues(alpha: 0);
    final foregroundColor = _hovered || _focused
        ? colors.foreground
        : colors.mutedForeground;

    final tile = SizedBox(
      width: double.infinity,
      height: FoxyTheme.buttonSizeLg,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowFocusHighlight: (focused) {
          if (_focused != focused) setState(() => _focused = focused);
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed();
              return null;
            },
          ),
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            if (!_hovered) setState(() => _hovered = true);
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: Semantics(
            button: true,
            label: tooltipLabel,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onPressed,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: FoxyTheme.spacingMd,
                ),
                child: Container(
                  height: FoxyTheme.buttonSizeLg,
                  padding: const EdgeInsets.symmetric(
                    horizontal: FoxyTheme.spacingMd,
                  ),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                  ),
                  foregroundDecoration: _focused
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            FoxyTheme.radiusMd,
                          ),
                          border: Border.all(
                            color: colors.ring.withValues(
                              alpha: FoxyTheme.alphaStrong,
                            ),
                          ),
                        )
                      : null,
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: FoxyTheme.iconSizeMd,
                        color: foregroundColor,
                        semanticLabel: expanded ? null : tooltipLabel,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: FoxyTheme.spacingSm,
                          ),
                          child: AnimatedOpacity(
                            opacity: expanded ? 1 : 0,
                            duration: FoxyTheme.motionDuration(
                              context,
                              FoxyTheme.motionFast,
                            ),
                            child: widget.showText
                                ? Text(
                                    label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: FoxyTheme.fontSizeBody,
                                      fontWeight: FoxyTheme.fontWeightMedium,
                                      color: foregroundColor,
                                    ),
                                  )
                                : const SizedBox(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (expanded) return tile;

    // The collapsed sidebar hides the expand action label.
    // ignore: foxy_lint/no_unapproved_tooltip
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

class _VerticalBandClipper extends CustomClipper<Rect> {
  final double top;
  final double bottom;

  const _VerticalBandClipper({required this.top, required this.bottom});

  @override
  Rect getClip(Size size) => Rect.fromLTRB(0, top, size.width, bottom);

  @override
  bool shouldReclip(covariant _VerticalBandClipper oldClipper) {
    return oldClipper.top != top || oldClipper.bottom != bottom;
  }
}

class _WhereUsedIntent extends Intent {}
