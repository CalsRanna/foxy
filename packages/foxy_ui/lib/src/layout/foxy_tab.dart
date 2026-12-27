import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxy_ui/src/layout/foxy_elastic_span.dart';
import 'package:foxy_ui/src/layout/foxy_lazy_indexed_stack.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyTab extends StatefulWidget {
  final List<Widget> tabs;
  final List<Widget> contents;
  final Set<int> disabledIndexes;
  final String? disabledTooltip;
  final Map<int, String> disabledTooltips;
  final ValueChanged<int>? onTabChanged;

  const FoxyTab({
    super.key,
    required this.tabs,
    required this.contents,
    this.disabledIndexes = const {},
    this.disabledTooltip,
    this.disabledTooltips = const {},
    this.onTabChanged,
  });

  @override
  State<FoxyTab> createState() => _FoxyTabState();
}

/// Optional visual style inherited by descendant [FoxyTab] widgets.
///
/// Allows a detail page layout to merge its header surface seamlessly with the
/// tab strip while keeping content padding isolated from the bar.
class FoxyTabStyle extends InheritedWidget {
  final Color? barBackgroundColor;
  final EdgeInsetsGeometry? barPadding;
  final EdgeInsetsGeometry? contentPadding;

  const FoxyTabStyle({
    super.key,
    this.barBackgroundColor,
    this.barPadding,
    this.contentPadding,
    required super.child,
  });

  @override
  bool updateShouldNotify(FoxyTabStyle oldWidget) {
    return barBackgroundColor != oldWidget.barBackgroundColor ||
        barPadding != oldWidget.barPadding ||
        contentPadding != oldWidget.contentPadding;
  }

  static FoxyTabStyle? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<FoxyTabStyle>();
  }
}

class _FoxyTabDisabledTooltip extends StatefulWidget {
  final String label;
  final Widget child;

  const _FoxyTabDisabledTooltip({required this.label, required this.child});

  @override
  State<_FoxyTabDisabledTooltip> createState() =>
      _FoxyTabDisabledTooltipState();
}

class _FoxyTabDisabledTooltipState extends State<_FoxyTabDisabledTooltip> {
  final _controller = ShadTooltipController();

  @override
  Widget build(BuildContext context) {
    // Render disabled-reason tooltip explicitly configured on FoxyTab.
    // ignore: foxy_lint/no_unapproved_tooltip
    return ShadTooltip(
      controller: _controller,
      builder: (_) => Text(widget.label),
      child: MouseRegion(
        cursor: SystemMouseCursors.forbidden,
        onEnter: (_) => _controller.show(),
        onExit: (_) => _controller.hide(),
        child: widget.child,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _FoxyTabIndicator extends StatelessWidget {
  final double width;
  const _FoxyTabIndicator({required this.width});

  @override
  Widget build(BuildContext context) {
    final primary = FoxyTheme.colorsOf(context).primary;
    return Container(
      key: const ValueKey('foxy-tab-indicator'),
      height: 2,
      width: width,
      decoration: BoxDecoration(
        color: primary,
        // Tab underline indicator uses a 2px top cap.
        // ignore: foxy_lint/use_foxy_radius
        borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
      ),
    );
  }
}

class _FoxyTabItem extends StatefulWidget {
  final bool active;
  final bool disabled;
  final String? disabledTooltip;
  final void Function()? onTap;
  final Widget child;
  const _FoxyTabItem({
    super.key,
    this.active = false,
    this.disabled = false,
    this.disabledTooltip,
    this.onTap,
    required this.child,
  });

  @override
  State<_FoxyTabItem> createState() => _FoxyTabItemState();
}

class _FoxyTabItemState extends State<_FoxyTabItem> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final primary = colors.primary;
    final foreground = colors.foreground;
    final mutedForeground = colors.mutedForeground;
    final disabledColor = colors.mutedForeground.withValues(
      alpha: FoxyTheme.alphaMuted,
    );

    final color = widget.disabled
        ? disabledColor
        : widget.active
        ? primary
        : _hovered || _focused
        ? foreground
        : mutedForeground;

    final textStyle = TextStyle(
      color: color,
      fontSize: FoxyTheme.fontSizeBody,
      fontWeight: FoxyTheme.fontWeightMedium,
    );
    final container = Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingMd),
      decoration: _focused && !widget.disabled
          ? BoxDecoration(
              border: Border.all(
                color: colors.ring.withValues(alpha: FoxyTheme.alphaStrong),
              ),
              borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
            )
          : null,
      child: DefaultTextStyle.merge(style: textStyle, child: widget.child),
    );
    if (widget.disabled) {
      final semantics = Semantics(
        button: true,
        selected: widget.active,
        enabled: false,
        child: container,
      );
      final tooltip = widget.disabledTooltip;
      if (tooltip != null &&
          tooltip.isNotEmpty &&
          ShadTheme.maybeOf(context) != null) {
        return _FoxyTabDisabledTooltip(label: tooltip, child: semantics);
      }
      return MouseRegion(
        cursor: SystemMouseCursors.forbidden,
        child: semantics,
      );
    }
    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (hovered) {
        if (_hovered != hovered) setState(() => _hovered = hovered);
      },
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onTap?.call();
            return null;
          },
        ),
      },
      child: Semantics(
        button: true,
        selected: widget.active,
        enabled: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: container,
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _FoxyTabItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.disabled) {
      _hovered = false;
      _focused = false;
    }
  }
}

