import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Uniform Foxfire Spark loading indicator for the whole app.
///
/// Renders four miniature rune-like diamond sparks arranged on a subtle
/// orbit that light up sequentially while slowly rotating. Compact sizes
/// (`<= 16`) simplify each spark to a crisp dot so inline indicators stay
/// legible, and reduced-motion environments freeze on a stepped static pose.
class FoxyLoadingIndicator extends StatefulWidget {
  final Color? color;
  final double size;

  const FoxyLoadingIndicator({super.key, this.size = 24, this.color});

  @override
  State<FoxyLoadingIndicator> createState() => _FoxyLoadingIndicatorState();
}

class _FoxyLoadingIndicatorPainter extends CustomPainter {
  static const _compactThreshold = 16.0;
  static const _pulsesPerRotation = 3;
  static const _reducedAlphas = [
    1.0,
    FoxyTheme.alphaStrong,
    FoxyTheme.alphaMuted,
    FoxyTheme.alphaSubtle,
  ];
  static const _reducedScales = [1.08, 0.96, 0.84, 0.72];
  static const _sparkCount = 4;

  final Animation<double> animation;
  final Color color;
  final bool reducedMotion;

  _FoxyLoadingIndicatorPainter({
    required this.animation,
    required this.color,
    required this.reducedMotion,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final dimension = size.shortestSide;
    if (dimension <= 0) return;

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final orbit = dimension * 0.27;
    final baseRadius = math.max(1.9, dimension * 0.145);
    final progress = reducedMotion ? 0.0 : animation.value;
    final pulse = (progress * _pulsesPerRotation) % 1.0;
    final rotation = progress * math.pi * 2;
    final paint = Paint()..style = PaintingStyle.fill;

    for (var i = 0; i < _sparkCount; i++) {
      final angle = rotation + i * (math.pi / 2) - math.pi / 2;
      final x = centerX + math.cos(angle) * orbit;
      final y = centerY + math.sin(angle) * orbit;

      final double alpha;
      final double scale;
      if (reducedMotion) {
        alpha = _reducedAlphas[i];
        scale = _reducedScales[i];
      } else {
        final phase = (pulse - i / _sparkCount + 1.0) % 1.0;
        final raw = math.max(0.0, 1.0 - phase * 1.45);
        final intensity = FoxyTheme.motionCurve.transform(raw);
        alpha =
            FoxyTheme.alphaSubtle + (1.0 - FoxyTheme.alphaSubtle) * intensity;
        scale = 0.72 + 0.36 * intensity;
      }

      paint.color = color.withValues(alpha: alpha);
      if (dimension <= _compactThreshold) {
        canvas.drawCircle(Offset(x, y), baseRadius * scale * 0.85, paint);
      } else {
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(angle + math.pi / 2);
        _drawFourPointStar(canvas, baseRadius * scale * 1.25, paint);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_FoxyLoadingIndicatorPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.reducedMotion != reducedMotion ||
        oldDelegate.animation != animation;
  }

  static void _drawFourPointStar(Canvas canvas, double radius, Paint paint) {
    final control = radius * 0.24;
    final horizontal = radius * 0.76;
    final path = Path()
      ..moveTo(0, -radius)
      ..quadraticBezierTo(control, -control, horizontal, 0)
      ..quadraticBezierTo(control, control, 0, radius)
      ..quadraticBezierTo(-control, control, -horizontal, 0)
      ..quadraticBezierTo(-control, -control, 0, -radius)
      ..close();
    canvas.drawPath(path, paint);
  }
}

class _FoxyLoadingIndicatorState extends State<FoxyLoadingIndicator>
    with SingleTickerProviderStateMixin {
  // Continuous loop period for one full rotation (three 800ms spark sweeps);
  // transitions use FoxyTheme.motion* tokens.
  static const _cyclePeriod = Duration(milliseconds: 2400);

  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: _cyclePeriod,
  );

  @override
  Widget build(BuildContext context) {
    final reducedMotion = FoxyTheme.disableAnimationsOf(context);
    final resolvedColor =
        widget.color ??
        ProgressIndicatorTheme.of(context).color ??
        FoxyTheme.colorsOf(context).primary;
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: widget.size,
        child: CustomPaint(
          painter: _FoxyLoadingIndicatorPainter(
            animation: _animation,
            color: resolvedColor,
            reducedMotion: reducedMotion,
          ),
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (FoxyTheme.disableAnimationsOf(context)) {
      _animation.stop();
    } else if (!_animation.isAnimating) {
      unawaited(_animation.repeat());
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }
}
