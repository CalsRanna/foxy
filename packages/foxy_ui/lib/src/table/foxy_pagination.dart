import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy_ui/src/foxy_ui_defaults.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

class FoxyPagination extends StatelessWidget {
  static const defaultPageSize = 50;

  final int page;
  final int pageSize;
  final int total;
  final bool compact;
  final void Function(int)? onChange;

  const FoxyPagination({
    super.key,
    this.page = 1,
    this.pageSize = defaultPageSize,
    required this.total,
    this.compact = false,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final labels = FoxyUiLabels.maybeOf(context);
    // Ensure count is at least 1.
    final count = max(1, (total / pageSize).ceil());
    final canGoLeft = page > 1;
    final canGoRight = page < count;
    final left = _FoxyPaginationTile(
      disabled: !canGoLeft,
      semanticLabel:
          labels?.previous ?? FoxyUiDefaults.commonPaginationPrevious,
      onClick: canGoLeft ? () => change(-1, count) : null,
      child: const Icon(HugeIcons.strokeRoundedArrowLeft01),
    );
    final right = _FoxyPaginationTile(
      disabled: !canGoRight,
      semanticLabel: labels?.next ?? FoxyUiDefaults.commonPaginationNext,
      onClick: canGoRight ? () => change(1, count) : null,
      child: const Icon(HugeIcons.strokeRoundedArrowRight01),
    );

    final mutedColor = FoxyTheme.colorsOf(context).mutedForeground;

    if (compact) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingXs,
        children: [
          left,
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingXs,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: FoxyTheme.spacingXs,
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
                    fontSize: FoxyTheme.fontSizeSmall,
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
          semanticLabel: labels?.back ?? FoxyUiDefaults.commonPaginationBack,
          onClick: () => change(-3, count),
          child: const Icon(HugeIcons.strokeRoundedMoreHorizontal),
        );
        tiles.insert(0, less);
      }
      if (upper < count - 1) {
        final more = _FoxyPaginationTile(
          semanticLabel:
              labels?.forward ?? FoxyUiDefaults.commonPaginationForward,
          onClick: () => change(3, count),
          child: const Icon(HugeIcons.strokeRoundedMoreHorizontal),
        );
        tiles.add(more);
      }
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingXs,
        children: [
          if (total > 0)
            Padding(
              padding: const EdgeInsets.only(right: FoxyTheme.spacingXs),
              child: Text(
                labels?.results(total) ??
                    FoxyUiDefaults.commonResults.replaceAll(
                      '{count:int}',
                      total.toString(),
                    ),
                style: TextStyle(
                  color: mutedColor,
                  fontSize: FoxyTheme.fontSizeSmall,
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
              padding: const EdgeInsets.only(left: FoxyTheme.spacingXs),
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
    if (index == page) return;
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
    final colors = FoxyTheme.colorsOf(context);
    final foreground = colors.foreground;
    final borderColor = colors.input;
    final primary = colors.primary;
    final background = colors.card;

    return ListenableBuilder(
      listenable: _focusNode,
      builder: (_, child) => Container(
        width: 44,
        height: 30,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingXs),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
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
            fontSize: FoxyTheme.fontSizeSmall,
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
    final colors = FoxyTheme.colorsOf(context);
    final labels = FoxyUiLabels.maybeOf(context);
    final muted = colors.mutedForeground;
    final foreground = colors.foreground;
    final borderColor = colors.input;
    final primary = colors.primary;
    final background = colors.card;

    final labelStyle = TextStyle(
      color: muted,
      fontSize: FoxyTheme.fontSizeSmall,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingXs,
      children: [
        Text(
          labels?.jump ?? FoxyUiDefaults.commonPaginationJump,
          style: labelStyle,
        ),
        ListenableBuilder(
          listenable: _focusNode,
          builder: (_, child) => Container(
            width: 44,
            height: 30,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingXs,
            ),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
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
                fontSize: FoxyTheme.fontSizeSmall,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
              decoration: const InputDecoration.collapsed(hintText: ''),
              onSubmitted: _submit,
            ),
          ),
        ),
        Text(
          labels?.page ?? FoxyUiDefaults.commonPaginationPage,
          style: labelStyle,
        ),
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
  final String? semanticLabel;
  final void Function()? onClick;
  final Widget child;
  const _FoxyPaginationTile({
    this.active = false,
    this.disabled = false,
    this.semanticLabel,
    this.onClick,
    required this.child,
  });

  @override
  State<_FoxyPaginationTile> createState() => _FoxyPaginationTileState();
}

class _FoxyPaginationTileState extends State<_FoxyPaginationTile> {
  bool hovered = false;
  bool focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final primary = colors.primary;
    final hoverBg = colors.accent;
    final disabledColor = colors.mutedForeground.withValues(
      alpha: FoxyTheme.alphaMuted,
    );

    final isDisabled = widget.disabled;
    final color = isDisabled
        ? disabledColor
        : (widget.active || hovered || focused)
        ? primary
        : colors.foreground;

    var iconTheme = IconTheme.merge(
      data: IconThemeData(color: color, size: FoxyTheme.iconSizeSm),
      child: widget.child,
    );
    var merge = DefaultTextStyle.merge(
      style: TextStyle(
        color: color,
        fontSize: FoxyTheme.fontSizeSmall,
        fontWeight: FoxyTheme.fontWeightMedium,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      textAlign: TextAlign.center,
      child: iconTheme,
    );
    final backgroundColor = widget.active
        ? primary.withValues(alpha: FoxyTheme.alphaSubtle)
        : (!isDisabled && hovered)
        ? hoverBg
        : null;
    var boxDecoration = BoxDecoration(
      border: Border.all(
        color: (!isDisabled && focused) ? colors.ring : FoxyTheme.transparent,
      ),
      borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
      color: backgroundColor,
    );
    var container = Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(minWidth: 30),
      decoration: boxDecoration,
      height: 30,
      margin: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
      padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingXs),
      child: merge,
    );
    var gestureDetector = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isDisabled ? null : handleTap,
      child: container,
    );
    return Semantics(
      button: true,
      selected: widget.active,
      enabled: !isDisabled,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: !isDisabled,
        mouseCursor: isDisabled
            ? SystemMouseCursors.forbidden
            : SystemMouseCursors.click,
        onShowHoverHighlight: (value) {
          if (hovered != value) {
            setState(() => hovered = value);
          }
        },
        onShowFocusHighlight: (value) {
          if (focused != value) {
            setState(() => focused = value);
          }
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              handleTap();
              return null;
            },
          ),
        },
        child: gestureDetector,
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _FoxyPaginationTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.disabled && !oldWidget.disabled && (hovered || focused)) {
      hovered = false;
      focused = false;
    }
  }

  void handleTap() {
    if (widget.disabled) return;
    widget.onClick?.call();
  }
}
