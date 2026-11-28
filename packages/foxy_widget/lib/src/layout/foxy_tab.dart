import 'package:flutter/material.dart';
import 'package:foxy_widget/src/layout/foxy_lazy_indexed_stack.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyTab extends StatefulWidget {
  final List<Widget> tabs;
  final List<Widget> contents;
  final Set<int> disabledIndexes;
  const FoxyTab({
    super.key,
    required this.tabs,
    required this.contents,
    this.disabledIndexes = const {},
  });

  @override
  State<FoxyTab> createState() => _FoxyTabState();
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
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      height: 2,
      width: width,
      decoration: BoxDecoration(
        color: primary,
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
      fontSize: 13,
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
  double _opacity = 1.0;
  bool _isAnimating = false;
  late final ScrollController _scrollController;
  double _scrollOffset = 0;

  @override
  Widget build(BuildContext context) {
    final borderColor =
        ShadTheme.maybeOf(context)?.colorScheme.border ??
        Theme.of(context).colorScheme.outline.withValues(alpha: 0.2);
    var boxDecoration = BoxDecoration(
      border: Border(bottom: BorderSide(color: borderColor)),
    );
    final children = List.generate(widget.tabs.length, _buildItem);
    var listView = ListView(
      padding: EdgeInsets.zero,
      scrollDirection: Axis.horizontal,
      controller: _scrollController,
      children: children,
    );
    var container = Container(
      decoration: boxDecoration,
      height: 40,
      width: double.infinity,
      child: listView,
    );
    var animatedPositioned = AnimatedPositioned(
      bottom: 0,
      duration: Duration(milliseconds: 300),
      // The indicator lives in the Stack (viewport) coordinate space, so its
      // offset must subtract the tab bar's scroll offset to stay aligned.
      left: _getOffset() - _scrollOffset,
      child: _FoxyTabIndicator(width: width[index]),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(children: [container, animatedPositioned]),
        AnimatedOpacity(
          opacity: _opacity,
          duration: Duration(milliseconds: 150),
          child: FoxyLazyIndexedStack(index: index, children: widget.contents),
        ),
      ],
    );
  }

  @override
  void didUpdateWidget(covariant FoxyTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    // All current call sites use a const tab list with dynamic
    // disabledIndexes, so this only matters for a hypothetical dynamic tab
    // list — without a rebuild the keys/width arrays would go stale and
    // index out of range.
    if (widget.tabs.length == oldWidget.tabs.length) return;
    _resetTabState();
    _scheduleMeasureTabWidths();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> handleTap(int targetIndex) async {
    if (_isAnimating || targetIndex == index) return;

    _isAnimating = true;

    // 0. If the target tab is outside the tab bar's viewport, scroll it into
    //    view first; the scroll duration matches the fade below.
    final targetContext = keys[targetIndex].currentContext;
    if (targetContext != null) {
      await Scrollable.ensureVisible(
        targetContext,
        alignment: 0.5,
        duration: const Duration(milliseconds: 150),
      );
    }

    // 1. Fade out
    setState(() => _opacity = 0.0);
    await Future.delayed(Duration(milliseconds: 150));
    if (!mounted) return;

    // 2. Switch tab
    setState(() => index = targetIndex);

    // 3. Fade in
    setState(() => _opacity = 1.0);
    await Future.delayed(Duration(milliseconds: 150));
    if (!mounted) return;

    _isAnimating = false;
  }

  @override
  void initState() {
    super.initState();
    _resetTabState();
    _scrollController = ScrollController()
      ..addListener(() {
        // Sync the scroll offset so the indicator follows the tab bar.
        final offset = _scrollController.offset;
        if (offset != _scrollOffset) {
          setState(() => _scrollOffset = offset);
        }
      });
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

  void _resetTabState() {
    keys = widget.tabs.map((e) => GlobalKey()).toList();
    width = List.generate(widget.tabs.length, (index) => 0.0);
    if (index >= widget.tabs.length) {
      index = widget.tabs.isEmpty ? 0 : widget.tabs.length - 1;
    }
  }

  void _scheduleMeasureTabWidths() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // The widget may already be removed before the first frame renders
      // (e.g. a quick pop from the detail page); setState after dispose
      // throws an assertion in debug mode.
      if (!mounted) return;
      for (var i = 0; i < keys.length; i++) {
        final key = keys[i];
        final context = key.currentContext;
        if (context == null) continue;
        // In narrow windows, tabs outside the horizontal ListView viewport
        // are never built and currentContext is null; a hard cast would
        // throw TypeError.
        final renderBox = context.findRenderObject() as RenderBox?;
        width[i] = renderBox?.size.width ?? 0;
      }
      setState(() {});
    });
  }
}