class _FoxyTabState extends State<FoxyTab> with SingleTickerProviderStateMixin {
  int index = 0;
  List<GlobalKey> keys = [];
  List<double> width = [];
  late final AnimationController _indicatorController;
  late final ScrollController _scrollController;
  FoxyElasticSpan _indicatorSpan = const FoxyElasticSpan(
    fromLeft: 0,
    fromWidth: 0,
    toLeft: 0,
    toWidth: 0,
  );
  bool _indicatorReady = false;
  bool _measureScheduled = false;
  double _scrollOffset = 0;
  bool _canScrollLeft = false;
  bool _canScrollRight = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final tabStyle = FoxyTabStyle.maybeOf(context);
    final barBackground = tabStyle?.barBackgroundColor;
    final borderColor = colors.border;
    final fadeBase = barBackground ?? colors.background;

    final tabChildren = widget.tabs.indexed
        .map((entry) => _buildItem(entry.$1))
        .toList();

    final listView = Listener(
      onPointerSignal: _handlePointerSignal,
      child: NotificationListener<ScrollMetricsNotification>(
        onNotification: (_) {
          _scheduleMeasureTabWidths();
          return false;
        },
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: _scrollController,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: tabChildren,
          ),
        ),
      ),
    );

    final innerBar = Stack(
      children: [
        listView,
        Positioned.fill(
          child: IgnorePointer(
            child: ClipRect(
              key: const ValueKey('foxy-tab-indicator-clip'),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: AnimatedBuilder(
                  animation: _indicatorController,
                  builder: (context, _) {
                    if (index < 0) return const SizedBox.shrink();
                    final geometry = _indicatorSpan.at(
                      _indicatorController.value,
                    );
                    if (geometry.width <= 0) return const SizedBox.shrink();
                    return Transform.translate(
                      // The indicator lives in the Stack (viewport) coordinate
                      // space, so its offset subtracts the tab bar's scroll
                      // offset.
                      offset: Offset(geometry.left - _scrollOffset, 0),
                      child: _FoxyTabIndicator(width: geometry.width),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        if (_canScrollLeft)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 24,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [fadeBase, fadeBase.withValues(alpha: 0)],
                  ),
                ),
              ),
            ),
          ),
        if (_canScrollRight)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 24,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [fadeBase, fadeBase.withValues(alpha: 0)],
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    final tabBar = Container(
      height: 40,
      width: double.infinity,
      padding: tabStyle?.barPadding,
      decoration: BoxDecoration(
        color: barBackground,
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: innerBar,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final boundedHeight = constraints.hasBoundedHeight;
        final contentPadding = tabStyle?.contentPadding;
        Widget stack = FoxyLazyIndexedStack(
          index: index,
          children: widget.contents,
        );
        if (contentPadding != null) {
          stack = Padding(padding: contentPadding, child: stack);
        }

        return Column(
          mainAxisSize: boundedHeight ? MainAxisSize.max : MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            tabBar,
            if (boundedHeight) Expanded(child: stack) else stack,
          ],
        );
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scheduleMeasureTabWidths();
  }

  @override
  void didUpdateWidget(covariant FoxyTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previousIndex = index;
    if (widget.tabs.length != oldWidget.tabs.length) {
      _resetTabState();
    } else if (!_isValidEnabledIndex(index)) {
      index = _findFirstEnabledIndex();
      _syncIndicatorForFallback();
    }
    if (index != previousIndex && index >= 0) {
      final nextIndex = index;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || index != nextIndex) return;
        _ensureTabVisible(nextIndex);
        widget.onTabChanged?.call(nextIndex);
      });
    }
    _scheduleMeasureTabWidths();
  }

  @override
  void dispose() {
    _indicatorController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void handleTap(int targetIndex) {
    if (!_isValidEnabledIndex(targetIndex) || targetIndex == index) return;

    _ensureTabVisible(targetIndex);

    final current = _indicatorSpan.at(_indicatorController.value);
    final targetLeft = _offsetFor(targetIndex);
    final targetWidth = targetIndex < width.length ? width[targetIndex] : 0.0;
    final disableAnimations = FoxyTheme.disableAnimationsOf(context);
    setState(() {
      index = targetIndex;
      if (!disableAnimations && _indicatorReady && targetWidth > 0) {
        _indicatorSpan = FoxyElasticSpan(
          fromLeft: current.left,
          fromWidth: current.width,
          toLeft: targetLeft,
          toWidth: targetWidth,
        );
        _indicatorController.forward(from: 0);
      } else {
        _indicatorSpan = FoxyElasticSpan(
          fromLeft: targetLeft,
          fromWidth: targetWidth,
          toLeft: targetLeft,
          toWidth: targetWidth,
        );
        _indicatorController.stop();
        _indicatorController.value = 0;
      }
    });
    widget.onTabChanged?.call(targetIndex);
  }

  @override
  void initState() {
    super.initState();
    _indicatorController = AnimationController(
      vsync: this,
      duration: FoxyTheme.motionElastic,
    );
    _resetTabState();
    _scrollController = ScrollController()..addListener(_handleScroll);
    _scheduleMeasureTabWidths();
  }

  _FoxyTabItem _buildItem(int i) {
    final disabled = widget.disabledIndexes.contains(i);
    final tooltip = disabled
        ? (widget.disabledTooltips[i] ?? widget.disabledTooltip)
        : null;
    return _FoxyTabItem(
      key: keys[i],
      active: i == index,
      disabled: disabled,
      disabledTooltip: tooltip,
      onTap: disabled ? null : () => handleTap(i),
      child: widget.tabs[i],
    );
  }

  void _ensureTabVisible(int targetIndex) {
    if (targetIndex < 0 || targetIndex >= keys.length) return;
    final targetContext = keys[targetIndex].currentContext;
    if (targetContext == null) return;
    unawaited(
      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.5,
        duration: FoxyTheme.motionDuration(context, FoxyTheme.motionNormal),
        curve: FoxyTheme.motionCurve,
      ).then((_) {
        if (mounted) _scheduleMeasureTabWidths();
      }),
    );
  }

  int _findFirstEnabledIndex() {
    for (var i = 0; i < widget.tabs.length; i++) {
      if (!widget.disabledIndexes.contains(i)) return i;
    }
    return -1;
  }

  void _handlePointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!position.hasContentDimensions || position.maxScrollExtent <= 0) return;
    final delta = event.scrollDelta.dx != 0
        ? event.scrollDelta.dx
        : event.scrollDelta.dy;
    final target = (position.pixels + delta).clamp(
      0.0,
      position.maxScrollExtent,
    );
    if (target != position.pixels) {
      _scrollController.jumpTo(target);
    }
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final offset = position.pixels;
    final canLeft = position.hasContentDimensions && offset > 1;
    final canRight =
        position.hasContentDimensions && offset < position.maxScrollExtent - 1;
    if (offset != _scrollOffset ||
        canLeft != _canScrollLeft ||
        canRight != _canScrollRight) {
      setState(() {
        _scrollOffset = offset;
        _canScrollLeft = canLeft;
        _canScrollRight = canRight;
      });
    }
  }

  bool _isValidEnabledIndex(int candidate) {
    return candidate >= 0 &&
        candidate < widget.tabs.length &&
        !widget.disabledIndexes.contains(candidate);
  }

  double _offsetFor(int targetIndex) {
    if (targetIndex <= 0 || width.isEmpty) return 0;
    final end = targetIndex.clamp(0, width.length);
    if (end == 0) return 0;
    return width.sublist(0, end).reduce((a, b) => a + b);
  }

  void _resetTabState() {
    keys = widget.tabs.map((_) => GlobalKey()).toList();
    width = widget.tabs.map((_) => 0.0).toList();
    _indicatorController.stop();
    _indicatorReady = false;
    _indicatorSpan = const FoxyElasticSpan(
      fromLeft: 0,
      fromWidth: 0,
      toLeft: 0,
      toWidth: 0,
    );
    _indicatorController.value = 0;
    if (!_isValidEnabledIndex(index)) {
      index = _findFirstEnabledIndex();
    }
  }

  void _scheduleMeasureTabWidths() {
    if (_measureScheduled) return;
    _measureScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureScheduled = false;
      if (!mounted) return;
      var changed = false;
      for (var i = 0; i < keys.length; i++) {
        final key = keys[i];
        final itemContext = key.currentContext;
        if (itemContext == null) continue;
        final renderBox = itemContext.findRenderObject() as RenderBox?;
        final nextWidth = renderBox?.size.width ?? 0;
        if (width[i] != nextWidth) {
          width[i] = nextWidth;
          changed = true;
        }
      }
      if (_scrollController.hasClients &&
          _scrollController.position.hasContentDimensions) {
        final position = _scrollController.position;
        final nextOffset = position.pixels;
        final nextLeft = nextOffset > 1;
        final nextRight = nextOffset < position.maxScrollExtent - 1;
        if (_scrollOffset != nextOffset ||
            _canScrollLeft != nextLeft ||
            _canScrollRight != nextRight) {
          _scrollOffset = nextOffset;
          _canScrollLeft = nextLeft;
          _canScrollRight = nextRight;
          changed = true;
        }
      }
      if (!_indicatorController.isAnimating) {
        final currentLeft = index >= 0 ? _offsetFor(index) : 0.0;
        final currentWidth = index >= 0 && index < width.length
            ? width[index]
            : 0.0;
        final nextReady = index >= 0 && currentWidth > 0;
        if (_indicatorSpan.toLeft != currentLeft ||
            _indicatorSpan.toWidth != currentWidth ||
            _indicatorReady != nextReady) {
          _indicatorSpan = FoxyElasticSpan(
            fromLeft: currentLeft,
            fromWidth: currentWidth,
            toLeft: currentLeft,
            toWidth: currentWidth,
          );
          _indicatorReady = nextReady;
          _indicatorController.value = 0;
          changed = true;
        }
      }
      if (changed) {
        setState(() {});
      }
    });
  }

  void _syncIndicatorForFallback() {
    _indicatorController.stop();
    if (index < 0) {
      _indicatorReady = false;
      _indicatorSpan = const FoxyElasticSpan(
        fromLeft: 0,
        fromWidth: 0,
        toLeft: 0,
        toWidth: 0,
      );
      _indicatorController.value = 0;
      return;
    }
    final targetLeft = _offsetFor(index);
    final targetWidth = index < width.length ? width[index] : 0.0;
    _indicatorSpan = FoxyElasticSpan(
      fromLeft: targetLeft,
      fromWidth: targetWidth,
      toLeft: targetLeft,
      toWidth: targetWidth,
    );
    _indicatorReady = targetWidth > 0;
    _indicatorController.value = 0;
  }
}
