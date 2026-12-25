import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Smoothly cross-fades between whole-app theme changes without color-lerp
/// glitches.
///
/// Whenever [themeKey] changes, captures a synchronous raster snapshot of the
/// previous frame, swaps the live subtree atomically underneath, and fades the
/// old snapshot out over [duration] while letting pointer events pass straight
/// through.
class FoxyThemeTransition extends StatefulWidget {
  static const defaultDuration = kThemeAnimationDuration;

  final Object themeKey;
  final Duration duration;
  final Widget child;

  const FoxyThemeTransition({
    super.key,
    required this.themeKey,
    required this.child,
    this.duration = defaultDuration,
  });

  @override
  State<FoxyThemeTransition> createState() => _FoxyThemeTransitionState();
}

class _FoxyThemeTransitionState extends State<FoxyThemeTransition>
    with SingleTickerProviderStateMixin {
  final _boundaryKey = GlobalKey();
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  ui.Image? _snapshot;

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        RepaintBoundary(key: _boundaryKey, child: widget.child),
        if (snapshot != null)
          Positioned.fill(
            child: IgnorePointer(
              child: FadeTransition(
                opacity: _opacity,
                child: RawImage(
                  image: snapshot,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.none,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  void didUpdateWidget(covariant FoxyThemeTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (oldWidget.themeKey != widget.themeKey) {
      _startCrossFade();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _disposeSnapshot();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..addStatusListener(_handleAnimationStatus);
    _opacity = Tween<double>(begin: 1, end: 0).animate(_controller);
  }

  void _disposeSnapshot() {
    _snapshot?.dispose();
    _snapshot = null;
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && _snapshot != null) {
      setState(_disposeSnapshot);
    }
  }

  void _startCrossFade() {
    if (FoxyTheme.disableAnimationsOf(context)) {
      _controller.stop();
      _disposeSnapshot();
      return;
    }
    final renderObject = _boundaryKey.currentContext?.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) return;
    if (!renderObject.hasSize || renderObject.size.isEmpty) return;
    if (renderObject.debugNeedsPaint) return;

    final pixelRatio = View.maybeOf(context)?.devicePixelRatio ?? 1.0;
    try {
      final image = renderObject.toImageSync(pixelRatio: pixelRatio);
      _disposeSnapshot();
      _snapshot = image;
      _controller.forward(from: 0);
    } catch (_) {
      // Fall back to an instant switch if the layer cannot be snapshotted.
      _disposeSnapshot();
    }
  }
}
