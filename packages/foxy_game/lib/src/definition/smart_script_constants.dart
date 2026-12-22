import 'package:foxy_game/src/definition/creature_flags.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/game_object_constants.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';

class SmartParameterGroupConfig {
  final IntegerFieldSpec<SmartParameterReference> param1;
  final IntegerFieldSpec<SmartParameterReference> param2;
  final IntegerFieldSpec<SmartParameterReference> param3;
  final IntegerFieldSpec<SmartParameterReference> param4;
  final IntegerFieldSpec<SmartParameterReference> param5;
  final IntegerFieldSpec<SmartParameterReference> param6;

  const SmartParameterGroupConfig(
    this.param1,
    this.param2,
    this.param3,
    this.param4,
    this.param5,
    this.param6,
  );

  IntegerFieldSpec<SmartParameterReference> field(int index) => switch (index) {
    1 => param1,
    2 => param2,
    3 => param3,
    4 => param4,
    5 => param5,
    6 => param6,
    _ => throw RangeError.range(index, 1, 6, 'index'),
  };
}

enum SmartParameterReference {
  area,
  cinematicSequence,
  creature,
  creatureDisplay,
  emote,
  factionTemplate,
  gameObject,
  gossipMenu,
  item,
  map,
  npcText,
  quest,
  spell,
  taxiPath,
  textEmote,
  waypointPath,
}

/// SmartAI parameter configuration: parameter specs per action/event
/// target type, event-type filter per source type.
abstract final class SmartScriptConstants {
  static const _unused = IntegerNumberFieldSpec<SmartParameterReference>('未使用');

