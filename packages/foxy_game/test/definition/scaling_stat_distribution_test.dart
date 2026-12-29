import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test(
    'Stat types use this table\'s empty slot and the actual ItemModType domain',
    () {
      expect(
        FoxyTexts.chinese.resolve(
          ScalingStatDistributionConstants
              .scalingStatDistributionStatOptions[-1]!,
        ),
        '空槽',
      );
      expect(
        FoxyTexts.chinese.resolve(
          ScalingStatDistributionConstants
              .scalingStatDistributionStatOptions[0]!,
        ),
        '法力值',
      );
      expect(
        FoxyTexts.chinese.resolve(
          ScalingStatDistributionConstants
              .scalingStatDistributionStatOptions[40]!,
        ),
        '野性攻击强度（客户端兼容）',
      );
      expect(
        FoxyTexts.chinese.resolve(
          ScalingStatDistributionConstants
              .scalingStatDistributionStatOptions[48]!,
        ),
        '格挡值',
      );
      expect(
        ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        isNot(contains(2)),
      );
      expect(
        ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        isNot(contains(8)),
      );
      expect(
        ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        isNot(contains(11)),
      );
    },
  );
}
