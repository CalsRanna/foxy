import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxy_widget/src/layout/foxy_lazy_indexed_stack.dart';
import 'package:foxy_widget/src/token/foxy_font_size.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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
    final primary =
        ShadTheme.maybeOf(context)?.colorScheme.primary ??
        Theme.of(context).colorScheme.primary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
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
    final shadColors = ShadTheme.maybeOf(context)?.colorScheme;
    final materialColors = Theme.of(context).colorScheme;
    final primary = shadColors?.primary ?? materialColors.primary;
    final foreground = shadColors?.foreground ?? materialColors.onSurface;
    final mutedForeground =
        shadColors?.mutedForeground ??
        materialColors.onSurface.withValues(alpha: 0.65);
    final disabledColor =
        shadColors?.mutedForeground.withValues(alpha: 0.4) ??
        materialColors.outline.withValues(alpha: 0.5);

    final color = widget.disabled
        ? disabledColor
        : widget.active
        ? primary
        : _hovered
        ? foreground
        : mutedForeground;

    final textStyle = TextStyle(
      color: color,
      fontSize: FoxyFontSize.body,
      fontWeight: widget.active ? FontWeight.w600 : FontWeight.w500,
    );
    final container = Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 12),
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

class _FoxyTabState extends State<FoxyTab> {
  int index = 0;
  List<GlobalKey> keys = [];
  List<double> width = [];
  late final ScrollController _scrollController;
  double _scrollOffset = 0;
  bool _canScrollLeft = false;
  bool _canScrollRight = false;

  @override
  Widget build(BuildContext context) {
    final shadColors = ShadTheme.maybeOf(context)?.colorScheme;
    final tabStyle = FoxyTabStyle.maybeOf(context);
    final barBackground = tabStyle?.barBackgroundColor;
    final borderColor =
        shadColors?.border ??
        Theme.of(context).colorScheme.outline.withValues(alpha: 0.2);
    final fadeBase =
        barBackground ??
        shadColors?.background ??
        Theme.of(context).scaffoldBackgroundColor;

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
        AnimatedPositioned(
          bottom: 0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          // The indicator lives in the Stack (viewport) coordinate space,
          // so its offset subtracts the tab bar's scroll offset.
          left: _getOffset() - _scrollOffset,
          child: _FoxyTabIndicator(width: width[index]),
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
    _scrollController.dispose();
    super.dispose();
  }

  void handleTap(int targetIndex) {
    if (targetIndex == index) return;

    final targetContext = keys[targetIndex].currentContext;
    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.5,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
      );
    }

    setState(() => index = targetIndex);
    widget.onTabChanged?.call(targetIndex);
  }

  @override
  void initState() {
    super.initState();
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

  double _getOffset() {
    return switch (index) {
      0 => 0,
      _ => width.sublist(0, index).reduce((a, b) => a + b),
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
      setState(() {});
    });
  }
}
