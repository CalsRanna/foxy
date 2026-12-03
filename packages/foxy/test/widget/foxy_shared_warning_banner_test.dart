import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/widget/table/foxy_shared_warning_banner.dart';

void main() {
  test('isSharedBitmask detects zero and multi-bit masks', () {
    expect(FoxySharedWarningBanner.isSharedBitmask(0), isTrue);
    expect(FoxySharedWarningBanner.isSharedBitmask(3), isTrue);
    expect(FoxySharedWarningBanner.isSharedBitmask(1791), isTrue);

    expect(FoxySharedWarningBanner.isSharedBitmask(1), isFalse);
    expect(FoxySharedWarningBanner.isSharedBitmask(2), isFalse);
    expect(FoxySharedWarningBanner.isSharedBitmask(16), isFalse);
    expect(FoxySharedWarningBanner.isSharedBitmask(1024), isFalse);
  });

  test('sharedLootMessage includes lootId, ownerCount, and labels', () {
    final msg = FoxySharedWarningBanner.sharedLootMessage(
      lootId: 1001,
      ownerCount: 12,
      lootLabel: '生物掉落',
      ownerLabel: '生物',
    );
    expect(msg, contains('#1001'));
    expect(msg, contains('12'));
    expect(msg, contains('生物掉落'));
    expect(msg, contains('生物'));
  });
}