  static const _none = SmartParameterGroupConfig(
    _unused,
    _unused,
    _unused,
    _unused,
    _unused,
    _unused,
  );
  static const _minMaxRepeatEvents = <int>{
    0,
    1,
    2,
    3,
    9,
    12,
    18,
    32,
    33,
    53,
    60,
    67,
    74,
    105,
    106,
    110,
  };
  static const _gameObjectEvents = <int>{
    1,
    8,
    11,
    17,
    19,
    20,
    35,
    37,
    38,
    52,
    59,
    60,
    61,
    62,
    63,
    64,
    66,
    68,
    69,
    70,
    71,
    77,
    82,
    101,
    102,
    103,
    104,
    107,
  };
  static const _creatureEvents = <int>{
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    38,
    39,
    40,
    52,
    53,
    54,
    55,
    56,
    57,
    58,
    59,
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    67,
    68,
    69,
    72,
    73,
    74,
    75,
    76,
    77,
    82,
    101,
    102,
    103,
    104,
    105,
    106,
    107,
    108,
    109,
    110,
  };
  static const targetTypes = <int, String>{
    0: '无目标（NONE）',
    1: '自身（SELF）',
    2: '当前攻击目标（VICTIM）',
    3: '仇恨列表第二名（HOSTILE_SECOND_AGGRO）',
    4: '仇恨列表末位（HOSTILE_LAST_AGGRO）',
    5: '仇恨列表中的随机目标（HOSTILE_RANDOM）',
    6: '仇恨列表中除首位外的随机目标（HOSTILE_RANDOM_NOT_TOP）',
    7: '动作触发者（ACTION_INVOKER）',
    8: '指定位置（POSITION）',
    9: '指定距离区间内的生物（CREATURE_RANGE）',
    10: '指定 GUID 的生物（CREATURE_GUID）',
    11: '指定半径内的生物（CREATURE_DISTANCE）',
    12: '已存储的目标列表（STORED）',
    13: '指定距离区间内的游戏对象（GAMEOBJECT_RANGE）',
    14: '指定 GUID 的游戏对象（GAMEOBJECT_GUID）',
    15: '指定半径内的游戏对象（GAMEOBJECT_DISTANCE）',
    16: '触发者所在的小队（INVOKER_PARTY）',
    17: '指定距离区间内的玩家（PLAYER_RANGE）',
    18: '指定半径内的玩家（PLAYER_DISTANCE）',
    19: '最近的生物（CLOSEST_CREATURE）',
    20: '最近的游戏对象（CLOSEST_GAMEOBJECT）',
    21: '最近的玩家（CLOSEST_PLAYER）',
    22: '动作触发者乘坐的载具（ACTION_INVOKER_VEHICLE）',
    23: '所有者或召唤者（OWNER_OR_SUMMONER）',
    24: '仇恨列表（THREAT_LIST）',
    25: '最近的敌人（CLOSEST_ENEMY）',
    26: '最近的友方单位（CLOSEST_FRIENDLY）',
    28: '最远的目标（FARTHEST）',
    29: '载具乘客（VEHICLE_PASSENGER）',
    201: '带有指定光环的玩家（PLAYER_WITH_AURA）',
    202: '随机位置（RANDOM_POINT）',
    203: '按职责选择玩家（ROLE_SELECTION）',
    204: '已召唤的生物（SUMMONED_CREATURES）',
    205: '副本中存储的对象（INSTANCE_STORAGE）',
    206: '编队中的单位（FORMATION）',
    207: '所有者相同的实体（SHARED_OWNER_ENTITIES）',
  };
  static const targetRoleFlagItems = <FlagItem>[
    FlagItem(0x1, 'TANKS'),
    FlagItem(0x2, 'HEALERS'),
    FlagItem(0x4, 'DAMAGERS'),
  ];
  static const summonCreatureFlagItems = <FlagItem>[
    FlagItem(0x1, 'PERSONAL_SPAWN'),
    FlagItem(0x2, 'PREFER_UNIT'),
  ];
  // AzerothCore master@a0b6553b, SmartScriptMgr.h / SmartScriptMgr.cpp.
  // Only source types accepted by SmartAIMgr::LoadSmartAIFromDB are exposed.
  static const sourceTypes = <int, String>{
    0: '生物（CREATURE）',
    1: '游戏对象（GAMEOBJECT）',
    2: '区域触发器（AREATRIGGER）',
    9: '定时动作列表（TIMED_ACTIONLIST）',
  };
  static const smartCastFlagItems = <FlagItem>[
    FlagItem(0x001, 'INTERRUPT_PREVIOUS'),
    FlagItem(0x002, 'TRIGGERED'),
    FlagItem(0x020, 'AURA_NOT_PRESENT'),
    FlagItem(0x040, 'COMBAT_MOVE'),
    FlagItem(0x080, 'THREATLIST_NOT_SINGLE'),
    FlagItem(0x100, 'TARGET_POWER_MANA'),
    FlagItem(0x200, 'ENABLE_COMBAT_MOVE_ON_LOS'),
    FlagItem(0x400, 'MAIN_SPELL'),
  ];
  static const smartBooleanOptions = <int, String>{0: '否', 1: '是'};
  static const respawnConditionOptions = <int, String>{
    0: 'NONE',
    1: 'MAP',
    2: 'AREA',
  };
  static const nearUnitTypeOptions = <int, String>{
    0: 'CREATURE',
    1: 'GAMEOBJECT',
  };
  static const losHostilityOptions = <int, String>{
    0: 'HOSTILE',
    1: 'NOT_HOSTILE',
    2: 'ANY',
  };
  static const livingStateOptions = <int, String>{
    0: 'ANY',
    1: 'ALIVE',
    2: 'DEAD',
  };
  static const instanceStorageTypeOptions = <int, String>{
    1: 'CREATURE',
    2: 'GAMEOBJECT',
  };
  static const gossipHelloFilterOptions = <int, String>{
    0: '无过滤',
    1: '仅 GossipHello',
    2: '仅 reportUse',
  };
  static const formationTargetTypeOptions = <int, String>{
    0: 'MEMBERS',
    1: 'LEADER',
    2: 'ALL',
  };
  static const eventTypes = <int, String>{
    0: '战斗中定时触发（UPDATE_IC）',
    1: '脱战时定时触发（UPDATE_OOC）',
    2: '自身生命值百分比（HEALTH_PCT）',
    3: '自身法力值百分比（MANA_PCT）',
    4: '进入战斗（AGGRO）',
    5: '击杀单位（KILL）',
    6: '自身死亡（DEATH）',
    7: '进入闪避模式（EVADE）',
    8: '被法术命中（SPELLHIT）',
    9: '目标处于指定距离范围内（RANGE）',
    10: '脱战时有单位进入视线（OOC_LOS）',
    11: '重生（RESPAWN）',
    12: '目标生命值百分比（TARGET_HEALTH_PCT）',
    13: '当前攻击目标正在施法（VICTIM_CASTING）',
    14: '友方单位生命值缺口（FRIENDLY_HEALTH）',
    15: '友方单位受到控制（FRIENDLY_IS_CC）',
    16: '友方单位缺少增益效果（FRIENDLY_MISSING_BUFF）',
    17: '召唤出单位（SUMMONED_UNIT）',
    18: '目标法力值百分比（TARGET_MANA_PCT）',
    19: '玩家接取任务（ACCEPTED_QUEST）',
    20: '玩家领取任务奖励（REWARD_QUEST）',
    21: '到达归位点（REACHED_HOME）',
    22: '收到表情动作（RECEIVE_EMOTE）',
    23: '自身带有指定光环（HAS_AURA）',
    24: '目标带有指定增益效果（TARGET_BUFFED）',
    25: '重置（RESET）',
    26: '战斗中有单位进入视线（IC_LOS）',
    27: '乘客登上载具（PASSENGER_BOARDED）',
    28: '乘客离开载具（PASSENGER_REMOVED）',
    29: '自身魅惑状态变化（CHARMED）',
    30: '魅惑目标（CHARMED_TARGET）',
    31: '法术命中目标（SPELLHIT_TARGET）',
    32: '受到伤害（DAMAGED）',
    33: '对目标造成伤害（DAMAGED_TARGET）',
    34: '收到移动完成通知（MOVEMENTINFORM）',
    35: '召唤物消失（SUMMON_DESPAWNED）',
    36: '尸体被移除（CORPSE_REMOVED）',
    37: '初始化 AI（AI_INIT）',
    38: '数据被设置（DATA_SET）',
    39: '护送开始（ESCORT_START）',
    40: '到达护送路径点（ESCORT_REACHED）',
    41: '玩家登上运输工具（TRANSPORT_ADDPLAYER）',
    42: '生物登上运输工具（TRANSPORT_ADDCREATURE）',
    43: '玩家离开运输工具（TRANSPORT_REMOVE_PLAYER）',
    44: '运输工具到达路径点（TRANSPORT_RELOCATE）',
    45: '玩家进入副本（INSTANCE_PLAYER_ENTER）',
    46: '进入触发区域（AREATRIGGER_ONTRIGGER）',
    47: '任务被接取（QUEST_ACCEPTED）',
    48: '任务目标完成（QUEST_OBJ_COMPLETION）',
    49: '任务完成（QUEST_COMPLETION）',
    50: '任务奖励已发放（QUEST_REWARDED）',
    51: '任务失败（QUEST_FAIL）',
    52: '台词播放结束（TEXT_OVER）',
    53: '受到治疗（RECEIVE_HEAL）',
    54: '自身被召唤（JUST_SUMMONED）',
    55: '护送暂停（ESCORT_PAUSED）',
    56: '护送恢复（ESCORT_RESUMED）',
    57: '护送停止（ESCORT_STOPPED）',
    58: '护送结束（ESCORT_ENDED）',
    59: '定时事件触发（TIMED_EVENT_TRIGGERED）',
    60: '定时触发，不限战斗状态（UPDATE）',
    61: '由其他事件链接触发（LINK）',
    62: '选择对话选项（GOSSIP_SELECT）',
    63: '对象刚创建（JUST_CREATED）',
    64: '开始对话（GOSSIP_HELLO）',
    65: '跟随完成（FOLLOW_COMPLETED）',
    66: '事件阶段变化（EVENT_PHASE_CHANGE）',
    67: '自身位于目标身后（IS_BEHIND_TARGET）',
    68: '游戏事件开始（GAME_EVENT_START）',
    69: '游戏事件结束（GAME_EVENT_END）',
    70: '游戏对象状态变化（GO_STATE_CHANGED）',
    71: '收到游戏对象事件通知（GO_EVENT_INFORM）',
    72: '动作执行完成（ACTION_DONE）',
    73: '点击触发法术（ON_SPELLCLICK）',
    74: '友方单位生命值百分比（FRIENDLY_HEALTH_PCT）',
    75: '与生物的距离（DISTANCE_CREATURE）',
    76: '与游戏对象的距离（DISTANCE_GAMEOBJECT）',
    77: '计数器被设置（COUNTER_SET）',
    82: '召唤物死亡（SUMMONED_UNIT_DIES）',
    101: '附近玩家数达到下限（NEAR_PLAYERS）',
    102: '附近玩家数不超过上限（NEAR_PLAYERS_NEGATION）',
    103: '附近指定单位数量达标（NEAR_UNIT）',
    104: '附近指定单位数量不足（NEAR_UNIT_NEGATION）',
    105: '范围内有单位正在施法（AREA_CASTING）',
    106: '区域内距离检查（AREA_RANGE）',
    107: '召唤物进入闪避模式（SUMMONED_UNIT_EVADE）',
    108: '到达路径点（WAYPOINT_REACHED）',
    109: '路径移动结束（WAYPOINT_ENDED）',
    110: '目标在近战范围内（IS_IN_MELEE_RANGE）',
  };
  static const eventPhaseMasks = <int, String>{
    1: 'Phase 1',
    2: 'Phase 2',
    4: 'Phase 3',
    8: 'Phase 4',
    16: 'Phase 5',
    32: 'Phase 6',
    64: 'Phase 7',
    128: 'Phase 8',
    256: 'Phase 9',
    512: 'Phase 10',
    1024: 'Phase 11',
    2048: 'Phase 12',
  };
  static const eventPhaseFlagItems = <FlagItem>[
    FlagItem(1, 'Phase 1'),
    FlagItem(2, 'Phase 2'),
    FlagItem(4, 'Phase 3'),
    FlagItem(8, 'Phase 4'),
    FlagItem(16, 'Phase 5'),
    FlagItem(32, 'Phase 6'),
    FlagItem(64, 'Phase 7'),
    FlagItem(128, 'Phase 8'),
    FlagItem(256, 'Phase 9'),
    FlagItem(512, 'Phase 10'),
    FlagItem(1024, 'Phase 11'),
    FlagItem(2048, 'Phase 12'),
  ];
  static const eventFlagItems = <FlagItem>[
    FlagItem(0x001, 'NOT_REPEATABLE'),
    FlagItem(0x002, 'DIFFICULTY_0'),
    FlagItem(0x004, 'DIFFICULTY_1'),
    FlagItem(0x008, 'DIFFICULTY_2'),
    FlagItem(0x010, 'DIFFICULTY_3'),
    FlagItem(0x020, 'RESERVED_5'),
    FlagItem(0x040, 'RESERVED_6'),
    FlagItem(0x080, 'DEBUG_ONLY'),
    FlagItem(0x100, 'DONT_RESET'),
    FlagItem(0x200, 'WHILE_CHARMED'),
  ];
  static const actionTypes = <int, String>{
    1: '播放台词（TALK）',
    2: '设置阵营（SET_FACTION）',
    3: '按生物模板或模型变形（MORPH_TO_ENTRY_OR_MODEL）',
    4: '播放声音（SOUND）',
    5: '播放表情动作（PLAY_EMOTE）',
    6: '使任务失败（FAIL_QUEST）',
    7: '提供任务（OFFER_QUEST）',
    8: '设置反应状态（SET_REACT_STATE）',
    9: '激活游戏对象（ACTIVATE_GOBJECT）',
    10: '随机播放表情动作（RANDOM_EMOTE）',
    11: '施放法术（CAST）',
    12: '召唤生物（SUMMON_CREATURE）',
    13: '按百分比调整单个目标的仇恨值（THREAT_SINGLE_PCT）',
    14: '按百分比调整所有目标的仇恨值（THREAT_ALL_PCT）',
    15: '完成探索或事件类任务目标（CALL_AREAEXPLOREDOREVENTHAPPENS）',
    17: '设置表情状态（SET_EMOTE_STATE）',
    18: '设置单位标志（SET_UNIT_FLAG）',
    19: '移除单位标志（REMOVE_UNIT_FLAG）',
    20: '设置自动攻击（AUTO_ATTACK）',
    21: '允许战斗中移动（ALLOW_COMBAT_MOVEMENT）',
    22: '设置事件阶段（SET_EVENT_PHASE）',
    23: '增减事件阶段（INC_EVENT_PHASE）',
    24: '进入闪避模式（EVADE）',
    25: '逃跑求援（FLEE_FOR_ASSIST）',
    26: '为小队完成事件类任务目标（CALL_GROUPEVENTHAPPENS）',
    27: '停止战斗（COMBAT_STOP）',
    28: '移除指定法术的光环（REMOVEAURASFROMSPELL）',
    29: '跟随目标（FOLLOW）',
    30: '随机选择事件阶段（RANDOM_PHASE）',
    31: '在指定范围内随机选择事件阶段（RANDOM_PHASE_RANGE）',
    32: '重置游戏对象（RESET_GOBJECT）',
    33: '计入任务击杀数（CALL_KILLEDMONSTER）',
    34: '设置副本数据（SET_INST_DATA）',
    35: '设置副本 64 位数据（SET_INST_DATA64）',
    36: '更新生物模板（UPDATE_TEMPLATE）',
    37: '自身死亡（DIE）',
    38: '与区域内所有玩家进入战斗（SET_IN_COMBAT_WITH_ZONE）',
    39: '呼叫支援（CALL_FOR_HELP）',
    40: '设置武器收放状态（SET_SHEATH）',
    41: '强制消失（FORCE_DESPAWN）',
    42: '设置生命值保护下限（SET_INVINCIBILITY_HP_LEVEL）',
    43: '按生物模板或模型设置坐骑（MOUNT_TO_ENTRY_OR_MODEL）',
    44: '设置游戏相位掩码（SET_INGAME_PHASE_MASK）',
    45: '设置数据（SET_DATA）',
    46: '向前移动（MOVE_FORWARD）',
    47: '设置可见性（SET_VISIBILITY）',
    48: '设置激活状态（SET_ACTIVE）',
    49: '开始攻击（ATTACK_START）',
    50: '召唤游戏对象（SUMMON_GO）',
    51: '击杀单位（KILL_UNIT）',
    52: '启动飞行路线（ACTIVATE_TAXI）',
    53: '开始护送（ESCORT_START）',
    54: '暂停护送（ESCORT_PAUSE）',
    55: '停止护送（ESCORT_STOP）',
    56: '添加物品（ADD_ITEM）',
    57: '移除物品（REMOVE_ITEM）',
    58: '应用 AI 模板（INSTALL_AI_TEMPLATE）',
    59: '设置奔跑状态（SET_RUN）',
    60: '设置飞行状态（SET_FLY）',
    61: '设置游泳状态（SET_SWIM）',
    62: '传送（TELEPORT）',
    63: '设置计数器（SET_COUNTER）',
    64: '存储目标列表（STORE_TARGET_LIST）',
    65: '恢复护送（ESCORT_RESUME）',
    66: '设置朝向（SET_ORIENTATION）',
    67: '创建定时事件（CREATE_TIMED_EVENT）',
    68: '播放影片（PLAYMOVIE）',
    69: '移动到指定位置（MOVE_TO_POS）',
    70: '使目标重生（RESPAWN_TARGET）',
    71: '更换装备（EQUIP）',
    72: '关闭对话菜单（CLOSE_GOSSIP）',
    73: '触发定时事件（TRIGGER_TIMED_EVENT）',
    74: '移除定时事件（REMOVE_TIMED_EVENT）',
    75: '添加光环（ADD_AURA）',
    76: '替换脚本执行主体（OVERRIDE_SCRIPT_BASE_OBJECT）',
    77: '重置脚本执行主体（RESET_SCRIPT_BASE_OBJECT）',
    78: '重置脚本（CALL_SCRIPT_RESET）',
    79: '设置远程战斗移动方式（SET_RANGED_MOVEMENT）',
    80: '调用定时动作列表（CALL_TIMED_ACTIONLIST）',
    81: '设置 NPC 标志（SET_NPC_FLAG）',
    82: '添加 NPC 标志（ADD_NPC_FLAG）',
    83: '移除 NPC 标志（REMOVE_NPC_FLAG）',
    84: '简易对话（SIMPLE_TALK）',
    85: '让目标对自身施法（SELF_CAST）',
    86: '交叉施法（CROSS_CAST）',
    87: '随机调用定时动作列表（CALL_RANDOM_TIMED_ACTIONLIST）',
    88: '在指定范围内随机调用定时动作列表（CALL_RANDOM_RANGE_TIMED_ACTIONLIST）',
    89: '随机移动（RANDOM_MOVE）',
    90: '设置单位字节字段 1（SET_UNIT_FIELD_BYTES_1）',
    91: '清除单位字节字段 1（REMOVE_UNIT_FIELD_BYTES_1）',
    92: '打断施法（INTERRUPT_SPELL）',
    93: '播放游戏对象自定义动画（SEND_GO_CUSTOM_ANIM）',
    94: '设置动态标志（SET_DYNAMIC_FLAG）',
    95: '添加动态标志（ADD_DYNAMIC_FLAG）',
    96: '移除动态标志（REMOVE_DYNAMIC_FLAG）',
    97: '跳到指定位置（JUMP_TO_POS）',
    98: '发送对话菜单（SEND_GOSSIP_MENU）',
    99: '设置游戏对象拾取状态（GO_SET_LOOT_STATE）',
    100: '向目标传递已存储的目标列表（SEND_TARGET_TO_TARGET）',
    101: '设置归位点（SET_HOME_POS）',
    102: '设置生命值恢复（SET_HEALTH_REGEN）',
    103: '设置定身状态（SET_ROOT）',
    104: '设置游戏对象标志（SET_GO_FLAG）',
    105: '添加游戏对象标志（ADD_GO_FLAG）',
    106: '移除游戏对象标志（REMOVE_GO_FLAG）',
    107: '召唤生物组（SUMMON_CREATURE_GROUP）',
    108: '设置资源值（SET_POWER）',
    109: '增加资源值（ADD_POWER）',
    110: '减少资源值（REMOVE_POWER）',
    111: '停止游戏事件（GAME_EVENT_STOP）',
    112: '开始游戏事件（GAME_EVENT_START）',
    113: '从最近的路径点开始移动（START_CLOSEST_WAYPOINT）',
    114: '向上升起（RISE_UP）',
    115: '随机播放声音（RANDOM_SOUND）',
    116: '设置尸体消失延迟（SET_CORPSE_DELAY）',
    117: '禁用闪避模式（DISABLE_EVADE）',
    118: '设置游戏对象状态（GO_SET_GO_STATE）',
    121: '设置视野距离（SET_SIGHT_DIST）',
    122: '逃跑（FLEE）',
    123: '增减仇恨值（ADD_THREAT）',
    124: '加载装备（LOAD_EQUIPMENT）',
    125: '随机触发定时事件（TRIGGER_RANDOM_TIMED_EVENT）',
    126: '移除所有游戏对象（REMOVE_ALL_GAMEOBJECTS）',
    131: '生成刷新组中的对象（SPAWN_SPAWNGROUP）',
    132: '移除刷新组中的对象（DESPAWN_SPAWNGROUP）',
    134: '由触发者施法（INVOKER_CAST）',
    135: '播放过场动画（PLAY_CINEMATIC）',
    136: '设置移动速度（SET_MOVEMENT_SPEED）',
    142: '设置生命值百分比（SET_HEALTH_PCT）',
    201: '移动到目标位置（MOVE_TO_POS_TARGET）',
    203: '离开载具（EXIT_VEHICLE）',
    204: '设置单位移动标志（SET_UNIT_MOVEMENT_FLAGS）',
    205: '设置战斗距离（SET_COMBAT_DISTANCE）',
    206: '下坐骑（DISMOUNT）',
    207: '设置悬停状态（SET_HOVER）',
    208: '添加免疫效果（ADD_IMMUNITY）',
    209: '移除免疫效果（REMOVE_IMMUNITY）',
    210: '坠落（FALL）',
    211: '设置是否重置事件标志（SET_EVENT_FLAG_RESET）',
    212: '终止当前移动指令（STOP_MOTION）',
    213: '禁用环境更新（NO_ENVIRONMENT_UPDATE）',
    214: '发送区域遭袭警报（ZONE_UNDER_ATTACK）',
    215: '加载地图网格（LOAD_GRID）',
    216: '播放音乐（MUSIC）',
    217: '随机播放音乐（RANDOM_MUSIC）',
    218: '施放自定义法术（CUSTOM_CAST）',
    219: '在锥形区域内召唤生物（CONE_SUMMON）',
    220: '让玩家发言（PLAYER_TALK）',
    221: '沿螺旋线召唤生物（VORTEX_SUMMON）',
    222: '开始遭遇战（CU_ENCOUNTER_START）',
    223: '执行动作（DO_ACTION）',
    224: '停止攻击（ATTACK_STOP）',
    225: '设置 GUID（SET_GUID）',
    226: '通过脚本控制重生（SCRIPTED_SPAWN）',
    227: '设置缩放比例（SET_SCALE）',
    228: '呈放射状召唤生物（SUMMON_RADIAL）',
    229: '播放法术视觉效果（PLAY_SPELL_VISUAL）',
    230: '设置群组跟随（FOLLOW_GROUP）',
    231: '按目标设置朝向（SET_ORIENTATION_TARGET）',
    232: '开始沿路径点移动（WAYPOINT_START）',
    233: '随机选择路径（WAYPOINT_DATA_RANDOM）',
    234: '停止移动（MOVEMENT_STOP）',
    235: '暂停移动（MOVEMENT_PAUSE）',
    236: '恢复移动（MOVEMENT_RESUME）',
    237: '触发世界脚本事件（WORLD_SCRIPT）',
    238: '禁用奖励（DISABLE_REWARD）',
    239: '设置动画层级（SET_ANIM_TIER）',
    240: '设置对话菜单（SET_GOSSIP_MENU）',
    241: '召唤游戏对象组（SUMMON_GAMEOBJECT_GROUP）',
    242: '增加数据值（INC_DATA）',
  };
  static SmartParameterGroupConfig actionParameterConfig(
    int type, {
    int param2 = 0,
  }) {
    switch (type) {
      case 1:
        return _g(
          IntegerNumberFieldSpec('文本组 ID'),
          IntegerNumberFieldSpec('持续时间'),
          IntegerEnumFieldSpec(
            '使用动作目标',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('延迟'),
        );
      case 2:
        return _g(
          IntegerReferenceFieldSpec(
            '阵营模板 ID',
            reference: SmartParameterReference.factionTemplate,
          ),
        );
      case 3:
      case 43:
        return _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerReferenceFieldSpec(
            '模型 ID',
            reference: SmartParameterReference.creatureDisplay,
          ),
        );
      case 4:
        return _g(
          IntegerNumberFieldSpec('声音 ID'),
          IntegerEnumFieldSpec(
            '仅自身',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('距离'),
        );
      case 5:
      case 17:
        return _g(
          IntegerReferenceFieldSpec(
            'Emotes ID',
            reference: SmartParameterReference.emote,
          ),
        );
      case 6:
      case 15:
      case 26:
        return _g(
          IntegerReferenceFieldSpec(
            '任务 ID',
            reference: SmartParameterReference.quest,
          ),
        );
      case 7:
        return _g(
          IntegerReferenceFieldSpec(
            '任务 ID',
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            '直接添加',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 8:
        return _g(IntegerNumberFieldSpec('ReactState'));
      case 10:
        return _g(
          IntegerReferenceFieldSpec(
            'Emotes ID 1',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 2',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 3',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 4',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 5',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 6',
            reference: SmartParameterReference.emote,
          ),
        );
      case 11:
      case 85:
      case 134:
        return _g(
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            '施法标志',
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec('触发标志'),
          IntegerNumberFieldSpec('目标数量限制'),
        );
      case 12:
        return _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('临时召唤类型'),
          IntegerNumberFieldSpec('持续时间'),
          IntegerEnumFieldSpec(
            '攻击触发者',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '攻击所有者',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerFlagsFieldSpec(
            '召唤标志',
            flags: SmartScriptConstants.summonCreatureFlagItems,
          ),
        );
      case 13:
      case 14:
        return _g(
          IntegerNumberFieldSpec('增加仇恨率'),
          IntegerNumberFieldSpec('减少仇恨率'),
        );
      case 18:
      case 19:
        return _g(
          IntegerFlagsFieldSpec(
            param2 == 0 ? 'UnitFlags' : 'UnitFlags2',
            flags: param2 == 0
                ? CreatureFlags.unitFlagOptions
                : CreatureFlags.unitFlag2Options,
          ),
          IntegerEnumFieldSpec(
            '标志字段',
            options: const {0: 'UNIT_FIELD_FLAGS', 1: 'UNIT_FIELD_FLAGS_2'},
          ),
        );
      case 20:
        return _g(
          IntegerEnumFieldSpec(
            '允许自动攻击',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 21:
        return _g(
          IntegerEnumFieldSpec(
            '允许战斗移动',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 22:
        return _g(IntegerNumberFieldSpec('事件阶段'));
      case 23:
        return _g(
          IntegerNumberFieldSpec('增加阶段'),
          IntegerNumberFieldSpec('减少阶段'),
        );
      case 25:
        return _g(
          IntegerEnumFieldSpec(
            '播放表情',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 28:
        return _g(
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
          IntegerNumberFieldSpec('层数'),
        );
      case 29:
        return _g(
          IntegerNumberFieldSpec('距离'),
          IntegerNumberFieldSpec('角度'),
          IntegerReferenceFieldSpec(
            '结束生物 ID',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('Credit ID'),
          IntegerNumberFieldSpec('Credit 类型'),
          IntegerEnumFieldSpec('目标存活要求', options: const {0: '必须存活', 1: '允许死亡'}),
        );
      case 30:
        return _g(
          IntegerNumberFieldSpec('阶段 1'),
          IntegerNumberFieldSpec('阶段 2'),
          IntegerNumberFieldSpec('阶段 3'),
          IntegerNumberFieldSpec('阶段 4'),
          IntegerNumberFieldSpec('阶段 5'),
          IntegerNumberFieldSpec('阶段 6'),
        );
      case 31:
        return _g(
          IntegerNumberFieldSpec('最小阶段'),
          IntegerNumberFieldSpec('最大阶段'),
        );
      case 33:
        return _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
        );
      case 34:
        return _g(
          IntegerNumberFieldSpec('字段'),
          IntegerNumberFieldSpec('数据'),
          IntegerNumberFieldSpec('数据类型'),
        );
      case 35:
        return _g(IntegerNumberFieldSpec('字段'));
      case 36:
        return _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerEnumFieldSpec(
            '更新等级',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 37:
        return _g(IntegerNumberFieldSpec('延迟毫秒'));
      case 39:
        return _g(
          IntegerNumberFieldSpec('半径'),
          IntegerEnumFieldSpec(
            '播放表情',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 40:
        return _g(IntegerNumberFieldSpec('武器状态'));
      case 41:
        return _g(
          IntegerNumberFieldSpec('延迟'),
          IntegerNumberFieldSpec('强制刷新计时'),
          IntegerEnumFieldSpec(
            '从世界移除',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 42:
        return _g(
          IntegerNumberFieldSpec('最低生命值'),
          IntegerNumberFieldSpec('百分比'),
        );
      case 44:
        return _g(IntegerNumberFieldSpec('PhaseMask'));
      case 45:
      case 242:
        return _g(
          IntegerNumberFieldSpec('数据字段'),
          IntegerNumberFieldSpec(type == 242 ? '增量' : '数据值'),
        );
      case 46:
      case 89:
      case 114:
        return _g(IntegerNumberFieldSpec('距离'));
      case 47:
      case 48:
      case 59:
      case 61:
      case 102:
      case 103:
      case 117:
      case 207:
      case 211:
        return _g(
          IntegerEnumFieldSpec(
            '状态',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 50:
        return _g(
          IntegerReferenceFieldSpec(
            '游戏对象 ID',
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec('消失时间'),
          IntegerNumberFieldSpec('目标召唤'),
          IntegerNumberFieldSpec('召唤类型'),
        );
      case 52:
        return _g(
          IntegerReferenceFieldSpec(
            'TaxiPath ID',
            reference: SmartParameterReference.taxiPath,
          ),
        );
      case 53:
        return _g(
          IntegerNumberFieldSpec('强制移动'),
          IntegerNumberFieldSpec('护送路径 ID'),
          IntegerEnumFieldSpec(
            '重复',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            '任务 ID',
            reference: SmartParameterReference.quest,
          ),
          IntegerNumberFieldSpec('消失时间'),
          IntegerNumberFieldSpec('ReactState'),
        );
      case 54:
        return _g(IntegerNumberFieldSpec('暂停时间'));
      case 55:
        return _g(
          IntegerNumberFieldSpec('消失时间'),
          IntegerReferenceFieldSpec(
            '任务 ID',
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            '任务失败',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 56:
      case 57:
        return _g(
          IntegerReferenceFieldSpec(
            '物品 Entry',
            reference: SmartParameterReference.item,
          ),
          IntegerNumberFieldSpec('数量'),
        );
      case 58:
        return _g(
          IntegerNumberFieldSpec('AI 模板 ID'),
          IntegerNumberFieldSpec('参数 1'),
          IntegerNumberFieldSpec('参数 2'),
          IntegerNumberFieldSpec('参数 3'),
          IntegerNumberFieldSpec('参数 4'),
          IntegerNumberFieldSpec('参数 5'),
        );
      case 60:
        return _g(
          IntegerEnumFieldSpec(
            '飞行',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('速度'),
          IntegerEnumFieldSpec(
            '禁用重力',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 62:
        return _g(
          IntegerReferenceFieldSpec(
            '地图 ID',
            reference: SmartParameterReference.map,
          ),
        );
      case 63:
        return _g(
          IntegerNumberFieldSpec('计数器 ID'),
          IntegerNumberFieldSpec('值'),
          IntegerEnumFieldSpec(
            '重置',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '执行减法',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 64:
      case 100:
        return _g(IntegerNumberFieldSpec('目标列表 ID'));
      case 66:
        return _g(
          IntegerEnumFieldSpec(
            '立即转向',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '随机朝向',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('转向角度'),
        );
      case 67:
        return _g(
          IntegerNumberFieldSpec('定时事件 ID'),
          IntegerNumberFieldSpec('首次最短时间'),
          IntegerNumberFieldSpec('首次最长时间'),
          IntegerNumberFieldSpec('重复最短时间'),
          IntegerNumberFieldSpec('重复最长时间'),
          IntegerNumberFieldSpec('几率'),
        );
      case 68:
        return _g(IntegerNumberFieldSpec('Movie ID'));
      case 69:
        return _g(
          IntegerNumberFieldSpec('点 ID'),
          IntegerEnumFieldSpec(
            '运输坐标',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '受控移动',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('接触距离'),
          IntegerNumberFieldSpec('战斗距离'),
          IntegerEnumFieldSpec(
            '禁用强制终点',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 70:
        return _g(IntegerNumberFieldSpec('对象刷新时间'));
      case 71:
        return _g(
          IntegerNumberFieldSpec('装备 ID'),
          IntegerNumberFieldSpec('槽位掩码'),
          IntegerNumberFieldSpec('主手物品'),
          IntegerNumberFieldSpec('副手物品'),
          IntegerNumberFieldSpec('远程物品'),
        );
      case 73:
      case 74:
        return _g(IntegerNumberFieldSpec('定时事件 ID'));
      case 75:
        return _g(
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
        );
      case 79:
        return _g(IntegerNumberFieldSpec('距离'), IntegerNumberFieldSpec('角度'));
      case 80:
        return _g(
          IntegerNumberFieldSpec('定时列表 ID'),
          IntegerNumberFieldSpec('计时类型'),
          IntegerEnumFieldSpec(
            '允许覆盖',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 81:
      case 82:
      case 83:
        return _g(
          IntegerFlagsFieldSpec(
            'NPCFlags',
            flags: CreatureFlags.npcFlagOptions,
          ),
        );
      case 84:
        return _g(
          IntegerNumberFieldSpec('文本组 ID'),
          IntegerNumberFieldSpec('持续时间'),
        );
      case 86:
        return _g(
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            '施法标志',
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerEnumFieldSpec(
            '施法目标类型',
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec('施法参数 1'),
          IntegerNumberFieldSpec('施法参数 2'),
          IntegerNumberFieldSpec('施法参数 3'),
        );
      case 87:
        return _g(
          IntegerNumberFieldSpec('动作列表 1'),
          IntegerNumberFieldSpec('动作列表 2'),
          IntegerNumberFieldSpec('动作列表 3'),
          IntegerNumberFieldSpec('动作列表 4'),
          IntegerNumberFieldSpec('动作列表 5'),
          IntegerNumberFieldSpec('动作列表 6'),
        );
      case 88:
        return _g(
          IntegerNumberFieldSpec('最小动作 ID'),
          IntegerNumberFieldSpec('最大动作 ID'),
        );
      case 90:
      case 91:
        return _g(
          IntegerNumberFieldSpec('单位字节值'),
          IntegerNumberFieldSpec('字段类型'),
        );
      case 92:
        return _g(
          IntegerEnumFieldSpec(
            '包含延迟法术',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
          IntegerEnumFieldSpec(
            '包含瞬发法术',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 93:
        return _g(IntegerNumberFieldSpec('自定义动画 ID'));
      case 94:
      case 95:
      case 96:
        return _g(
          IntegerFlagsFieldSpec(
            'DynamicFlags',
            flags: CreatureFlags.dynamicFlagOptions,
          ),
        );
      case 97:
        return _g(
          IntegerNumberFieldSpec('水平速度'),
          IntegerNumberFieldSpec('垂直速度'),
          IntegerEnumFieldSpec(
            '自身跳跃',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 98:
        return _g(
          IntegerReferenceFieldSpec(
            'GossipMenu ID',
            reference: SmartParameterReference.gossipMenu,
          ),
          IntegerReferenceFieldSpec(
            'NpcText ID',
            reference: SmartParameterReference.npcText,
          ),
        );
      case 99:
      case 118:
        return _g(IntegerNumberFieldSpec(type == 99 ? 'LootState' : 'GOState'));
      case 101:
        return _g(IntegerNumberFieldSpec('生成位置'));
      case 104:
      case 105:
      case 106:
        return _g(
          IntegerFlagsFieldSpec(
            '对象标志',
            flags: GameObjectConstants.gameObjectFlagItems,
          ),
        );
      case 107:
        return _g(
          IntegerNumberFieldSpec('生物组 ID'),
          IntegerEnumFieldSpec(
            '攻击触发者',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '攻击所有者',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 108:
      case 109:
      case 110:
        return _g(
          IntegerNumberFieldSpec('资源类型'),
          IntegerNumberFieldSpec('资源值'),
        );
      case 111:
      case 112:
        return _g(IntegerNumberFieldSpec('游戏事件 ID'));
      case 113:
        return _g(
          IntegerReferenceFieldSpec(
            '路径 ID 1',
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            '路径 ID 2',
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            '重复',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('强制移动'),
          IntegerNumberFieldSpec('路径来源'),
        );
      case 115:
        return _g(
          IntegerNumberFieldSpec('声音 ID 1'),
          IntegerNumberFieldSpec('声音 ID 2'),
          IntegerNumberFieldSpec('声音 ID 3'),
          IntegerNumberFieldSpec('声音 ID 4'),
          IntegerEnumFieldSpec(
            '仅自身',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('距离'),
        );
      case 116:
        return _g(IntegerNumberFieldSpec('尸体延迟'));
      case 121:
        return _g(IntegerNumberFieldSpec('视野距离'));
      case 122:
        return _g(IntegerNumberFieldSpec('逃跑时间'));
      case 123:
        return _g(
          IntegerNumberFieldSpec('增加仇恨'),
          IntegerNumberFieldSpec('减少仇恨'),
        );
      case 124:
        return _g(
          IntegerNumberFieldSpec('装备 ID'),
          IntegerEnumFieldSpec(
            '强制加载',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 125:
        return _g(
          IntegerNumberFieldSpec('最小定时 ID'),
          IntegerNumberFieldSpec('最大定时 ID'),
        );
      case 131:
        return _g(
          IntegerNumberFieldSpec('SpawnGroup ID'),
          IntegerEnumFieldSpec(
            '忽略刷新',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '强制',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 132:
        return _g(
          IntegerNumberFieldSpec('SpawnGroup ID'),
          IntegerEnumFieldSpec(
            '删除重生计时',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 135:
        return _g(
          IntegerReferenceFieldSpec(
            'Cinematic ID',
            reference: SmartParameterReference.cinematicSequence,
          ),
        );
      case 136:
        return _g(
          IntegerNumberFieldSpec('移动类型'),
          IntegerNumberFieldSpec('速度整数部分'),
          IntegerNumberFieldSpec('速度小数部分'),
        );
      case 142:
        return _g(IntegerNumberFieldSpec('生命百分比'));
      case 201:
        return _g(
          IntegerNumberFieldSpec('点 ID'),
          IntegerEnumFieldSpec(
            '禁用强制终点',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 204:
        return _g(IntegerNumberFieldSpec('单位移动标志'));
      case 205:
        return _g(IntegerNumberFieldSpec('战斗距离'));
      case 208:
      case 209:
        return _g(
          IntegerNumberFieldSpec('免疫类型'),
          IntegerNumberFieldSpec('免疫 ID'),
          IntegerNumberFieldSpec('值'),
        );
      case 212:
        return _g(
          IntegerEnumFieldSpec(
            '停止移动',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '移动过期',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 216:
        return _g(
          IntegerNumberFieldSpec('声音 ID'),
          IntegerEnumFieldSpec(
            '仅自身',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('音乐类型'),
        );
      case 217:
        return _g(
          IntegerNumberFieldSpec('声音 ID 1'),
          IntegerNumberFieldSpec('声音 ID 2'),
          IntegerNumberFieldSpec('声音 ID 3'),
          IntegerNumberFieldSpec('声音 ID 4'),
          IntegerEnumFieldSpec(
            '仅自身',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('音乐类型'),
        );
      case 218:
        return _g(
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            '施法标志',
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec('BasePoint 0'),
          IntegerNumberFieldSpec('BasePoint 1'),
          IntegerNumberFieldSpec('BasePoint 2'),
        );
      case 219:
        return _g(
          IntegerReferenceFieldSpec(
            '召唤生物 ID',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('持续时间'),
          IntegerNumberFieldSpec('环间距'),
          IntegerNumberFieldSpec('召唤间距'),
          IntegerNumberFieldSpec('锥体长度'),
          IntegerNumberFieldSpec('锥体角度'),
        );
      case 220:
        return _g(
          IntegerNumberFieldSpec('系统文本 ID'),
          IntegerEnumFieldSpec(
            '喊话',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 221:
        return _g(
          IntegerReferenceFieldSpec(
            '召唤生物 ID',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('持续时间'),
          IntegerNumberFieldSpec('螺旋 A'),
          IntegerNumberFieldSpec('螺旋 K'),
          IntegerNumberFieldSpec('最大范围'),
          IntegerNumberFieldSpec('Phi 增量'),
        );
      case 223:
        return _g(
          IntegerNumberFieldSpec('Action ID'),
          IntegerEnumFieldSpec(
            '负值',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '副本目标',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 225:
        return _g(
          IntegerEnumFieldSpec(
            '使用触发者 ID',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('索引'),
        );
      case 226:
        return _g(
          IntegerEnumFieldSpec(
            '状态',
            options: const {0: '禁用重生', 1: '立即重生一次', 2: '启用重生'},
          ),
          IntegerNumberFieldSpec('生成最短时间'),
          IntegerNumberFieldSpec('生成最长时间'),
          IntegerNumberFieldSpec('刷新延迟'),
          IntegerNumberFieldSpec('尸体延迟'),
          IntegerEnumFieldSpec(
            '不消失',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 227:
        return _g(IntegerNumberFieldSpec('缩放值'));
      case 228:
        return _g(
          IntegerReferenceFieldSpec(
            '召唤生物 ID',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('持续时间'),
          IntegerNumberFieldSpec('重复次数'),
          IntegerNumberFieldSpec('起始角度'),
          IntegerNumberFieldSpec('步进角度'),
          IntegerNumberFieldSpec('距离'),
        );
      case 229:
        return _g(IntegerNumberFieldSpec('法术视觉 ID'));
      case 230:
        return _g(
          IntegerEnumFieldSpec(
            '跟随状态',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('跟随类型'),
          IntegerNumberFieldSpec('距离'),
        );
      case 231:
        return _g(
          IntegerNumberFieldSpec('朝向模式'),
          IntegerEnumFieldSpec(
            '目标类型',
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec('目标参数 1'),
          IntegerNumberFieldSpec('目标参数 2'),
          IntegerNumberFieldSpec('目标参数 3'),
          IntegerNumberFieldSpec('目标参数 4'),
        );
      case 232:
        return _g(
          IntegerReferenceFieldSpec(
            '路径 ID',
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            '重复',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('路径来源'),
        );
      case 233:
        return _g(
          IntegerReferenceFieldSpec(
            '路径 ID 1',
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            '路径 ID 2',
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            '重复',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 235:
        return _g(IntegerNumberFieldSpec('暂停时间'));
      case 236:
        return _g(IntegerNumberFieldSpec('覆盖计时器'));
      case 237:
        return _g(
          IntegerNumberFieldSpec('脚本事件 ID'),
          IntegerNumberFieldSpec('参数'),
        );
      case 238:
        return _g(
          IntegerEnumFieldSpec(
            '禁用声望奖励',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '禁用掉落奖励',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 239:
        return _g(IntegerNumberFieldSpec('动画层级'));
      case 240:
        return _g(
          IntegerReferenceFieldSpec(
            'GossipMenu ID',
            reference: SmartParameterReference.gossipMenu,
          ),
        );
      case 241:
        return _g(IntegerNumberFieldSpec('游戏对象组 ID'));
      default:
        return _none;
    }
  }

  static SmartParameterGroupConfig eventParameterConfig(int type) {
    if (_minMaxRepeatEvents.contains(type)) {
      final percent = const {2, 3, 12, 18}.contains(type);
      final hasParam5 = const {9, 32, 67, 74, 105, 106, 110}.contains(type);
      final hasParam6 = const {9, 67, 74, 105, 106, 110}.contains(type);
      return _g(
        IntegerNumberFieldSpec(percent ? '最小百分比' : '最小值'),
        IntegerNumberFieldSpec(percent ? '最大百分比' : '最大值'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
        hasParam5
            ? IntegerNumberFieldSpec(
                type == 32
                    ? '生命百分比阈值'
                    : type == 74
                    ? '生命百分比'
                    : type == 110
                    ? '距离'
                    : '范围最小值',
              )
            : _unused,
        hasParam6
            ? type == 110
                  ? IntegerEnumFieldSpec(
                      '反向',
                      options: SmartScriptConstants.smartBooleanOptions,
                    )
                  : IntegerNumberFieldSpec(type == 74 ? '半径' : '范围最大值')
            : _unused,
      );
    }
    return switch (type) {
      5 => _g(
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
        IntegerEnumFieldSpec(
          '仅玩家',
          options: SmartScriptConstants.smartBooleanOptions,
        ),
        IntegerReferenceFieldSpec(
          '生物 Entry',
          reference: SmartParameterReference.creature,
        ),
      ),
      8 || 31 => _g(
        IntegerReferenceFieldSpec(
          '法术 ID',
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec('法术学派掩码'),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      10 || 26 => _g(
        IntegerEnumFieldSpec(
          '敌对模式',
          options: SmartScriptConstants.losHostilityOptions,
        ),
        IntegerNumberFieldSpec('最大距离'),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
        IntegerEnumFieldSpec(
          '仅玩家',
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      11 => _g(
        IntegerEnumFieldSpec(
          '重生条件',
          options: SmartScriptConstants.respawnConditionOptions,
        ),
        IntegerReferenceFieldSpec(
          '地图 ID',
          reference: SmartParameterReference.map,
        ),
        IntegerReferenceFieldSpec(
          '区域 ID',
          reference: SmartParameterReference.area,
        ),
      ),
      13 => _g(
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
        IntegerReferenceFieldSpec(
          '法术 ID',
          reference: SmartParameterReference.spell,
        ),
      ),
      14 => _g(
        IntegerNumberFieldSpec('生命缺口'),
        IntegerNumberFieldSpec('半径'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
      ),
      15 => _g(
        IntegerNumberFieldSpec('半径'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
      ),
      16 => _g(
        IntegerReferenceFieldSpec(
          '法术 ID',
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec('半径'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
        IntegerEnumFieldSpec(
          '仅战斗中',
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      17 || 35 || 82 || 107 => _g(
        IntegerReferenceFieldSpec(
          '生物 Entry',
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      19 || 20 => _g(
        IntegerReferenceFieldSpec(
          '任务 ID',
          reference: SmartParameterReference.quest,
        ),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      22 => _g(
        IntegerReferenceFieldSpec(
          '文本表情 ID',
          reference: SmartParameterReference.textEmote,
        ),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      23 || 24 => _g(
        IntegerReferenceFieldSpec(
          '法术 ID',
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec('层数'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
      ),
      27 || 28 => _g(
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      29 => _g(
        IntegerEnumFieldSpec(
          '移除时触发',
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      34 => _g(
        IntegerNumberFieldSpec('移动类型'),
        IntegerNumberFieldSpec('点 ID'),
        IntegerReferenceFieldSpec(
          '路径 ID',
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      38 => _g(
        IntegerNumberFieldSpec('数据 ID'),
        IntegerNumberFieldSpec('值'),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      39 || 40 || 55 || 56 || 57 || 58 => _g(
        IntegerNumberFieldSpec('点 ID'),
        IntegerNumberFieldSpec('护送路径 ID'),
      ),
      108 || 109 => _g(
        IntegerNumberFieldSpec('点 ID'),
        IntegerReferenceFieldSpec(
          '路径 ID',
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      42 => _g(
        IntegerReferenceFieldSpec(
          '生物 Entry',
          reference: SmartParameterReference.creature,
        ),
      ),
      44 => _g(IntegerNumberFieldSpec('点 ID')),
      45 => _g(
        IntegerNumberFieldSpec('阵营'),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      46 => _g(IntegerNumberFieldSpec('区域触发 ID')),
      52 => _g(
        IntegerNumberFieldSpec('文本组 ID'),
        IntegerReferenceFieldSpec(
          '生物 Entry',
          reference: SmartParameterReference.creature,
        ),
      ),
      59 => _g(IntegerNumberFieldSpec('定时事件 ID')),
      62 => _g(
        IntegerReferenceFieldSpec(
          '菜单 ID',
          reference: SmartParameterReference.gossipMenu,
        ),
        IntegerNumberFieldSpec('Action ID'),
      ),
      64 => _g(
        IntegerEnumFieldSpec(
          '过滤方式',
          options: SmartScriptConstants.gossipHelloFilterOptions,
        ),
      ),
      66 => _g(
        IntegerFlagsFieldSpec(
          '事件阶段掩码',
          flags: SmartScriptConstants.eventPhaseFlagItems,
        ),
      ),
      68 || 69 => _g(IntegerNumberFieldSpec('游戏事件 ID')),
      70 => _g(IntegerNumberFieldSpec('GO 状态')),
      71 => _g(IntegerNumberFieldSpec('事件 ID')),
      72 => _g(
        IntegerNumberFieldSpec('事件 ID'),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      75 => _g(
        IntegerNumberFieldSpec('生物 GUID'),
        IntegerReferenceFieldSpec(
          '生物 Entry',
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec('距离'),
        IntegerNumberFieldSpec('重复时间'),
      ),
      76 => _g(
        IntegerNumberFieldSpec('游戏对象 GUID'),
        IntegerReferenceFieldSpec(
          '游戏对象 ID',
          reference: SmartParameterReference.gameObject,
        ),
        IntegerNumberFieldSpec('距离'),
        IntegerNumberFieldSpec('重复时间'),
      ),
      77 => _g(
        IntegerNumberFieldSpec('计数器 ID'),
        IntegerNumberFieldSpec('值'),
        IntegerNumberFieldSpec('冷却最短时间'),
        IntegerNumberFieldSpec('冷却最长时间'),
      ),
      101 => _g(
        IntegerNumberFieldSpec('最少玩家数'),
        IntegerNumberFieldSpec('半径'),
        IntegerNumberFieldSpec('首次时间'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
      ),
      102 => _g(
        IntegerNumberFieldSpec('最多玩家数'),
        IntegerNumberFieldSpec('半径'),
        IntegerNumberFieldSpec('首次时间'),
        IntegerNumberFieldSpec('重复最短时间'),
        IntegerNumberFieldSpec('重复最长时间'),
      ),
      103 || 104 => _g(
        IntegerEnumFieldSpec(
          '单位类型',
          options: SmartScriptConstants.nearUnitTypeOptions,
        ),
        IntegerNumberFieldSpec('Entry'),
        IntegerNumberFieldSpec('数量'),
        IntegerNumberFieldSpec('范围'),
        IntegerNumberFieldSpec('计时器'),
      ),
      _ => _none,
    };
  }

  static Map<int, String> eventTypesForSource(int sourceType) {
    if (sourceType == 9) return SmartScriptConstants.eventTypes;
    final allowed = switch (sourceType) {
      0 => _creatureEvents,
      1 => _gameObjectEvents,
      2 => const <int>{46, 61},
      _ => const <int>{},
    };
    return Map.unmodifiable(
      Map.fromEntries(
        SmartScriptConstants.eventTypes.entries.where(
          (entry) => allowed.contains(entry.key),
        ),
      ),
    );
  }

  /// Whether [spec] is the unused-slot sentinel.
  static bool isUnused(IntegerFieldSpec<SmartParameterReference> spec) =>
      identical(spec, _unused);

  static SmartParameterGroupConfig targetParameterConfig(int type) =>
      switch (type) {
        3 || 4 || 5 || 6 => _g(
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '仅玩家',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('资源类型 + 1'),
          IntegerReferenceFieldSpec(
            '缺少的光环',
            reference: SmartParameterReference.spell,
          ),
        ),
        9 => _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('最小距离'),
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '存活状态',
            options: SmartScriptConstants.livingStateOptions,
          ),
        ),
        10 => _g(
          IntegerNumberFieldSpec('生物 GUID'),
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
        ),
        11 => _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '存活状态',
            options: SmartScriptConstants.livingStateOptions,
          ),
        ),
        12 => _g(IntegerNumberFieldSpec('已存储目标 ID')),
        13 => _g(
          IntegerReferenceFieldSpec(
            '游戏对象 ID',
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec('最小距离'),
          IntegerNumberFieldSpec('最大距离'),
        ),
        14 => _g(
          IntegerNumberFieldSpec('游戏对象 GUID'),
          IntegerReferenceFieldSpec(
            '游戏对象 ID',
            reference: SmartParameterReference.gameObject,
          ),
        ),
        15 => _g(
          IntegerReferenceFieldSpec(
            '游戏对象 ID',
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec('最大距离'),
        ),
        16 => _g(
          IntegerEnumFieldSpec(
            '包含宠物',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        17 => _g(
          IntegerNumberFieldSpec('最小距离'),
          IntegerNumberFieldSpec('最大距离'),
          IntegerNumberFieldSpec('最大数量'),
        ),
        18 || 21 => _g(IntegerNumberFieldSpec('最大距离')),
        19 => _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '死亡目标',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        20 => _g(
          IntegerReferenceFieldSpec(
            '游戏对象 ID',
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '仅已生成',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        23 => _g(
          IntegerEnumFieldSpec(
            '控制/所有者',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        24 => _g(IntegerNumberFieldSpec('最大距离')),
        25 || 26 => _g(
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '仅玩家',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        28 => _g(
          IntegerNumberFieldSpec('最大距离'),
          IntegerEnumFieldSpec(
            '仅玩家',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            '要求视线',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('最小距离'),
        ),
        29 => _g(IntegerNumberFieldSpec('座位编号')),
        201 => _g(
          IntegerReferenceFieldSpec(
            '法术 ID',
            reference: SmartParameterReference.spell,
          ),
          IntegerEnumFieldSpec(
            '反向',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec('最大距离'),
          IntegerNumberFieldSpec('最小距离'),
        ),
        202 => _g(
          IntegerNumberFieldSpec('范围'),
          IntegerNumberFieldSpec('数量'),
          IntegerEnumFieldSpec(
            '以自身为中心',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        203 => _g(
          IntegerNumberFieldSpec('最大范围'),
          IntegerFlagsFieldSpec(
            '职责掩码',
            flags: SmartScriptConstants.targetRoleFlagItems,
          ),
          IntegerNumberFieldSpec('结果数量'),
        ),
        204 => _g(
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
        ),
        205 => _g(
          IntegerNumberFieldSpec('存储索引'),
          IntegerEnumFieldSpec(
            '对象类型',
            options: SmartScriptConstants.instanceStorageTypeOptions,
          ),
        ),
        206 => _g(
          IntegerEnumFieldSpec(
            '编队目标',
            options: SmartScriptConstants.formationTargetTypeOptions,
          ),
          IntegerReferenceFieldSpec(
            '生物 Entry',
            reference: SmartParameterReference.creature,
          ),
          IntegerEnumFieldSpec(
            '排除自身',
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        ),
        207 => _g(
          IntegerEnumFieldSpec('实体类型', options: const {1: '生物', 2: '游戏对象'}),
          IntegerNumberFieldSpec('条目 ID'),
          IntegerNumberFieldSpec('最大距离'),
        ),
        _ => _none,
      };

  static SmartParameterGroupConfig _g(
    IntegerFieldSpec<SmartParameterReference> p1, [
    IntegerFieldSpec<SmartParameterReference> p2 = _unused,
    IntegerFieldSpec<SmartParameterReference> p3 = _unused,
    IntegerFieldSpec<SmartParameterReference> p4 = _unused,
    IntegerFieldSpec<SmartParameterReference> p5 = _unused,
    IntegerFieldSpec<SmartParameterReference> p6 = _unused,
  ]) => SmartParameterGroupConfig(p1, p2, p3, p4, p5, p6);
}
