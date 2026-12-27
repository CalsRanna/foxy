/// AzerothCore SharedDefines.h: LockKeyType, LockType and SkillByLockType.
abstract final class LockConstants {
  static const keyTypes = {0: '未使用', 1: '钥匙物品', 2: '开锁方式', 3: '开锁法术'};

  static const lockTypes = {
    1: '开锁',
    2: '采药',
    3: '采矿',
    4: '拆除陷阱',
    5: '打开',
    6: '宝藏',
    7: '钙化精灵宝石',
    8: '关闭',
    9: '设置陷阱',
    10: '快速打开',
    11: '快速关闭',
    12: '修理打开',
    13: '跪姿打开',
    14: '攻击打开',
    15: '加兹瑞迪安',
    16: '爆破',
    17: '缓慢打开',
    18: '缓慢关闭',
    19: '钓鱼',
    20: '铭文',
    21: '从载具打开',
  };

  static const skillLockTypes = {1, 2, 3, 19, 20};
}
