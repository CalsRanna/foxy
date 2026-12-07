import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_widget/foxy_widget.dart';

void main() {
  test('No overflow badge is added when all badges fit', () {
    expect(
      FoxyTableLayoutUtil.fittingBadgeCount([50, 50], (h) => 30, 4, 104),
      2,
    );
    expect(FoxyTableLayoutUtil.fittingBadgeCount([], (h) => 30, 4, 104), 0);
  });

  test('Space is reserved for the overflow badge when badges do not fit', () {
    expect(
      FoxyTableLayoutUtil.fittingBadgeCount([50, 50], (h) => 30, 4, 100),
      1,
    );
    expect(
      FoxyTableLayoutUtil.fittingBadgeCount([50, 50, 50], (h) => 30, 4, 150),
      2,
    );
  });

  test('Returns zero when no badges fit', () {
    expect(FoxyTableLayoutUtil.fittingBadgeCount([50], (h) => 30, 4, 40), 0);
    expect(
      FoxyTableLayoutUtil.fittingBadgeCount([50, 50], (h) => 40, 4, 92),
      0,
    );
  });

  test('Overflow badge width changes with the hidden count', () {
    expect(
      FoxyTableLayoutUtil.fittingBadgeCount(
        [50, 50, 50],
        (h) => 20 + h * 10,
        4,
        150,
      ),
      2,
    );
    expect(
      FoxyTableLayoutUtil.fittingBadgeCount(
        [50, 50, 50],
        (h) => 40 + h * 10,
        4,
        150,
      ),
      1,
    );
  });
}
