(() => {
  'use strict';

  /**
   * Real screenshot override configuration.
   * Drop real screenshots into ./assets/screenshots/ and fill relative paths here
   * (e.g. workbench: './assets/screenshots/workbench.png') to replace the mock view.
   */
  const SCREENSHOTS_CONFIG = {
    workbench: '',
    agent: '',
    health: '',
    mpq: ''
  };

  const REPO = 'CalsRanna/foxy';

  const PRESET_LABELS = {
    foxy: '狐橙暖石',
    stormwind: '暴风城',
    orgrimmar: '奥格瑞玛',
    emerald: '翡翠梦境',
    dalaran: '达拉然'
  };

  /* Interactive sample records for Scene 1 (Where Used + v1.5.2 spawn instances) */
  const WORKBENCH_RECORDS = [
    {
      id: '#138420',
      name: '巫妖王（冰冠堡垒刷新实例）',
      nameClass: 'w-q5',
      table: 'creature',
      summary: '地图 631 · 路径点 #1384200 · 实例 SmartAI',
      refTitle: '引用查询 · creature #138420',
      refCount: '4 表 · 6 引用',
      refNote: 'v1.5.2 支持直接追踪生物实例的编队、刷新池、世界事件与实例级 SmartAI（-GUID）。',
      refs: [
        { table: 'creature_formations', col: 'leaderGUID', label: '#138420 冰冠王座护卫编队', go: '编队 →' },
        { table: 'waypoint_data', col: 'id (Path)', label: '路径 #1384200 · 14 节点', go: '路径点 →' },
        { table: 'smart_scripts', col: 'entryorguid (-138420)', label: '实例专属脚本 · 3 条事件', go: '脚本 →' },
        { table: 'pool_creature', col: 'guid', label: '刷新池 #9012 冰冠首领', go: '刷新池 →' }
      ]
    },
    {
      id: '#49623',
      name: '影之哀伤',
      nameClass: 'w-q5',
      table: 'item_template',
      summary: '装等 284 · 双手斧 · *_locale 中文优先',
      refTitle: '引用查询 · item_template #49623',
      refCount: '3 表 · 5 引用',
      refNote: '基于 ReferenceGraph 只读反查世界库与已导入 DBC，按表分组展示命中列并一键直达。',
      refs: [
        { table: 'quest_template', col: 'RewardItem1', label: '#24748 影之哀伤', go: '任务 →' },
        { table: 'creature_loot_template', col: 'Item', label: '#36597 巫妖王 (25H)', go: '掉落 →' },
        { table: 'foxy.dbc_item', col: 'ID · 已同步', label: 'DisplayID #65595', go: 'DBC →' }
      ]
    },
    {
      id: '#50730',
      name: '格罗萨格，白银之手骑士团圣剑',
      nameClass: 'w-q4',
      table: 'item_template',
      summary: '装等 284 · 双手剑 · 巫妖王掉落',
      refTitle: '引用查询 · item_template #50730',
      refCount: '3 表 · 4 引用',
      refNote: '掉落模板支持共用模板反查，区分物品 ID 与引用掉落行，概率统一两位小数。',
      refs: [
        { table: 'reference_loot_template', col: 'Item', label: '引用掉落 #34342 (25H 武器)', go: '引用掉落 →' },
        { table: 'disenchant_loot_template', col: 'Entry', label: '分解模板 #65 (深渊水晶)', go: '分解 →' },
        { table: 'foxy.dbc_item_display_info', col: 'ID', label: '外观模型 #65118', go: '外观 →' }
      ]
    },
    {
      id: '#19019',
      name: '雷霆之怒，逐风者的祝福之剑',
      nameClass: 'w-q5',
      table: 'item_template',
      summary: '装等 80 · 单手剑 · 任务链奖励',
      refTitle: '引用查询 · item_template #19019',
      refCount: '3 表 · 3 引用',
      refNote: '按 Ctrl+L 可将当前记录关键字段摘要直接挂载给「博学者」提问。',
      refs: [
        { table: 'quest_template', col: 'RewardItem1', label: '#7786 雷霆之怒，逐风者的祝福之剑', go: '任务 →' },
        { table: 'foxy.dbc_spell', col: 'ID #21992', label: '触发效果：雷霆之怒', go: '法术 →' },
        { table: 'foxy.dbc_achievement', col: 'Criteria', label: '光辉事迹：雷霆之怒', go: '成就 →' }
      ]
    },
    {
      id: '#43102',
      name: '冰冻宝珠',
      nameClass: 'w-q3',
      table: 'item_template',
      summary: '装等 80 · 商业商品 · 商人/掉落复用',
      refTitle: '引用查询 · item_template #43102',
      refCount: '4 表 · 19 引用',
      refNote: '展示前 50 条命中记录预览，未导入 DBC 表自动跳过并提示，不阻塞查询。',
      refs: [
        { table: 'npc_vendor', col: 'item', label: '#40160 佛洛佐（达拉然）', go: '商人 →' },
        { table: 'creature_loot_template', col: 'Item', label: '英雄地下城尾王 · 16 处', go: '掉落 →' },
        { table: 'foxy.dbc_item_extended_cost', col: 'ItemID1', label: '扩展购买条件 #2894', go: '兑换 →' }
      ]
    }
  ];

  const HEALTH_ISSUES = [
    { kind: 'broken', tag: '断链', badgeClass: 'w-badge-err', target: 'npc_vendor #29611', reason: '商品引用了不存在的物品 ID 99001', action: '前往 · 问博学者' },
    { kind: 'broken', tag: '断链', badgeClass: 'w-badge-err', target: 'creature #138420', reason: '附加属性关联路径 #1384200 缺少路径点记录', action: '前往 · 问博学者' },
    { kind: 'chance', tag: '概率', badgeClass: 'w-badge-warn', target: 'creature_loot #36597', reason: 'GroupId=2 掉落分组概率合计 115.00%（超 100%）', action: '前往 · 问博学者' },
    { kind: 'dbc', tag: 'DBC', badgeClass: 'w-badge-warn', target: 'item_template #50912', reason: '物品尚未同步至 Item.dbc，客户端将显示红问号', action: '导出 DBC →' }
  ];

  /* Exact 8 FeatureDomains & 55 RouterMenu modules extracted from packages/foxy */
  const DOMAINS = [
    { id: 'all', label: '全部模块' },
    { id: 'item', label: '物品与装备' },
    { id: 'world', label: '世界与活动' },
    { id: 'loot', label: '掉落模板' },
    { id: 'creature', label: '生物与 NPC' },
    { id: 'dialogue', label: '对话与文本' },
    { id: 'spell', label: '法术与技能' },
    { id: 'quest', label: '任务系统' },
    { id: 'rule', label: '脚本与规则' }
  ];

  const MODULES = [
    // creature (6)
    { title: '生物模板', table: 'creature_template', domain: 'creature', dbc: false },
    { title: '生物实例', table: 'creature', domain: 'creature', dbc: false },
    { title: '训练师', table: 'trainer', domain: 'creature', dbc: false },
    { title: '生物台词', table: 'creature_text', domain: 'creature', dbc: false },
    { title: '路径点', table: 'waypoint_data', domain: 'creature', dbc: false },
    { title: 'NPC 商人', table: 'npc_vendor', domain: 'creature', dbc: false },
    // item (12)
    { title: '物品模板', table: 'item_template', domain: 'item', dbc: false },
    { title: '扩展购买条件', table: 'foxy.dbc_item_extended_cost', domain: 'item', dbc: true },
    { title: '装备属性分配', table: 'foxy.dbc_scaling_stat_distribution', domain: 'item', dbc: true },
    { title: '宝石属性', table: 'foxy.dbc_gem_properties', domain: 'item', dbc: true },
    { title: '雕文属性', table: 'foxy.dbc_glyph_properties', domain: 'item', dbc: true },
    { title: '货币', table: 'foxy.dbc_currency_types', domain: 'item', dbc: true },
    { title: '装备成长数值', table: 'foxy.dbc_scaling_stat_values', domain: 'item', dbc: true },
    { title: '套装', table: 'foxy.dbc_item_set', domain: 'item', dbc: true },
    { title: '物品随机附魔', table: 'item_enchantment_template', domain: 'item', dbc: false },
    { title: '随机属性', table: 'foxy.dbc_item_random_properties', domain: 'item', dbc: true },
    { title: '随机后缀', table: 'foxy.dbc_item_random_suffix', domain: 'item', dbc: true },
    { title: '物品外观', table: 'foxy.dbc_item_display_info', domain: 'item', dbc: true },
    // quest (4)
    { title: '任务模板', table: 'quest_template', domain: 'quest', dbc: false },
    { title: '任务声望', table: 'foxy.dbc_quest_faction_reward', domain: 'quest', dbc: true },
    { title: '任务分类', table: 'foxy.dbc_quest_sort', domain: 'quest', dbc: true },
    { title: '任务类型', table: 'foxy.dbc_quest_info', domain: 'quest', dbc: true },
    // spell (5)
    { title: '法术', table: 'foxy.dbc_spell', domain: 'spell', dbc: true },
    { title: '物品附魔', table: 'foxy.dbc_spell_item_enchantment', domain: 'spell', dbc: true },
    { title: '天赋', table: 'foxy.dbc_talent', domain: 'spell', dbc: true },
    { title: '技能线', table: 'foxy.dbc_skill_line', domain: 'spell', dbc: true },
    { title: '法术组叠加规则', table: 'spell_group_stack_rules', domain: 'spell', dbc: false },
    // loot (8)
    { title: '引用掉落模板', table: 'reference_loot_template', domain: 'loot', dbc: false },
    { title: '分解掉落', table: 'disenchant_loot_template', domain: 'loot', dbc: false },
    { title: '钓鱼掉落', table: 'fishing_loot_template', domain: 'loot', dbc: false },
    { title: '邮件掉落', table: 'mail_loot_template', domain: 'loot', dbc: false },
    { title: '生物击杀掉落', table: 'creature_loot_template', domain: 'loot', dbc: false },
    { title: '偷窃掉落', table: 'pickpocketing_loot_template', domain: 'loot', dbc: false },
    { title: '剥皮掉落', table: 'skinning_loot_template', domain: 'loot', dbc: false },
    { title: '游戏对象掉落', table: 'gameobject_loot_template', domain: 'loot', dbc: false },
    // world (11)
    { title: '游戏对象模板', table: 'gameobject_template', domain: 'world', dbc: false },
    { title: '游戏对象实例', table: 'gameobject', domain: 'world', dbc: false },
    { title: '出生信息', table: 'playercreateinfo', domain: 'world', dbc: false },
    { title: '区域', table: 'foxy.dbc_area_table', domain: 'world', dbc: true },
    { title: '成就', table: 'foxy.dbc_achievement', domain: 'world', dbc: true },
    { title: '传送点', table: 'game_tele', domain: 'world', dbc: false },
    { title: '阵营', table: 'foxy.dbc_faction', domain: 'world', dbc: true },
    { title: '阵营模板', table: 'foxy.dbc_faction_template', domain: 'world', dbc: true },
    { title: '刷新池', table: 'pool_template', domain: 'world', dbc: false },
    { title: '节日', table: 'foxy.dbc_holidays', domain: 'world', dbc: true },
    { title: '世界事件', table: 'game_event', domain: 'world', dbc: false },
    // dialogue (6)
    { title: '对话菜单', table: 'gossip_menu', domain: 'dialogue', dbc: false },
    { title: '页面文本', table: 'page_text', domain: 'dialogue', dbc: false },
    { title: '表情文本', table: 'foxy.dbc_emotes_text', domain: 'dialogue', dbc: true },
    { title: 'NPC 文本', table: 'npc_text', domain: 'dialogue', dbc: false },
    { title: '广播文本', table: 'broadcast_text', domain: 'dialogue', dbc: false },
    { title: '对话选项', table: 'gossip_menu_option', domain: 'dialogue', dbc: false },
    // rule (3)
    { title: 'SmartAI 脚本', table: 'smart_scripts', domain: 'rule', dbc: false },
    { title: '条件', table: 'conditions', domain: 'rule', dbc: false },
    { title: '全局禁用', table: 'disables', domain: 'rule', dbc: false }
  ];

  /* Offline snapshot fallback (kept up-to-date with v1.5.2 & latest Nightly) */
  let latestStable = {
    version: 'v1.5.2',
    date: '2026-12-24',
    file: 'foxy-1.5.2.zip',
    size: '25.4 MB',
    sha256: 'f85a642500e72ca9869a864c558aca4750d43e92a9f73e971c1f06d74be196c7',
    downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.2/foxy-1.5.2.zip',
    releaseUrl: 'https://github.com/CalsRanna/foxy/releases/latest',
    summary: '新增生物/物体实例、编队、路径点与更新渠道切换'
  };

  let latestNightly = {
    title: 'Nightly · 20261226-ee74405',
    date: '2026-12-26',
    file: 'foxy-nightly-20261226-ee74405.zip',
    size: '25.4 MB',
    downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/nightly/foxy-nightly-20261226-ee74405.zip'
  };

  let checksums = [
    { version: 'v1.5.2', channel: 'stable', tag: '最新稳定版', date: '2026-12-24', file: 'foxy-1.5.2.zip', size: '25.4 MB', sha256: 'f85a642500e72ca9869a864c558aca4750d43e92a9f73e971c1f06d74be196c7', url: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.2/foxy-1.5.2.zip' },
    { version: 'v1.5.2', channel: 'stable', tag: '更新元数据', date: '2026-12-24', file: 'latest.yaml', size: '8.9 KB', sha256: 'addd5f95d255a31f3e0a2b639f12956386cbef418804339a3c782fceb4f5aa0e', url: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.2/latest.yaml' },
    { version: 'nightly', channel: 'nightly', tag: '每日构建 · ee74405', date: '2026-12-26', file: 'foxy-nightly-20261226-ee74405.zip', size: '25.4 MB', sha256: 'e1734e9a21dd9735e18778756573a01467dbc4ceedfa4fc0a64e90d4c6f1b1bc', url: 'https://github.com/CalsRanna/foxy/releases/download/nightly/foxy-nightly-20261226-ee74405.zip' },
    { version: 'nightly', channel: 'nightly', tag: 'Nightly 元数据', date: '2026-12-26', file: 'nightly.yaml', size: '2.9 KB', sha256: 'c40b7b38fa42422cc2da02c4167af2ee747d27c9c9077cc63675757467df84d2', url: 'https://github.com/CalsRanna/foxy/releases/download/nightly/nightly.yaml' },
    { version: 'v1.5.1', channel: 'stable', tag: '稳定版', date: '2026-12-21', file: 'foxy-1.5.1.zip', size: '25.3 MB', sha256: '02b59f1e21163090e3b8f80c0b30f28fe4dab4ba5320dec396cdb24eea0b1625', url: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.1/foxy-1.5.1.zip' },
    { version: 'v1.5.0', channel: 'stable', tag: '稳定版', date: '2026-12-14', file: 'foxy-1.5.0.zip', size: '25.2 MB', sha256: '61e35ce16ed664e02a86d43f60a81b248fd4d3105615cad21169f1e1f0ce4dc9', url: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.0/foxy-1.5.0.zip' },
    { version: 'v1.4.6', channel: 'stable', tag: '稳定版', date: '2026-12-09', file: 'foxy-1.4.6.zip', size: '25.1 MB', sha256: '4a6fe80615cad6837cf8b05dce6b8884be2bee1a22bc81948de723ae74111649', url: 'https://github.com/CalsRanna/foxy/releases/download/v1.4.6/foxy-1.4.6.zip' }
  ];

  let releases = [
    {
      id: 'v1.5.2', title: 'Foxy v1.5.2', badge: '最新稳定版', badgeClass: 'tag-ember', date: '2026-12-24',
      releaseUrl: 'https://github.com/CalsRanna/foxy/releases/tag/v1.5.2',
      downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.2/foxy-1.5.2.zip',
      sections: [
        {
          kind: 'add', label: '新增', items: [
            '新增「生物实例列表」和「游戏对象实例列表」，可按 GUID 精确查找或按模板名称模糊筛选；打开实例详情可编辑地图、坐标、刷新时间和附加属性。',
            '「生物列表」和「游戏对象列表」分别更名为「生物模板列表」和「游戏对象模板列表」，模板详情新增「刷新实例」子表。',
            '生物实例新增「移动覆盖」和「生物编队」，可单独调整移动方式，设置队长、成员、跟随距离和角度；移出成员或解散编队保留生物实例。',
            '生物模板和生物实例保存路径编号后，可在「路径点」中直接编辑对应路径；保存实例后可在「SmartAI 脚本」自动填入 `-GUID` 管理实例脚本。',
            'Windows 版可在「设置 → 关于 Foxy → 更新渠道」选择稳定版或 Nightly，并支持点击「下载并切换」及回退；双渠道使用独立元数据库（`foxy` / `foxy_nightly`）。'
          ]
        },
        {
          kind: 'imp', label: '改进', items: [
            '「刷新池」和「世界事件」支持直接选择生物或游戏对象实例；实例详情「引用查询」支持追踪刷新池、世界事件与 SmartAI 引用。',
            '「数据体检」新增实例缺少模板、路径缺少路径点及实例引用失效检查；大表改为索引分批读取，循环引用检测移至后台执行。',
            '生物台词支持按生物名称筛选，传送点支持按地图名称筛选；钓鱼与邮件掉落支持按区域/邮件主题及物品名称组合查找。'
          ]
        },
        {
          kind: 'fix', label: '修复', items: [
            '修复「数据体检」报告掉落分组概率超限时，物品编号与引用编号可能取自不同行的问题。',
            '修复简体中文文本为空或仅空白字符时，部分任务标题和光环法术名称未能回退显示原文的问题。',
            '修复部分选择器的弹窗标题与当前表单字段名称不一致的问题。'
          ]
        }
      ]
    },
    {
      id: 'nightly', title: 'Nightly · 20261226-ee74405', badge: '每日测试版', badgeClass: 'tag-indigo', date: '2026-12-26',
      releaseUrl: 'https://github.com/CalsRanna/foxy/releases/tag/nightly',
      downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/nightly/foxy-nightly-20261226-ee74405.zip',
      sections: [
        {
          kind: 'imp', label: '每日构建说明', items: [
            '每日北京时间 03:17 基于通过 CI 的 `main` 最新提交自动构建，保留最近三个 Windows ZIP 供手动回退。',
            '点击右上角「GitHub 原文」可查看本轮自动收集的完整提交列表。'
          ]
        }
      ]
    },
    {
      id: 'v1.5.1', title: 'Foxy v1.5.1', badge: '稳定版', badgeClass: 'tag-green', date: '2026-12-21',
      releaseUrl: 'https://github.com/CalsRanna/foxy/releases/tag/v1.5.1',
      downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.1/foxy-1.5.1.zip',
      sections: [
        {
          kind: 'add', label: '新增', items: [
            '新增「数据体检」，对世界库与已导入 DBC 执行只读扫描，查出断链物品、任务关联缺失、掉落组概率超 100%、物品未同步至 `Item.dbc` 与循环引用，支持右键直达或向「博学者」询问。',
            '「快速跳转」（`⌘K` / `Ctrl+K`）新增跨模块搜索，输入编号或中英文名称直达物品、生物、任务和法术详情页。',
            '新增「启动时自动检查更新」与「DBC 缺失启动提醒」开关。'
          ]
        },
        {
          kind: 'imp', label: '改进', items: [
            '「博学者」将工具输出与失败信息归入对应调用步骤下展开保留，支持右键删除历史会话。',
            '更新桌面应用图标与深浅色主题配色，改善侧栏、标签页、表格动画与键盘焦点提示。'
          ]
        },
        {
          kind: 'fix', label: '修复', items: [
            '修复掉落模板详情引用行误显示为物品编号的问题，掉落几率统一以保留两位小数的百分比显示。',
            '修复「博学者」附带字段超 80 字符截断以及重复触发快捷键打开多个「快速跳转」对话框的问题。'
          ]
        }
      ]
    },
    {
      id: 'v1.5.0', title: 'Foxy v1.5.0', badge: '稳定版', badgeClass: 'tag-green', date: '2026-12-14',
      releaseUrl: 'https://github.com/CalsRanna/foxy/releases/tag/v1.5.0',
      downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.0/foxy-1.5.0.zip',
      sections: [
        {
          kind: 'add', label: '新增', items: [
            '新增「引用查询」（Where Used）反向引用抽屉（`⌘U` / `Ctrl+U`），实时扫描引用当前记录的全部世界库与 DBC 表并一键跳转。',
            '详情页与「博学者」双向联动：支持 `⌘L` / `Ctrl+L` 挂载当前记录上下文提问，回复中的 `foxy://` 链接直接跳转详情页。',
            '新增 `SpellCastTimes.dbc` 支持，法术施法时间升级为实体选择器。'
          ]
        },
        {
          kind: 'fix', label: '修复', items: [
            '活动日志按当前世界库隔离并支持事务回滚校验；修复多层详情导航误触发离开确认及 MariaDB 大小写兼容问题。'
          ]
        }
      ]
    }
  ];

  /* Runtime UI state */
  const state = {
    scene: 'workbench',
    winPreset: 'foxy',
    winMode: 'dark',
    selectedRecordIdx: 0,
    healthFilter: 'all',
    domain: 'all',
    modulesExpanded: false,
    csChannel: 'all',
    clReleaseId: 'v1.5.2',
    clKind: 'all',
    activeHash: ''
  };

  /* Helpers */
  function esc(str) {
    return String(str).replace(/[&<>"']/g, s => ({
      '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
    }[s]));
  }

  function formatInlineMd(text) {
    return esc(text)
      .replace(/`([^`]+)`/g, '<code>$1</code>')
      .replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>');
  }

  function highlightMatch(htmlText, query) {
    if (!query) return htmlText;
    const escaped = query.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
    const regex = new RegExp(`(${escaped})`, 'gi');
    return htmlText.replace(/(<[^>]+>)|([^<]+)/g, (m, tag, text) => {
      if (tag) return tag;
      return text.replace(regex, '<mark>$1</mark>');
    });
  }

  function formatBytes(bytes) {
    if (!bytes || bytes <= 0) return '—';
    if (bytes >= 1048576) return (bytes / 1048576).toFixed(1) + ' MB';
    return (bytes / 1024).toFixed(1) + ' KB';
  }

  function formatDate(iso) {
    return iso ? String(iso).slice(0, 10) : '';
  }

  function shortSha(sha) {
    if (!sha || sha.length < 16) return sha || '';
    return sha.slice(0, 8) + '…' + sha.slice(-4);
  }

  let toastTimer;
  function showToast(msg) {
    const el = document.getElementById('toast');
    if (!el) return;
    el.textContent = msg;
    el.classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.classList.remove('show'), 2400);
  }

  function copyText(text, msg) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(text).then(
        () => showToast(msg || '已复制到剪贴板'),
        () => { fallbackCopy(text); showToast(msg || '已复制到剪贴板'); }
      );
    } else {
      fallbackCopy(text);
      showToast(msg || '已复制到剪贴板');
    }
  }

  function fallbackCopy(text) {
    const ta = document.createElement('textarea');
    ta.value = text;
    ta.style.position = 'fixed';
    ta.style.opacity = '0';
    document.body.appendChild(ta);
    ta.select();
    document.execCommand('copy');
    document.body.removeChild(ta);
  }

  /* ========================================================================
     1. Site-wide Dark / Light Theme Toggle
     ======================================================================== */
  function initSiteTheme() {
    const btn = document.getElementById('siteThemeToggle');
    const apply = theme => {
      document.documentElement.setAttribute('data-theme', theme);
      const meta = document.getElementById('metaThemeColor');
      if (meta) meta.setAttribute('content', theme === 'light' ? '#F8F7F6' : '#141211');
      try { localStorage.setItem('foxy-site-theme', theme); } catch {}
    };
    btn.addEventListener('click', () => {
      const cur = document.documentElement.getAttribute('data-theme') || 'dark';
      const next = cur === 'dark' ? 'light' : 'dark';
      apply(next);
      setWinMode(next);
    });
  }

  /* ========================================================================
     2. Interactive Desktop Workbench Stage
     ======================================================================== */
  function renderWorkbenchScene() {
    const tbody = document.getElementById('wbRecordTbody');
    const drawer = document.getElementById('wbRefDrawer');

    tbody.innerHTML = WORKBENCH_RECORDS.map((r, idx) => `
      <tr class="clickable ${idx === state.selectedRecordIdx ? 'selected' : ''}" data-rec-idx="${idx}" tabindex="0">
        <td class="mono">${esc(r.id)}</td>
        <td class="${r.nameClass}">${esc(r.name)}</td>
        <td class="mono w-muted">${esc(r.table)}</td>
        <td class="w-muted">${esc(r.summary)}</td>
      </tr>
    `).join('');

    const cur = WORKBENCH_RECORDS[state.selectedRecordIdx] || WORKBENCH_RECORDS[0];
    drawer.innerHTML = `
      <div class="w-drawer-head">
        <strong>${esc(cur.refTitle)}</strong>
        <span class="w-drawer-count mono">${esc(cur.refCount)}</span>
      </div>
      <div class="w-drawer-sub">${esc(cur.refNote)}</div>
      ${cur.refs.map(ref => `
        <div class="w-ref-item">
          <div class="w-ref-meta mono">
            <span>${esc(ref.table)}</span>
            <span>${esc(ref.col)}</span>
          </div>
          <div class="w-ref-row">
            <span>${esc(ref.label)}</span>
            <span class="w-ref-go">${esc(ref.go)}</span>
          </div>
        </div>
      `).join('')}
    `;
  }

  function renderHealthScene() {
    const tbody = document.getElementById('healthTbody');
    const rows = HEALTH_ISSUES.filter(i => state.healthFilter === 'all' || i.kind === state.healthFilter);
    tbody.innerHTML = rows.map(r => `
      <tr>
        <td><span class="${r.badgeClass}">${esc(r.tag)}</span></td>
        <td class="mono">${esc(r.target)}</td>
        <td>${esc(r.reason)}</td>
        <td style="color:var(--w-primary);font-weight:600;white-space:nowrap">${esc(r.action)}</td>
      </tr>
    `).join('');
  }

  function updateWinThemeTag() {
    const shell = document.getElementById('winShell');
    shell.setAttribute('data-preset', state.winPreset);
    shell.setAttribute('data-mode', state.winMode);
    const label = `${PRESET_LABELS[state.winPreset] || '狐橙暖石'} · ${state.winMode === 'dark' ? '深色' : '浅色'}`;
    document.getElementById('winThemeTag').textContent = label;
  }

  function setWinMode(mode) {
    state.winMode = mode;
    document.querySelectorAll('[data-winmode]').forEach(b => {
      b.classList.toggle('active', b.getAttribute('data-winmode') === mode);
    });
    updateWinThemeTag();
  }

  function selectScene(sceneId) {
    state.scene = sceneId;
    document.querySelectorAll('.scene-tab').forEach(btn => {
      const active = btn.getAttribute('data-scene') === sceneId;
      btn.classList.toggle('active', active);
      btn.setAttribute('aria-selected', String(active));
    });

    const realShot = SCREENSHOTS_CONFIG[sceneId];
    const imgEl = document.getElementById('winRealShot');
    const mockEl = document.getElementById('winMockContent');
    const capEl = document.getElementById('winCaption');

    if (realShot) {
      imgEl.src = realShot;
      imgEl.classList.add('visible');
      mockEl.classList.add('hidden');
      capEl.textContent = '实机截图';
    } else {
      imgEl.classList.remove('visible');
      mockEl.classList.remove('hidden');
      capEl.textContent = '交互预览';
      document.querySelectorAll('.w-scene').forEach(s => s.classList.remove('active'));
      const target = document.getElementById('scene-' + sceneId);
      if (target) target.classList.add('active');
      document.querySelectorAll('.wsb-item[data-wsb]').forEach(item => {
        item.classList.toggle('active', item.getAttribute('data-wsb') === sceneId);
      });
    }
  }

  function initWorkbench() {
    renderWorkbenchScene();
    renderHealthScene();
    updateWinThemeTag();

    document.querySelectorAll('.scene-tab').forEach(btn => {
      btn.addEventListener('click', () => selectScene(btn.getAttribute('data-scene')));
    });

    document.querySelectorAll('.wsb-item[data-jump-scene]').forEach(btn => {
      btn.addEventListener('click', () => selectScene(btn.getAttribute('data-jump-scene')));
    });

    document.querySelectorAll('.preset-dot').forEach(btn => {
      btn.addEventListener('click', () => {
        state.winPreset = btn.getAttribute('data-preset');
        document.querySelectorAll('.preset-dot').forEach(b => {
          const active = b === btn;
          b.classList.toggle('active', active);
          b.setAttribute('aria-pressed', String(active));
        });
        updateWinThemeTag();
      });
    });

    document.querySelectorAll('[data-winmode]').forEach(btn => {
      btn.addEventListener('click', () => setWinMode(btn.getAttribute('data-winmode')));
    });

    const recTbody = document.getElementById('wbRecordTbody');
    const handleRecSelect = el => {
      const tr = el.closest('tr[data-rec-idx]');
      if (!tr) return;
      state.selectedRecordIdx = Number(tr.getAttribute('data-rec-idx'));
      renderWorkbenchScene();
    };
    recTbody.addEventListener('click', e => handleRecSelect(e.target));
    recTbody.addEventListener('keydown', e => {
      if (e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        handleRecSelect(e.target);
      }
    });

    document.getElementById('healthFilters').addEventListener('click', e => {
      const btn = e.target.closest('button[data-hfilter]');
      if (!btn) return;
      state.healthFilter = btn.getAttribute('data-hfilter');
      document.querySelectorAll('#healthFilters button').forEach(b => b.classList.toggle('active', b === btn));
      renderHealthScene();
    });

    // Lightbox zoom
    const lb = document.getElementById('lightbox');
    const lbBox = document.getElementById('lightboxBox');
    const closeLb = () => { lb.hidden = true; lbBox.innerHTML = ''; };

    document.getElementById('openLightboxBtn').addEventListener('click', () => {
      lbBox.innerHTML = '';
      const clone = document.getElementById('winShell').cloneNode(true);
      clone.removeAttribute('id');
      const closeBtn = document.createElement('button');
      closeBtn.type = 'button';
      closeBtn.className = 'btn btn-outline btn-xs';
      closeBtn.textContent = '关闭 ✕';
      closeBtn.addEventListener('click', closeLb);
      clone.querySelector('.win-chrome-right').appendChild(closeBtn);
      const img = clone.querySelector('.win-real-shot');
      if (img && img.classList.contains('visible')) img.style.height = 'auto';
      lbBox.appendChild(clone);
      lb.hidden = false;
    });

    lb.addEventListener('click', e => { if (e.target === lb) closeLb(); });
    document.addEventListener('keydown', e => { if (e.key === 'Escape' && !lb.hidden) closeLb(); });
  }

  /* ========================================================================
     3. 55-Module Directory (8 Business Domains)
     ======================================================================== */
  function renderDomainTabs() {
    const wrap = document.getElementById('domainTabs');
    wrap.innerHTML = DOMAINS.map(d => {
      const cnt = d.id === 'all' ? MODULES.length : MODULES.filter(m => m.domain === d.id).length;
      const active = state.domain === d.id;
      return `
        <button type="button" class="domain-tab ${active ? 'active' : ''}" role="tab" aria-selected="${active}" data-domain="${d.id}">
          <span>${esc(d.label)}</span>
          <span class="cnt">${cnt}</span>
        </button>
      `;
    }).join('');
  }

  function renderModuleGrid() {
    const q = (document.getElementById('moduleSearch').value || '').trim().toLowerCase();
    const list = MODULES.filter(m => {
      if (state.domain !== 'all' && m.domain !== state.domain) return false;
      if (q && !(m.title.toLowerCase().includes(q) || m.table.toLowerCase().includes(q))) return false;
      return true;
    });

    const grid = document.getElementById('moduleGrid');
    const moreWrap = document.getElementById('catalogMore');
    const moreBtn = document.getElementById('toggleAllModulesBtn');

    if (!list.length) {
      grid.innerHTML = '<div class="mod-empty">没有匹配的数据模块，试试输入中文名或表名（如 item_template、dbc_spell）</div>';
      moreWrap.hidden = true;
      return;
    }

    const canCollapse = state.domain === 'all' && !q && list.length > 16;
    const visible = (canCollapse && !state.modulesExpanded) ? list.slice(0, 16) : list;

    grid.innerHTML = visible.map(m => `
      <div class="mod-chip">
        <div class="mod-chip-top">
          <span class="mod-chip-title" title="${esc(m.title)}">${esc(m.title)}</span>
          <span class="mod-kind ${m.dbc ? 'dbc' : 'db'}">${m.dbc ? 'DBC' : '世界库'}</span>
        </div>
        <div class="mod-table mono" title="${esc(m.table)}">${esc(m.table)}</div>
      </div>
    `).join('');

    if (canCollapse) {
      moreWrap.hidden = false;
      moreBtn.textContent = state.modulesExpanded
        ? '收起部分模块 ↑'
        : `展开全部 ${list.length} 个模块 ↓`;
    } else {
      moreWrap.hidden = true;
    }
  }

  function initModules() {
    renderDomainTabs();
    renderModuleGrid();
    document.getElementById('domainTabs').addEventListener('click', e => {
      const btn = e.target.closest('button[data-domain]');
      if (!btn) return;
      state.domain = btn.getAttribute('data-domain');
      renderDomainTabs();
      renderModuleGrid();
    });
    document.getElementById('moduleSearch').addEventListener('input', renderModuleGrid);
    document.getElementById('toggleAllModulesBtn').addEventListener('click', () => {
      state.modulesExpanded = !state.modulesExpanded;
      renderModuleGrid();
    });
  }

  /* ========================================================================
     4. SHA-256 Checksum Table + Local Web Crypto File Verifier
     ======================================================================== */
  function renderChecksumTable() {
    const q = (document.getElementById('csSearch').value || '').trim().toLowerCase();
    const activeHash = state.activeHash.toLowerCase();

    const rows = checksums.filter(r => {
      if (state.csChannel !== 'all' && r.channel !== state.csChannel) return false;
      if (q && !(r.version.toLowerCase().includes(q) || r.file.toLowerCase().includes(q) || r.tag.toLowerCase().includes(q))) {
        return false;
      }
      return true;
    });

    const tbody = document.getElementById('csTbody');
    if (!rows.length) {
      tbody.innerHTML = '<tr><td colspan="4" style="text-align:center;color:var(--muted);padding:28px">没有匹配的构建产物</td></tr>';
      return;
    }

    tbody.innerHTML = rows.map((r, idx) => {
      const matched = activeHash.length === 64 && r.sha256.toLowerCase() === activeHash;
      const tagClass = r.channel === 'nightly'
        ? 'tag-indigo'
        : (r.version === latestStable.version && r.file.endsWith('.zip') ? 'tag-ember' : 'tag-green');
      return `
        <tr class="${matched ? 'matched' : ''}">
          <td>
            <div style="display:flex;flex-direction:column;gap:4px;align-items:flex-start">
              <span class="tag ${tagClass}">${esc(r.version)} · ${esc(r.tag)}</span>
              <span class="mono" style="font-size:11.5px;color:var(--muted)">${esc(r.date)}</span>
            </div>
          </td>
          <td>
            <div class="mono" style="font-weight:700;font-size:13px">${esc(r.file)}</div>
            <div style="font-size:12px;color:var(--muted)">${esc(r.size)}</div>
          </td>
          <td><span class="sha-pill mono">${esc(r.sha256)}</span></td>
          <td>
            <div style="display:flex;gap:6px;flex-wrap:nowrap">
              <button type="button" class="btn btn-outline btn-xs" data-copy-sha="${esc(r.sha256)}" data-copy-file="${esc(r.file)}">复制哈希</button>
              <button type="button" class="btn btn-ghost btn-xs" data-copy-ps="${esc(r.file)}">PS 命令</button>
              <a class="btn btn-ghost btn-xs" href="${esc(r.url)}" target="_blank" rel="noopener">下载 ↗</a>
            </div>
          </td>
        </tr>
      `;
    }).join('');
  }

  function evaluateHash(rawHash, sourceLabel) {
    const clean = (rawHash || '').trim().toLowerCase().replace(/^sha256:/, '').replace(/\s+/g, '');
    state.activeHash = clean;
    const msg = document.getElementById('verifyMsg');
    renderChecksumTable();

    if (!clean) {
      msg.className = 'verify-msg';
      msg.textContent = '';
      return;
    }

    const prefix = sourceLabel ? `${esc(sourceLabel)} → ` : '';
    const hit = checksums.find(c => c.sha256.toLowerCase() === clean);
    if (hit) {
      msg.className = 'verify-msg ok';
      msg.innerHTML = `<strong>✓ 校验通过：</strong>${prefix}与官方产物 <code class="mono">${esc(hit.file)}</code>（${esc(hit.version)} · ${esc(hit.date)}）逐字节一致，已在下方清单高亮标出。`;
    } else if (clean.length < 64) {
      msg.className = 'verify-msg bad';
      msg.textContent = `当前长度为 ${clean.length} / 64 位，请提供完整的 64 位 SHA-256 哈希值。`;
    } else {
      msg.className = 'verify-msg bad';
      msg.innerHTML = `<strong>✗ 未匹配到官方发布记录：</strong>${prefix}计算结果为 <code class="mono">${esc(clean)}</code>。请确认下载来源或等待页面同步最新版本清单。`;
    }
  }

  async function hashLocalFile(file) {
    const msg = document.getElementById('verifyMsg');
    if (!window.crypto || !window.crypto.subtle) {
      msg.className = 'verify-msg bad';
      msg.textContent = '当前浏览器环境不支持 Web Crypto API（需要 HTTPS 或 localhost），请改用命令行计算后粘贴比对。';
      return;
    }
    msg.className = 'verify-msg info';
    msg.textContent = `正在离线计算 ${file.name}（${formatBytes(file.size)}）的 SHA-256…`;
    try {
      const buf = await file.arrayBuffer();
      const digest = await window.crypto.subtle.digest('SHA-256', buf);
      const hex = Array.from(new Uint8Array(digest)).map(b => b.toString(16).padStart(2, '0')).join('');
      document.getElementById('pasteHash').value = hex;
      evaluateHash(hex, `本地文件 ${file.name}`);
    } catch {
      msg.className = 'verify-msg bad';
      msg.textContent = `读取文件 ${file.name} 失败，请重试或改用命令行校验。`;
    }
  }

  function initChecksums() {
    renderChecksumTable();

    document.querySelectorAll('[data-cschannel]').forEach(btn => {
      btn.addEventListener('click', () => {
        state.csChannel = btn.getAttribute('data-cschannel');
        document.querySelectorAll('[data-cschannel]').forEach(b => b.classList.toggle('active', b === btn));
        renderChecksumTable();
      });
    });

    document.getElementById('csSearch').addEventListener('input', renderChecksumTable);
    document.getElementById('pasteHash').addEventListener('input', e => evaluateHash(e.target.value, ''));

    document.getElementById('csTbody').addEventListener('click', e => {
      const shaBtn = e.target.closest('button[data-copy-sha]');
      if (shaBtn) {
        copyText(shaBtn.getAttribute('data-copy-sha'), `已复制 ${shaBtn.getAttribute('data-copy-file')} 的 SHA-256`);
        return;
      }
      const psBtn = e.target.closest('button[data-copy-ps]');
      if (psBtn) {
        const file = psBtn.getAttribute('data-copy-ps');
        copyText(`Get-FileHash .\\${file} -Algorithm SHA256`, `已复制 ${file} 的 PowerShell 校验命令`);
      }
    });

    const dz = document.getElementById('hashDropzone');
    const fileInput = document.getElementById('hashFileInput');
    dz.addEventListener('click', () => fileInput.click());
    dz.addEventListener('keydown', e => {
      if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); fileInput.click(); }
    });
    dz.addEventListener('dragover', e => { e.preventDefault(); dz.classList.add('dragover'); });
    dz.addEventListener('dragleave', () => dz.classList.remove('dragover'));
    dz.addEventListener('drop', e => {
      e.preventDefault();
      dz.classList.remove('dragover');
      if (e.dataTransfer && e.dataTransfer.files && e.dataTransfer.files[0]) {
        hashLocalFile(e.dataTransfer.files[0]);
      }
    });
    fileInput.addEventListener('change', () => {
      if (fileInput.files && fileInput.files[0]) {
        hashLocalFile(fileInput.files[0]);
        fileInput.value = '';
      }
    });

    const copyLatestPs = () => copyText(`Get-FileHash .\\${latestStable.file} -Algorithm SHA256`, '已复制 PowerShell 校验命令');
    const copyLatestCmd = () => copyText(`certutil -hashfile ${latestStable.file} SHA256`, '已复制 CMD 校验命令');
    const copyLatestMac = () => copyText(`shasum -a 256 ${latestStable.file}`, '已复制 shasum 校验命令');

    document.getElementById('copyPsBtn').addEventListener('click', copyLatestPs);
    document.getElementById('copyPsGuideBtn').addEventListener('click', copyLatestPs);
    document.getElementById('copyCmdGuideBtn').addEventListener('click', copyLatestCmd);
    document.getElementById('copyMacGuideBtn').addEventListener('click', copyLatestMac);
  }

  /* ========================================================================
     5. Upgraded Split Changelog Reader (Filter by Kind + Search)
     ======================================================================== */
  function renderChangelog() {
    const idxEl = document.getElementById('clIndex');
    idxEl.innerHTML = releases.map(r => {
      const active = r.id === state.clReleaseId;
      return `
        <button type="button" class="cl-nav-btn ${active ? 'active' : ''}" role="tab" aria-selected="${active}" data-rel-id="${esc(r.id)}">
          <strong>
            <span>${esc(r.id)}</span>
            <span class="tag ${r.badgeClass}" style="font-size:10px;padding:1px 6px">${esc(r.badge)}</span>
          </strong>
          <span class="cl-nav-date mono">${esc(r.date)}</span>
        </button>
      `;
    }).join('');

    const rel = releases.find(r => r.id === state.clReleaseId) || releases[0];
    if (!rel) return;

    document.getElementById('clDetailHead').innerHTML = `
      <div>
        <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap">
          <h3 style="font-size:21px;font-weight:800">${esc(rel.title)}</h3>
          <span class="tag ${rel.badgeClass}">${esc(rel.badge)}</span>
        </div>
        <div class="mono" style="font-size:12px;color:var(--muted);margin-top:4px">发布日期：${esc(rel.date)}</div>
      </div>
      <div style="display:flex;gap:8px;flex-wrap:wrap">
        <a class="btn btn-primary btn-sm" href="${esc(rel.downloadUrl)}" target="_blank" rel="noopener">下载此版本</a>
        <a class="btn btn-outline btn-sm" href="${esc(rel.releaseUrl)}" target="_blank" rel="noopener">GitHub 原文 ↗</a>
      </div>
    `;

    const query = (document.getElementById('clSearch').value || '').trim();
    const qLower = query.toLowerCase();

    const filteredSections = rel.sections
      .filter(s => state.clKind === 'all' || s.kind === state.clKind)
      .map(s => {
        const items = s.items.filter(raw => !qLower || raw.toLowerCase().includes(qLower));
        return { ...s, items };
      })
      .filter(s => s.items.length > 0);

    const bodyEl = document.getElementById('clDetailBody');
    if (!filteredSections.length) {
      bodyEl.innerHTML = '<div class="mod-empty">当前筛选条件下没有匹配的变更记录</div>';
      return;
    }

    bodyEl.innerHTML = filteredSections.map(s => `
      <div class="cl-section">
        <h4 class="cl-h-${s.kind}">${esc(s.label)} (${s.items.length})</h4>
        <ul class="cl-ul">
          ${s.items.map(item => `<li>${highlightMatch(formatInlineMd(item), query)}</li>`).join('')}
        </ul>
      </div>
    `).join('');
  }

  function initChangelog() {
    renderChangelog();
    document.getElementById('clIndex').addEventListener('click', e => {
      const btn = e.target.closest('button[data-rel-id]');
      if (!btn) return;
      state.clReleaseId = btn.getAttribute('data-rel-id');
      renderChangelog();
    });
    document.getElementById('clKindFilters').addEventListener('click', e => {
      const btn = e.target.closest('button[data-clkind]');
      if (!btn) return;
      state.clKind = btn.getAttribute('data-clkind');
      document.querySelectorAll('#clKindFilters button').forEach(b => b.classList.toggle('active', b === btn));
      renderChangelog();
    });
    document.getElementById('clSearch').addEventListener('input', renderChangelog);
  }

  /* ========================================================================
     6. Header / Download Binding & Live GitHub Releases Sync
     ======================================================================== */
  function syncHeaderAndDownloads() {
    document.getElementById('navVer').textContent = latestStable.version;
    document.getElementById('navDlBtn').href = latestStable.downloadUrl;
    document.getElementById('heroPillTag').textContent = latestStable.version;
    document.getElementById('heroPillText').textContent = `${latestStable.summary} · ${latestStable.date}`;
    document.getElementById('heroDlBtn').href = latestStable.downloadUrl;
    document.getElementById('heroDlText').textContent = `下载 Windows 便携版 ${latestStable.version}`;
    document.getElementById('heroMetaSize').textContent = `Windows 便携版 · ${latestStable.size}`;
    document.getElementById('heroShaPreview').textContent = shortSha(latestStable.sha256);

    document.getElementById('stableDate').textContent = latestStable.date;
    document.getElementById('stableTitle').textContent = `Foxy ${latestStable.version}`;
    document.getElementById('stableFile').textContent = latestStable.file;
    document.getElementById('stableSize').textContent = latestStable.size;
    document.getElementById('stableDlBtn').href = latestStable.downloadUrl;
    document.getElementById('stableDlBtn').textContent = `下载 ${latestStable.version} ZIP`;
    document.getElementById('stableRelBtn').href = latestStable.releaseUrl;

    document.getElementById('nightlyDate').textContent = latestNightly.date;
    document.getElementById('nightlyTitle').textContent = latestNightly.title;
    document.getElementById('nightlyFile').textContent = latestNightly.file;
    document.getElementById('nightlyFile').title = latestNightly.file;
    document.getElementById('nightlySize').textContent = latestNightly.size;
    document.getElementById('nightlyDlBtn').href = latestNightly.downloadUrl;

    document.getElementById('psGuideText').textContent = `PowerShell: Get-FileHash .\\${latestStable.file} -Algorithm SHA256`;
    document.getElementById('cmdGuideText').textContent = `CMD: certutil -hashfile ${latestStable.file} SHA256`;
    document.getElementById('macGuideText').textContent = `macOS / Linux: shasum -a 256 ${latestStable.file}`;
    document.getElementById('winTitle').textContent = `Foxy ${latestStable.version.replace(/^v/, '')} — acore_world · 127.0.0.1:3306`;
  }

  function parseReleaseBody(body, isNightly) {
    if (!body) return [];
    const lines = body.replace(/\r\n/g, '\n').split('\n');
    const sections = [];
    let current = null;
    const kindFor = h => /新增|feat/i.test(h)
      ? 'add'
      : (/改进|优化|性能|refactor|perf/i.test(h) ? 'imp' : (/修复|fix/i.test(h) ? 'fix' : 'other'));

    for (const raw of lines) {
      const line = raw.trim();
      if (!line || line.startsWith('## ') || line.startsWith('[下载本次')) continue;
      const h3 = line.match(/^###\s+(.+)/);
      if (h3) {
        current = { kind: kindFor(h3[1]), label: h3[1].trim(), items: [] };
        sections.push(current);
        continue;
      }
      const bullet = line.match(/^[-*]\s+(.+)/);
      if (bullet) {
        if (!current) {
          current = { kind: isNightly ? 'imp' : 'other', label: isNightly ? '本轮提交记录' : '更新内容', items: [] };
          sections.push(current);
        }
        if (!isNightly || current.items.length < 16) {
          current.items.push(bullet[1]);
        }
      }
    }
    return sections.filter(s => s.items.length > 0);
  }

  async function hydrateFromGitHub() {
    try {
      const res = await fetch(`https://api.github.com/repos/${REPO}/releases?per_page=10`, {
        headers: { Accept: 'application/vnd.github+json' }
      });
      if (!res.ok) return;
      const data = await res.json();
      if (!Array.isArray(data) || !data.length) return;

      const validReleases = data.filter(r => !r.draft);
      const stableRel = validReleases.find(r => !r.prerelease);
      const nightlyRel = validReleases.find(r => r.tag_name === 'nightly');

      if (stableRel) {
        const zip = (stableRel.assets || []).find(a => a.name.endsWith('.zip'));
        if (zip) {
          const sha = (zip.digest || '').replace(/^sha256:/i, '');
          const firstBullet = ((stableRel.body || '').match(/^[-*]\s+(.+)/m) || [])[1] || '';
          const derivedSummary = stableRel.tag_name === 'v1.5.2'
            ? '新增生物/物体实例、编队、路径点与更新渠道切换'
            : (firstBullet ? firstBullet.slice(0, 32) + (firstBullet.length > 32 ? '…' : '') : '查看最新版本更新日志');
          latestStable = {
            version: stableRel.tag_name,
            date: formatDate(stableRel.published_at),
            file: zip.name,
            size: formatBytes(zip.size),
            sha256: sha || latestStable.sha256,
            downloadUrl: zip.browser_download_url,
            releaseUrl: stableRel.html_url,
            summary: derivedSummary
          };
        }
      }

      if (nightlyRel) {
        const zips = (nightlyRel.assets || [])
          .filter(a => a.name.endsWith('.zip'))
          .sort((a, b) => b.name.localeCompare(a.name));
        const latestZip = zips[0];
        if (latestZip) {
          const m = latestZip.name.match(/foxy-nightly-(\d{8})-([0-9a-f]+)/i);
          latestNightly = {
            title: m ? `Nightly · ${m[1]}-${m[2]}` : (nightlyRel.name || 'Foxy Nightly'),
            date: m ? `${m[1].slice(0, 4)}-${m[1].slice(4, 6)}-${m[1].slice(6, 8)}` : formatDate(nightlyRel.published_at),
            file: latestZip.name,
            size: formatBytes(latestZip.size),
            downloadUrl: latestZip.browser_download_url
          };
        }
      }

      const liveChecksums = [];
      for (const r of validReleases.slice(0, 7)) {
        const isNightly = r.prerelease || r.tag_name === 'nightly';
        const isLatestStable = stableRel && r.tag_name === stableRel.tag_name;
        const date = formatDate(r.published_at);
        for (const a of (r.assets || [])) {
          const sha = (a.digest || '').replace(/^sha256:/i, '');
          if (!sha) continue;
          if (a.name.endsWith('.yaml') && !isLatestStable && !isNightly) continue;
          let tag = isNightly ? '每日构建' : (isLatestStable ? '最新稳定版' : '稳定版');
          let itemDate = date;
          if (isNightly && a.name.endsWith('.zip')) {
            const m = a.name.match(/foxy-nightly-(\d{8})-([0-9a-f]+)/i);
            if (m) {
              tag = `每日构建 · ${m[2]}`;
              itemDate = `${m[1].slice(0, 4)}-${m[1].slice(4, 6)}-${m[1].slice(6, 8)}`;
            }
          } else if (a.name.endsWith('.yaml')) {
            tag = isNightly ? 'Nightly 元数据' : '更新元数据';
            if (isNightly) itemDate = latestNightly.date;
          }
          liveChecksums.push({
            version: r.tag_name,
            channel: isNightly ? 'nightly' : 'stable',
            tag,
            date: itemDate,
            file: a.name,
            size: formatBytes(a.size),
            sha256: sha,
            url: a.browser_download_url
          });
        }
      }

      if (liveChecksums.length > 0) {
        liveChecksums.sort((a, b) => {
          const rank = item => (stableRel && item.version === stableRel.tag_name) ? 0 : (item.channel === 'nightly' ? 1 : 2);
          return (rank(a) - rank(b)) || b.date.localeCompare(a.date) || a.file.localeCompare(b.file);
        });
        checksums = liveChecksums;
      }

      const liveReleases = [];
      const ordered = [];
      if (stableRel) ordered.push(stableRel);
      if (nightlyRel) ordered.push(nightlyRel);
      for (const r of validReleases) {
        if (r !== stableRel && r !== nightlyRel && !r.prerelease && ordered.length < 6) ordered.push(r);
      }

      for (const r of ordered) {
        const isNightly = r.prerelease || r.tag_name === 'nightly';
        const zips = (r.assets || []).filter(a => a.name.endsWith('.zip')).sort((a, b) => b.name.localeCompare(a.name));
        const zip = zips[0];
        const sections = parseReleaseBody(r.body, isNightly);
        if (!sections.length) continue;
        const isLatest = stableRel && r.tag_name === stableRel.tag_name;
        liveReleases.push({
          id: r.tag_name,
          title: isNightly ? latestNightly.title : (r.name || `Foxy ${r.tag_name}`),
          badge: isLatest ? '最新稳定版' : (isNightly ? '每日测试版' : '稳定版'),
          badgeClass: isLatest ? 'tag-ember' : (isNightly ? 'tag-indigo' : 'tag-green'),
          date: isNightly ? latestNightly.date : formatDate(r.published_at),
          releaseUrl: r.html_url,
          downloadUrl: zip ? zip.browser_download_url : r.html_url,
          sections
        });
      }

      if (liveReleases.length > 0) {
        releases = liveReleases;
        if (!releases.some(r => r.id === state.clReleaseId)) {
          state.clReleaseId = releases[0].id;
        }
      }

      syncHeaderAndDownloads();
      renderChecksumTable();
      renderChangelog();
      ['dlSyncPill', 'csSyncPill', 'clSyncPill'].forEach(id => {
        const el = document.getElementById(id);
        if (el) el.classList.add('live');
      });
    } catch {
      /* Offline / API rate-limited fallback silently uses bundled snapshot */
    }
  }

  /* Boot */
  const copyLatestSha = () => copyText(latestStable.sha256, `已复制 ${latestStable.version} 完整 SHA-256`);
  document.getElementById('heroCopyShaBtn').addEventListener('click', copyLatestSha);
  document.getElementById('stableCopyShaBtn').addEventListener('click', copyLatestSha);

  initSiteTheme();
  initWorkbench();
  initModules();
  initChecksums();
  initChangelog();
  syncHeaderAndDownloads();
  hydrateFromGitHub();
})();
