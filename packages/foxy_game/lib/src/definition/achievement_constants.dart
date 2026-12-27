import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class AchievementConstants {
  static const achievementKnownFlagMask = 0x000003ff;

  /// AzerothCore DBCEnums.h::AchievementFlags for client build 3.3.5.12340.
  static const achievementFlagOptions = [
    FlagItem(0x00000001, '统计计数'),
    FlagItem(0x00000002, '隐藏'),
    FlagItem(0x00000004, '保存最大值'),
    FlagItem(0x00000008, '条件值求和'),
    FlagItem(0x00000010, '显示最大条件值'),
    FlagItem(0x00000020, '使用条件数量'),
    FlagItem(0x00000040, '显示平均值'),
    FlagItem(0x00000080, '显示进度条'),
    FlagItem(0x00000100, '服务器首次达成'),
    FlagItem(0x00000200, '服务器首次击杀'),
  ];

  /// AzerothCore DBCEnums.h::AchievementFaction.
  static const achievementFactionOptions = {-1: '双方', 0: '部落', 1: '联盟'};

  /// AchievementCriteriaTimedTypes; zero means no timer.
  static const achievementCriteriaTimedTypeOptions = {
    0: '无计时事件',
    1: '内部事件',
    2: '接受任务',
    5: '施放法术',
    6: '成为法术目标',
    7: '击杀生物',
    9: '使用物品',
  };

  /// Named AchievementCriteriaTypes in AzerothCore DBCEnums.h (excluding TOTAL).
  static const achievementCriteriaTypeOptions = {
    0: '击杀生物',
    1: '赢得战场',
    5: '达到等级',
    7: '达到技能等级',
    8: '完成成就',
    9: '完成任务数量',
    10: '连续完成日常任务',
    11: '完成区域任务',
    13: '造成伤害',
    14: '完成日常任务',
    15: '完成战场',
    16: '在地图中死亡',
    17: '死亡',
    18: '在地下城中死亡',
    19: '完成团队副本',
    20: '被生物击杀',
    23: '被玩家击杀',
    24: '坠落后存活',
    26: '死亡原因',
    27: '完成任务',
    28: '成为法术目标',
    29: '施放法术',
    30: '占领战场目标',
    31: '区域荣誉击杀',
    32: '赢得竞技场',
    33: '参加竞技场',
    34: '学会法术',
    35: '荣誉击杀',
    36: '拥有物品',
    37: '赢得积分竞技场',
    38: '最高战队等级',
    39: '最高个人等级',
    40: '学习技能等级',
    41: '使用物品',
    42: '拾取物品',
    43: '探索区域',
    44: '拥有军衔',
    45: '购买银行栏位',
    46: '获得声望',
    47: '声望达到崇拜',
    48: '光顾理发店',
    49: '装备史诗物品',
    50: '需求掷骰点数',
    51: '贪婪掷骰点数',
    52: '荣誉击杀指定职业',
    53: '荣誉击杀指定种族',
    54: '做出表情',
    55: '治疗量',
    56: '完成击杀',
    57: '装备物品',
    59: '向商人出售所得',
    60: '天赋花费',
    61: '重置天赋次数',
    62: '任务奖励金钱',
    63: '旅行花费',
    65: '理发花费',
    66: '邮寄花费',
    67: '拾取金钱',
    68: '使用游戏对象',
    69: '成为法术目标（第二类）',
    70: '特殊玩家击杀',
    72: '在游戏对象处钓鱼',
    74: '登录',
    75: '学会技能系法术',
    76: '赢得决斗',
    77: '输掉决斗',
    78: '击杀指定类型生物',
    80: '拍卖所得',
    82: '创建拍卖',
    83: '最高拍卖出价',
    84: '竞拍成功',
    85: '最高拍卖成交价',
    86: '持有金钱最高值',
    87: '声望达到崇敬',
    88: '声望达到尊敬',
    89: '已知阵营',
    90: '拾取史诗物品',
    91: '获得史诗物品',
    93: '需求掷骰',
    94: '贪婪掷骰',
    95: '最高生命值',
    96: '最高能量值',
    97: '最高属性',
    98: '最高法术强度',
    99: '最高护甲',
    100: '最高战斗等级',
    101: '最高单次伤害',
    102: '最高单次承伤',
    103: '累计承受伤害',
    104: '最高单次治疗',
    105: '累计接受治疗',
    106: '最高单次接受治疗',
    107: '放弃任务',
    108: '搭乘飞行路线',
    109: '拾取类型',
    110: '施放法术（第二类）',
    112: '学会技能系',
    113: '获得荣誉击杀',
    114: '接受召唤',
    115: '获得成就点数',
    117: '分解掷骰',
    119: '使用地下城查找器组队',
  };

  /// Additional unnamed types in the 3.3.5.12340 client must round-trip.
  static final achievementCriteriaStoredTypes = Set<int>.unmodifiable({
    ...achievementCriteriaTypeOptions.keys,
    118,
    120,
    121,
    122,
    123,
  });

  /// AzerothCore DBCEnums.h::AchievementCriteriaFlags.
  static const achievementCriteriaKnownFlagMask = 0x0000003f;

  /// AzerothCore DBCEnums.h::AchievementCriteriaFlags options.
  static const achievementCriteriaFlagOptions = [
    FlagItem(0x00000001, '显示进度条'),
    FlagItem(0x00000002, '隐藏'),
    FlagItem(0x00000004, '不满足即失败'),
    FlagItem(0x00000008, '开始时重置'),
    FlagItem(0x00000010, '日期显示'),
    FlagItem(0x00000020, '金钱格式'),
  ];

  /// AchievementCriteriaCondition values used by Start/Fail event fields.
  static const achievementCriteriaConditionOptions = {
    0: '无附加条件',
    1: '不能死亡',
    2: '未知条件 2',
    3: '指定战场地图',
    4: '不能战败',
    9: '不能被指定法术命中',
    10: '不能组队',
    13: '未知条件 13',
  };
}
