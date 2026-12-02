import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy_widget/src/token/foxy_font_size.dart';
import 'package:foxy_widget/src/token/foxy_radius.dart';
import 'package:foxy_widget/src/token/foxy_spacing.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyPagination extends StatelessWidget {
  final int page;
  final int pageSize;
  final int total;
  final bool compact;
  final void Function(int)? onChange;

  const FoxyPagination({
    super.key,
    this.page = 1,
    this.pageSize = 50,
    required this.total,
    this.compact = false,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    // Ensure count is at least 1.
    final count = max(1, (total / pageSize).ceil());
    final canGoLeft = page > 1;
    final canGoRight = page < count;
    final left = _FoxyPaginationTile(
      disabled: !canGoLeft,
      onClick: canGoLeft ? () => change(-1, count) : null,
      child: const Icon(LucideIcons.chevronLeft),
    );
    final right = _FoxyPaginationTile(
      disabled: !canGoRight,
      onClick: canGoRight ? () => change(1, count) : null,
      child: const Icon(LucideIcons.chevronRight),
    );

    final mutedColor =
        ShadTheme.maybeOf(context)?.colorScheme.mutedForeground ??
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);

    if (compact) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          left,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: FoxySpacing.xs,
              children: [
                _FoxyCompactPageInput(
                  page: page,
                  pageCount: count,
                  onJump: handleClick,
                ),
                Text(
                  '/ $count',
                  style: TextStyle(
                    color: mutedColor,
                    fontSize: FoxyFontSize.small,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
          right,
        ],
      );
    }

    final first = _FoxyPaginationTile(
      active: page == 1,
      onClick: () => handleClick(1),
      child: const Text('1'),
    );

    // Only show last when count > 1, avoiding a duplicate "1".
    final showLast = count > 1;
    final last = showLast
        ? _FoxyPaginationTile(
            active: page == count,
            onClick: () => handleClick(count),
            child: Text('$count'),
          )
        : null;

    final tiles = <_FoxyPaginationTile>[];
    // Middle page numbers only needed when count > 2.
    if (count > 2) {
      var lower = max(2, page - 1);
      var upper = min(count - 1, page + 1);
      if (count <= 7) {
        lower = 2;
        upper = count - 1;
      } else {
        if (page <= 2) upper = min(count - 1, 3);
        if (page >= count - 1) lower = max(2, count - 2);
        // Never replace a single page with an ellipsis.
        if (lower == 3) lower = 2;
        if (upper == count - 2) upper = count - 1;
      }
      for (var i = lower; i <= upper; i++) {
        tiles.add(
          _FoxyPaginationTile(
            active: page == i,
            onClick: () => handleClick(i),
            child: Text('$i'),
          ),
        );
      }
      if (lower > 2) {
        final less = _FoxyPaginationTile(
          onClick: () => change(-3, count),
          child: const Icon(LucideIcons.ellipsis),
        );
        tiles.insert(0, less);
      }
      if (upper < count - 1) {
        final more = _FoxyPaginationTile(
          onClick: () => change(3, count),
          child: const Icon(LucideIcons.ellipsis),
        );
        tiles.add(more);
      }
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (total > 0)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                '共 $total 条',
                style: TextStyle(
                  color: mutedColor,
                  fontSize: FoxyFontSize.small,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          left,
          first,
          ...tiles,
          ?last,
          right,
          if (count > 5)
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: _FoxyPaginationJumper(
                pageCount: count,
                onJump: handleClick,
              ),
            ),
        ],
      ),
    );
  }

  void change(int step, int count) {
    onChange?.call((page + step).clamp(1, count));
  }

  void handleClick(int index) {
    onChange?.call(index);
  }
}

class _FoxyCompactPageInput extends StatefulWidget {
  final int page;
  final int pageCount;
  final ValueChanged<int> onJump;

  const _FoxyCompactPageInput({
    required this.page,
    required this.pageCount,
    required this.onJump,
  });

  @override
  State<_FoxyCompactPageInput> createState() => _FoxyCompactPageInputState();
}

class _FoxyCompactPageInputState extends State<_FoxyCompactPageInput> {
  late final _controller = TextEditingController(text: '${widget.page}');
  final _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final shadColors = ShadTheme.maybeOf(context)?.colorScheme;
    final materialColors = Theme.of(context).colorScheme;
    final foreground = shadColors?.foreground ?? materialColors.onSurface;
    final borderColor =
        shadColors?.input ?? materialColors.outline.withValues(alpha: 0.35);
    final primary = shadColors?.primary ?? materialColors.primary;
    final background = shadColors?.card ?? materialColors.surface;

