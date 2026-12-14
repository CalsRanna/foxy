import 'package:flutter/animation.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Edge-split elastic geometry for indicators travelling between slots.
///
/// The leading edge reaches the target first while the trailing edge follows
/// later, so the indicator stretches across the travel span and then settles
/// to the target width.
class FoxyElasticSpan {
  static const _leadInterval = Interval(
    0,
    0.55,
    curve: FoxyTheme.motionCurve,
  );
  static const _trailInterval = Interval(
    0.3,
    1,
    curve: FoxyTheme.motionCurve,
  );

  final double fromLeft;
  final double fromWidth;
  final double toLeft;
  final double toWidth;

  const FoxyElasticSpan({
    required this.fromLeft,
    required this.fromWidth,
    required this.toLeft,
    required this.toWidth,
  });

  /// Returns the interpolated indicator span at progress [t] in `[0, 1]`.
  ({double left, double width}) at(double t) {
    final fromRight = fromLeft + fromWidth;
    final toRight = toLeft + toWidth;
    final lead = _leadInterval.transform(t);
    final trail = _trailInterval.transform(t);
    final double left;
    final double right;
    if (toLeft >= fromLeft) {
      left = _lerp(fromLeft, toLeft, trail);
      right = _lerp(fromRight, toRight, lead);
    } else {
      left = _lerp(fromLeft, toLeft, lead);
      right = _lerp(fromRight, toRight, trail);
    }
    return (left: left, width: right > left ? right - left : 0);
  }

  static double _lerp(double from, double to, double t) =>
      from + (to - from) * t;
}
