import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Single-choice segmented control with a recessed track and elevated active
/// segment.
class FoxySegmentedControl<T> extends StatefulWidget {
  final List<FoxySegmentedOption<T>> options;
  final T value;
  final ValueChanged<T> onChanged;
  final bool enabled;

  const FoxySegmentedControl({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  State<FoxySegmentedControl<T>> createState() =>
      _FoxySegmentedControlState<T>();
}

/// Option entry displayed by [FoxySegmentedControl].
class FoxySegmentedOption<T> {
  final T value;
  final String label;

  const FoxySegmentedOption({required this.value, required this.label});
}

class _FoxySegmentedControlState<T> extends State<FoxySegmentedControl<T>>
    with SingleTickerProviderStateMixin {
  List<GlobalKey> _keys = [];
  List<double> _widths = [];
  late final AnimationController _indicatorController;
  double _indicatorFromLeft = 0;
  double _indicatorFromWidth = 0;
  double _indicatorToLeft = 0;
  double _indicatorToWidth = 0;
  int _selectedIndex = -1;
  int _indicatorTargetIndex = -1;
  bool _indicatorReady = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return MouseRegion(
      cursor: widget.enabled ? MouseCursor.defer : SystemMouseCursors.forbidden,
      child: Opacity(
        opacity: widget.enabled ? 1 : FoxyTheme.alphaMuted,
        child: Container(
          // 3px track inset pairs with 28px item height + 2px border to match
          // buttonSizeLg (36px).
          // ignore: foxy_lint/use_foxy_padding
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: colors.muted,
            borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
            border: Border.all(color: colors.border),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _indicatorController,
                    builder: (context, _) {
                      final geometry = _currentIndicatorGeometry();
                      if (geometry.width <= 0) return const SizedBox.shrink();
                      return Transform.translate(
                        offset: Offset(geometry.left, 0),
                        child: Container(
                          key: const ValueKey('foxy-segmented-indicator'),
                          width: geometry.width,
                          height: FoxyTheme.buttonSizeSm,
                          decoration: BoxDecoration(
                            color: colors.card,
                            borderRadius: BorderRadius.circular(
                              FoxyTheme.radiusSm,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: FoxyTheme.spacingXs,
                children: widget.options.indexed
                    .map(
                      (entry) => _FoxySegmentedItem(
                        key: _keys[entry.$1],
                        label: entry.$2.label,
                        selected: entry.$2.value == widget.value,
                        enabled: widget.enabled,
                        onTap: () => _handleOptionTap(entry.$1),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scheduleMeasure();
  }

  @override
  void didUpdateWidget(covariant FoxySegmentedControl<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    final optionsChanged =
        widget.options.length != oldWidget.options.length ||
        widget.options.indexed.any(
          (entry) => entry.$2.label != oldWidget.options[entry.$1].label,
        );
    if (optionsChanged) {
      _keys = List.generate(widget.options.length, (_) => GlobalKey());
      _widths = List.filled(widget.options.length, 0);
      _indicatorController.stop();
      _indicatorReady = false;
      _selectedIndex = _indexOfValue();
      _indicatorTargetIndex = _selectedIndex;
      _indicatorFromLeft = 0;
      _indicatorFromWidth = 0;
      _indicatorToLeft = 0;
      _indicatorToWidth = 0;
      _scheduleMeasure();
      return;
    }
    if (widget.value != oldWidget.value) {
      final next = _indexOfValue();
      _selectedIndex = next;
      if (next != _indicatorTargetIndex) {
        _startAnimation(next);
      }
    }
  }

  @override
  void dispose() {
    _indicatorController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _indicatorController = AnimationController(
      vsync: this,
      duration: FoxyTheme.motionNormal,
    );
    _keys = List.generate(widget.options.length, (_) => GlobalKey());
    _widths = List.filled(widget.options.length, 0);
    _selectedIndex = _indexOfValue();
    _indicatorTargetIndex = _selectedIndex;
    _scheduleMeasure();
  }

  ({double left, double width}) _currentIndicatorGeometry() {
    final progress = FoxyTheme.motionCurve.transform(
      _indicatorController.value,
    );
    return (
      left:
          _indicatorFromLeft +
          (_indicatorToLeft - _indicatorFromLeft) * progress,
      width:
          _indicatorFromWidth +
          (_indicatorToWidth - _indicatorFromWidth) * progress,
    );
  }

  void _handleOptionTap(int index) {
    if (!widget.enabled) return;
    final option = widget.options[index];
    widget.onChanged(option.value);
  }

  int _indexOfValue() =>
      widget.options.indexWhere((option) => option.value == widget.value);

  double _offsetFor(int targetIndex) {
    var offset = 0.0;
    for (var i = 0; i < targetIndex && i < _widths.length; i++) {
      offset += _widths[i] + FoxyTheme.spacingXs;
    }
    return offset;
  }

  void _scheduleMeasure() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final measured = List<double>.filled(_keys.length, 0);
      for (var i = 0; i < _keys.length; i++) {
        final itemContext = _keys[i].currentContext;
        if (itemContext == null) continue;
        final renderBox = itemContext.findRenderObject() as RenderBox?;
        measured[i] = renderBox?.size.width ?? 0;
      }
      _widths = measured;
      if (!_indicatorController.isAnimating) {
        final currentLeft = _offsetFor(_selectedIndex);
        final currentWidth = _widthAt(_selectedIndex);
        _indicatorFromLeft = _indicatorToLeft = currentLeft;
        _indicatorFromWidth = _indicatorToWidth = currentWidth;
        _indicatorReady = currentWidth > 0;
        _indicatorController.value = 0;
      }
      setState(() {});
    });
  }

  void _startAnimation(int targetIndex) {
    final targetLeft = _offsetFor(targetIndex);
    final targetWidth = _widthAt(targetIndex);
    final current = _currentIndicatorGeometry();
    final disableAnimations = FoxyTheme.disableAnimationsOf(context);
    _indicatorTargetIndex = targetIndex;
    if (!disableAnimations && _indicatorReady && targetWidth > 0) {
      _indicatorFromLeft = current.left;
      _indicatorFromWidth = current.width;
      _indicatorToLeft = targetLeft;
      _indicatorToWidth = targetWidth;
      _indicatorController.forward(from: 0);
    } else {
      _indicatorFromLeft = _indicatorToLeft = targetLeft;
      _indicatorFromWidth = _indicatorToWidth = targetWidth;
      _indicatorReady = targetWidth > 0;
      _indicatorController.stop();
      _indicatorController.value = 0;
    }
  }

  double _widthAt(int index) =>
      index >= 0 && index < _widths.length ? _widths[index] : 0.0;
}

class _FoxySegmentedItem extends StatefulWidget {
  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _FoxySegmentedItem({
    super.key,
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  @override
  State<_FoxySegmentedItem> createState() => _FoxySegmentedItemState();
}

class _FoxySegmentedItemState extends State<_FoxySegmentedItem> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final backgroundColor = !widget.selected && _hovered && widget.enabled
        ? colors.accent
        : FoxyTheme.transparent;
    final foregroundColor = widget.selected
        ? colors.foreground
        : colors.mutedForeground;

    return FocusableActionDetector(
      enabled: widget.enabled,
      mouseCursor: widget.enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.forbidden,
      onShowHoverHighlight: (hovered) {
        if (_hovered != hovered) setState(() => _hovered = hovered);
      },
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            if (widget.enabled) widget.onTap();
            return null;
          },
        ),
      },
      child: Semantics(
        button: true,
        selected: widget.selected,
        enabled: widget.enabled,
        label: widget.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? widget.onTap : null,
          child: Container(
            height: FoxyTheme.buttonSizeSm,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingMd,
            ),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
            ),
            foregroundDecoration: _focused
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
                    border: Border.all(
                      color: colors.ring.withValues(
                        alpha: FoxyTheme.alphaStrong,
                      ),
                    ),
                  )
                : null,
            child: Text(
              widget.label,
              style: TextStyle(
                fontSize: FoxyTheme.fontSizeSmall,
                fontWeight: FoxyTheme.fontWeightMedium,
                color: foregroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
