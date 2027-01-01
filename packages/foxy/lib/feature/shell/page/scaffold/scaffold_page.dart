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
import 'package:foxy/feature/data_sync/view_model/data_sync_state_view_model.dart';
import 'package:foxy/feature/integrity/page/where_used_action_button.dart';
import 'package:foxy/feature/shell/page/component/foxy_logo.dart';
import 'package:foxy/feature/shell/page/scaffold/dbc_reminder_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/quick_jump_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/server_dir_reminder_dialog.dart';
import 'package:foxy/feature/shell/page/scaffold/setup_wizard_dialog.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/common/window_button.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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

class _ExitAppIntent extends Intent {}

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
          label: context.t.shell.scaffold.quickJump,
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
                    HugeIcons.strokeRoundedSearch01,
                    size: FoxyTheme.iconSizeSm,
                    color: colors.mutedForeground,
                  ),
                  Text(
                    context.t.shell.scaffold.quickJump,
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
  // Tiles keep the same inset and content padding in both states: the square
  // in the collapsed rail widens smoothly with the rail while the icon stays
  // centered on the brand mark.
  static const _sidebarTileInset =
      (_collapsedSidebarWidth - FoxyTheme.buttonSizeLg) / 2;
  static const _sidebarTilePadding =
      (FoxyTheme.buttonSizeLg - FoxyTheme.iconSizeMd) / 2;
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
  late final dataSync = GetIt.instance.get<DataSyncStateViewModel>();
  final featureState = GetIt.instance.get<FeatureStateViewModel>();
  final setupViewModel = GetIt.instance.get<SetupStatusViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();
  final FoxyStateViewModel? _stateViewModel =
      GetIt.instance.isRegistered<FoxyStateViewModel>()
      ? GetIt.instance.get<FoxyStateViewModel>()
      : null;
  final DatabaseSessionViewModel? _sessionViewModel =
      GetIt.instance.isRegistered<DatabaseSessionViewModel>()
      ? GetIt.instance.get<DatabaseSessionViewModel>()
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

  Map<ShortcutActivator, Intent> get _shortcuts {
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
          child: AutoRouter(
            placeholder: (context) =>
                ColoredBox(color: FoxyTheme.colorsOf(context).background),
          ),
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
        shortcuts: _shortcuts,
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
    final worldDatabase = _sessionViewModel?.worldDatabase.value;
    final nodes = routerFacade.path.value;
    var children = <Widget>[];
    for (var i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final isLast = i == nodes.length - 1;
      var text = Text(
        node.labelFor(context.t),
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
            if (worldDatabase case final name? when name.isNotEmpty)
              FoxyBadge.tinted(name, color: colors.primary),
            _QuickJumpTrigger(onPressed: _showQuickJumpDialog),
            const WindowButton(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDetailHeaderActions(
    BuildContext context, {
    required Object persistedKey,
    required String recordKey,
    required String? recordName,
  }) {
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
    if (target == null) return const [];
    final keyValues = target.keyValues(persistedKey);
    if (keyValues.isEmpty) return const [];
    final id = keyValues[target.keyColumns.first];
    final recordContext = AgentRecordContext(
      table: target.table,
      tableLabel: resolver.tableDisplayMessage(target.table),
      recordKey: recordKey,
      recordName: recordName,
      keyValues: keyValues,
    );

    // The spell group route is anchored at an optional stack rule. Members
    // define the group ID even before a rule is saved.
    final (
      referenceTable,
      referenceColumn,
    ) = target.table == 'spell_group_stack_rules'
        ? ('spell_group', 'id')
        : (target.table, target.keyColumns.first);
    final showWhereUsed =
        GetIt.instance.isRegistered<ReferenceGraph>() &&
        GetIt.instance.get<ReferenceGraph>().canQueryTarget(
          referenceTable,
          id: id,
          targetColumn: referenceColumn,
        );

    return [
      if (showWhereUsed)
        WhereUsedActionButton(
          table: referenceTable,
          column: referenceColumn,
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
      for (final feature in pinnedFeatures)
        feature.menu: feature.displayName(context.t),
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
        : context.t.resolve(menu.title);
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
                  left: _sidebarTileInset,
                  right: _sidebarTileInset,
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
      title: context.t.shell.scaffold.unsavedChanges,
      description: context.t.shell.scaffold.confirmLeaveDescription,
      confirmText: context.t.shell.scaffold.discardChanges,
      cancelText: context.t.shell.scaffold.stay,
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
    if (dataSync.isTransferRunning) {
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.scaffold.requestExitApp,
      );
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
    if (dataSync.isTransferRunning) return;
    DialogUtil.show(
      context: context,
      barrierDismissible: false,
      builder: (context) => CombinedExportDialog(vm: dataSync.combinedExport),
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
        importVm: dataSync.dbcImport,
        iconVm: dataSync.iconExtract,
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
                  horizontal: _ScaffoldPageState._sidebarTileInset,
                ),
                child: Container(
                  height: FoxyTheme.buttonSizeLg,
                  padding: const EdgeInsets.symmetric(
                    horizontal: _ScaffoldPageState._sidebarTilePadding,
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
    final label = expanded
        ? context.t.shell.scaffold.collapse
        : context.t.shell.scaffold.expand;
    final tooltipLabel = expanded
        ? context.t.shell.scaffold.collapseSidebar
        : context.t.shell.scaffold.expandSidebar;
    // The glyph names describe the current panel state. Point toward the action.
    final icon = expanded
        ? HugeIcons.strokeRoundedPanelLeftOpen
        : HugeIcons.strokeRoundedPanelLeftClose;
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
                  horizontal: _ScaffoldPageState._sidebarTileInset,
                ),
                child: Container(
                  height: FoxyTheme.buttonSizeLg,
                  padding: const EdgeInsets.symmetric(
                    horizontal: _ScaffoldPageState._sidebarTilePadding,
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
