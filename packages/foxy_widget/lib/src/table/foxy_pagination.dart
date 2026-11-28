import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyPagination extends StatelessWidget {
  final int page;
  final int pageSize;
  final int total;
  final void Function(int)? onChange;
  const FoxyPagination({
    super.key,
    this.page = 1,
    this.pageSize = 50,
    required this.total,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    // Ensure count is at least 1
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
    final first = _FoxyPaginationTile(
      active: page == 1,
      onClick: () => handleClick(1),
      child: const Text('1'),
    );

    // Only show last when count > 1, avoiding a duplicate "1"
    final showLast = count > 1;
    final last = showLast
        ? _FoxyPaginationTile(
            active: page == count,
            onClick: () => handleClick(count),
            child: Text('$count'),
          )
        : null;

    List<_FoxyPaginationTile> tiles = [];
    // Middle page numbers only needed when count > 2
    if (count > 2) {
      final lower = max(2, page - 2);
      final upper = min(page + 2, count - 1);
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
          child: const Text('...'),
        );
        tiles.insert(0, less);
      }
      if (upper < count - 2) {
        final more = _FoxyPaginationTile(
          onClick: () => change(3, count),
          child: const Text('...'),
        );
        tiles.add(more);
      }
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [left, first, ...tiles, ?last, right],
    );
  }

  void change(int step, int count) {
    onChange?.call((page + step).clamp(1, count));
  }

  void handleClick(int index) {
    onChange?.call(index);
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
      data: IconThemeData(color: color, size: 15),
      child: widget.child,
    );
    var merge = DefaultTextStyle.merge(
      style: TextStyle(
        color: color,
        fontSize: 12,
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
      borderRadius: BorderRadius.circular(6),
      color: backgroundColor,
    );
    var container = Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(minWidth: 32),
      decoration: boxDecoration,
      height: 32,
      margin: EdgeInsets.all(4),
      padding: const EdgeInsets.symmetric(horizontal: 3),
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
