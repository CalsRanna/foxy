import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxy_ui/src/layout/foxy_lazy_indexed_stack.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

class FoxyTab extends StatefulWidget {
  final List<Widget> tabs;
  final List<Widget> contents;
  final Set<int> disabledIndexes;
  final ValueChanged<int>? onTabChanged;

  const FoxyTab({
    super.key,
    required this.tabs,
    required this.contents,
    this.disabledIndexes = const {},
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
  final void Function()? onTap;
  final Widget child;
  const _FoxyTabItem({
    super.key,
    this.active = false,
    this.disabled = false,
    this.onTap,
    required this.child,
  });

  @override
  State<_FoxyTabItem> createState() => _FoxyTabItemState();
}

class _FoxyTabItemState extends State<_FoxyTabItem> {
  var _hovered = false;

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
        : _hovered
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
      child: DefaultTextStyle.merge(style: textStyle, child: widget.child),
    );
    if (widget.disabled) {
      return container;
    }
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: container,
      ),
    );
  }
}

class _FoxyTabState extends State<FoxyTab>
    with SingleTickerProviderStateMixin {
  // Leading edge reaches the target first, trailing edge follows later so the
  // indicator stretches across the travel span then contracts to target width.
  static const _indicatorLeadInterval = Interval(
    0,
    0.55,
    curve: FoxyTheme.motionCurve,
  );
  static const _indicatorTrailInterval = Interval(
    0.3,
    1,
    curve: FoxyTheme.motionCurve,
  );

  int index = 0;
  List<GlobalKey> keys = [];
  List<double> width = [];
  late final AnimationController _indicatorController;
  late final ScrollController _scrollController;
  double _indicatorFromLeft = 0;
  double _indicatorFromWidth = 0;
  double _indicatorToLeft = 0;
  double _indicatorToWidth = 0;
  bool _indicatorReady = false;
  double _scrollOffset = 0;
  bool _canScrollLeft = false;
  bool _canScrollRight = false;

  double _lerp(double from, double to, double t) => from + (to - from) * t;

  ({double left, double width}) _indicatorGeometry(double t) {
    final fromRight = _indicatorFromLeft + _indicatorFromWidth;
    final toRight = _indicatorToLeft + _indicatorToWidth;
    final lead = _indicatorLeadInterval.transform(t);
    final trail = _indicatorTrailInterval.transform(t);
    final double left;
    final double right;
    if (_indicatorToLeft >= _indicatorFromLeft) {
      left = _lerp(_indicatorFromLeft, _indicatorToLeft, trail);
      right = _lerp(fromRight, toRight, lead);
    } else {
      left = _lerp(_indicatorFromLeft, _indicatorToLeft, lead);
      right = _lerp(fromRight, toRight, trail);
    }
    return (left: left, width: right > left ? right - left : 0);
  }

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
      child: ListView(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        controller: _scrollController,
        children: tabChildren,
      ),
    );

    final innerBar = Stack(
      children: [
        listView,
        Positioned(
          bottom: 0,
          left: 0,
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _indicatorController,
              builder: (context, _) {
                final geometry = _indicatorGeometry(
                  _indicatorController.value,
                );
                return Transform.translate(
                  // The indicator lives in the Stack (viewport) coordinate
                  // space, so its offset subtracts the tab bar's scroll offset.
                  offset: Offset(geometry.left - _scrollOffset, 0),
                  child: _FoxyTabIndicator(width: geometry.width),
                );
              },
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
  void didUpdateWidget(covariant FoxyTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tabs.length == oldWidget.tabs.length) return;
    _resetTabState();
    _scheduleMeasureTabWidths();
  }

  @override
  void dispose() {
    _indicatorController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void handleTap(int targetIndex) {
    if (targetIndex == index) return;

    final targetContext = keys[targetIndex].currentContext;
    if (targetContext != null) {
      unawaited(
        Scrollable.ensureVisible(
          targetContext,
          alignment: 0.5,
          duration: FoxyTheme.motionNormal,
          curve: FoxyTheme.motionCurve,
        ).then((_) {
          if (mounted) _scheduleMeasureTabWidths();
        }),
      );
    }

    final current = _indicatorGeometry(_indicatorController.value);
    final targetLeft = _offsetFor(targetIndex);
    final targetWidth = targetIndex < width.length ? width[targetIndex] : 0.0;
    setState(() {
      index = targetIndex;
      if (_indicatorReady && targetWidth > 0) {
        _indicatorFromLeft = current.left;
        _indicatorFromWidth = current.width;
        _indicatorToLeft = targetLeft;
        _indicatorToWidth = targetWidth;
        _indicatorController.forward(from: 0);
      } else {
        _indicatorFromLeft = _indicatorToLeft = targetLeft;
        _indicatorFromWidth = _indicatorToWidth = targetWidth;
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
    return _FoxyTabItem(
      key: keys[i],
      active: i == index,
      disabled: disabled,
      onTap: disabled ? null : () => handleTap(i),
      child: widget.tabs[i],
    );
  }

  double _offsetFor(int targetIndex) {
    return switch (targetIndex) {
      0 => 0,
      _ => width.sublist(0, targetIndex).reduce((a, b) => a + b),
    };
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

  void _resetTabState() {
    keys = widget.tabs.map((_) => GlobalKey()).toList();
    width = widget.tabs.map((_) => 0.0).toList();
    _indicatorController.stop();
    _indicatorReady = false;
    _indicatorFromLeft = 0;
    _indicatorFromWidth = 0;
    _indicatorToLeft = 0;
    _indicatorToWidth = 0;
    if (index >= widget.tabs.length) {
      index = widget.tabs.isEmpty ? 0 : widget.tabs.length - 1;
    }
  }

  void _scheduleMeasureTabWidths() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      for (var i = 0; i < keys.length; i++) {
        final key = keys[i];
        final itemContext = key.currentContext;
        if (itemContext == null) continue;
        final renderBox = itemContext.findRenderObject() as RenderBox?;
        width[i] = renderBox?.size.width ?? 0;
      }
      if (_scrollController.hasClients &&
          _scrollController.position.hasContentDimensions) {
        final position = _scrollController.position;
        _canScrollLeft = position.pixels > 1;
        _canScrollRight = position.pixels < position.maxScrollExtent - 1;
      }
      if (!_indicatorController.isAnimating) {
        final currentLeft = _offsetFor(index);
        final currentWidth = index < width.length ? width[index] : 0.0;
        _indicatorFromLeft = _indicatorToLeft = currentLeft;
        _indicatorFromWidth = _indicatorToWidth = currentWidth;
        _indicatorReady = currentWidth > 0;
        _indicatorController.value = 0;
      }
      setState(() {});
    });
  }
}