    return ListenableBuilder(
      listenable: _focusNode,
      builder: (_, child) => Container(
        width: 44,
        height: 30,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(FoxyRadius.sm),
          border: Border.all(
            color: _focusNode.hasFocus ? primary : borderColor,
          ),
        ),
        child: child,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: TextField(
          controller: _controller,
          focusNode: _focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          textInputAction: TextInputAction.go,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: TextStyle(
            color: foreground,
            fontSize: FoxyFontSize.small,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          decoration: const InputDecoration.collapsed(hintText: ''),
          onSubmitted: _submit,
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _FoxyCompactPageInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.page != widget.page) {
      _syncText('${widget.page}');
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _syncText('${widget.page}');
    }
  }

  void _submit(String raw) {
    final parsed = int.tryParse(raw.trim());
    if (parsed == null) {
      _syncText('${widget.page}');
      return;
    }
    final target = parsed.clamp(1, widget.pageCount);
    _syncText('$target');
    widget.onJump(target);
  }

  void _syncText(String text) {
    if (_controller.text == text) return;
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _FoxyPaginationJumper extends StatefulWidget {
  final int pageCount;
  final ValueChanged<int> onJump;

  const _FoxyPaginationJumper({required this.pageCount, required this.onJump});

  @override
  State<_FoxyPaginationJumper> createState() => _FoxyPaginationJumperState();
}

class _FoxyPaginationJumperState extends State<_FoxyPaginationJumper> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final shadColors = ShadTheme.maybeOf(context)?.colorScheme;
    final materialColors = Theme.of(context).colorScheme;
    final muted =
        shadColors?.mutedForeground ??
        materialColors.onSurface.withValues(alpha: 0.6);
    final foreground = shadColors?.foreground ?? materialColors.onSurface;
    final borderColor =
        shadColors?.input ?? materialColors.outline.withValues(alpha: 0.35);
    final primary = shadColors?.primary ?? materialColors.primary;
    final background = shadColors?.card ?? materialColors.surface;

    final labelStyle = TextStyle(color: muted, fontSize: FoxyFontSize.small);

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxySpacing.xs,
      children: [
        Text('跳至', style: labelStyle),
        ListenableBuilder(
          listenable: _focusNode,
          builder: (_, child) => Container(
            width: 44,
            height: 30,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(FoxyRadius.sm),
              border: Border.all(
                color: _focusNode.hasFocus ? primary : borderColor,
              ),
            ),
            child: child,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              textInputAction: TextInputAction.go,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: TextStyle(
                color: foreground,
                fontSize: FoxyFontSize.small,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
              decoration: const InputDecoration.collapsed(hintText: ''),
              onSubmitted: _submit,
            ),
          ),
        ),
        Text('页', style: labelStyle),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit(String raw) {
    final parsed = int.tryParse(raw.trim());
    _controller.clear();
    if (parsed == null) return;
    widget.onJump(parsed.clamp(1, widget.pageCount));
  }
}

class _FoxyPaginationTile extends StatefulWidget {
  final bool active;
  final bool disabled;
  final void Function()? onClick;
  final Widget child;
  const _FoxyPaginationTile({
    this.active = false,
    this.disabled = false,
    this.onClick,
    required this.child,
  });

  @override
  State<_FoxyPaginationTile> createState() => _FoxyPaginationTileState();
}

class _FoxyPaginationTileState extends State<_FoxyPaginationTile> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    final shadColors = ShadTheme.maybeOf(context)?.colorScheme;
    final materialColors = Theme.of(context).colorScheme;
    final primary = shadColors?.primary ?? materialColors.primary;
    final hoverBg = shadColors?.accent ?? materialColors.surfaceContainer;
    final disabledColor =
        shadColors?.mutedForeground.withValues(alpha: 0.4) ??
        materialColors.onSurface.withValues(alpha: 0.38);

    final isDisabled = widget.disabled;
    final color = isDisabled
        ? disabledColor
        : (widget.active || hovered)
        ? primary
        : shadColors?.foreground;

    var iconTheme = IconTheme.merge(
      data: IconThemeData(color: color, size: 14),
      child: widget.child,
    );
    var merge = DefaultTextStyle.merge(
      style: TextStyle(
        color: color,
        fontSize: FoxyFontSize.small,
        fontWeight: widget.active ? FontWeight.w600 : FontWeight.w500,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      textAlign: TextAlign.center,
      child: iconTheme,
    );
    final backgroundColor = widget.active
        ? primary.withValues(alpha: 0.08)
        : (!isDisabled && hovered)
        ? hoverBg
        : null;
    var boxDecoration = BoxDecoration(
      border: Border.all(
        color: widget.active
            ? primary.withValues(alpha: 0.6)
            : Colors.transparent,
      ),
      borderRadius: BorderRadius.circular(FoxyRadius.sm),
      color: backgroundColor,
    );
    var container = Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(minWidth: 30),
      decoration: boxDecoration,
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: merge,
    );
    var gestureDetector = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isDisabled ? null : handleTap,
      child: container,
    );
    return MouseRegion(
      cursor: isDisabled ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onEnter: isDisabled ? null : handleEnter,
      onExit: isDisabled ? null : handleExit,
      child: gestureDetector,
    );
  }

  void handleEnter(PointerEnterEvent event) {
    setState(() {
      hovered = true;
    });
  }

  void handleExit(PointerExitEvent event) {
    setState(() {
      hovered = false;
    });
  }

  void handleTap() {
    widget.onClick?.call();
  }
}
