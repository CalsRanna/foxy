import 'package:foxy/app/catalog/dashboard_feature.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/setting_entry.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

final class FindFoxyFeatureTool extends AgentTool {
  static final _databasePrefix = RegExp(r'^[\w-]+\.(?=\w+$)');

  static const _moduleKeywords = <RouterMenu, List<String>>{
    RouterMenu.creatureTemplate: ['生物', 'NPC', '怪物'],
    RouterMenu.creature: ['生物刷新点', 'NPC 实例', '刷怪点', 'GUID'],
    RouterMenu.gameObjectTemplate: ['游戏对象'],
    RouterMenu.gameObject: ['游戏对象刷新点', '物体实例', '物体 GUID'],
    RouterMenu.itemTemplate: ['item', '装备', '购买价格', '出售价格'],
    RouterMenu.questTemplate: ['quest', '任务奖励', '任务目标'],
  };

  /// Hand-written supplements for synonyms and multi-table sub-views (such as
  /// `EntityQuestRelationView`) whose tables cannot be inferred from a single
  /// ViewModel class.
  static const _tabOverrides = <(RouterMenu, String), _TabOverride>{
    (RouterMenu.creatureTemplate, '生物台词'): _TabOverride(name: '生物台词'),
    (RouterMenu.creatureTemplate, '商人'): _TabOverride(
      name: 'NPC 商人',
      keywords: ['NPC商人', 'vendor', '售卖物品', '售卖列表'],
    ),
    (RouterMenu.creatureTemplate, '击杀掉落'): _TabOverride(
      keywords: ['怪物掉落', 'loot', '掉率'],
      precondition: '需先在「基本信息」配置大于 0 的掉落 ID（lootid），否则该标签处于禁用状态。',
    ),
    (RouterMenu.creatureTemplate, '偷窃掉落'): _TabOverride(
      precondition: '需先在「基本信息」配置大于 0 的偷窃掉落 ID（pickpocketloot），否则该标签处于禁用状态。',
    ),
    (RouterMenu.creatureTemplate, '剥皮掉落'): _TabOverride(
      precondition: '需先在「基本信息」配置大于 0 的剥皮掉落 ID（skinloot），否则该标签处于禁用状态。',
    ),
    (RouterMenu.creatureTemplate, 'SmartAI 脚本'): _TabOverride(
      keywords: ['SmartAI', '生物脚本'],
    ),
    (RouterMenu.creatureTemplate, '关联任务'): _TabOverride(
      tables: ['creature_queststarter', 'creature_questender'],
      keywords: ['NPC任务'],
    ),
    (RouterMenu.gameObjectTemplate, '对象掉落'): _TabOverride(
      precondition: '仅在游戏对象类型为宝箱或鱼点且配置了大于 0 的 Data1 时启用。',
    ),
    (RouterMenu.gameObjectTemplate, 'SmartAI 脚本'): _TabOverride(
      keywords: ['物体脚本'],
    ),
    (RouterMenu.gameObjectTemplate, '关联任务'): _TabOverride(
      tables: ['gameobject_queststarter', 'gameobject_questender'],
      keywords: ['物体任务'],
    ),
    (RouterMenu.emoteText, '文本内容'): _TabOverride(
      name: '表情文本数据',
      keywords: ['表情文本内容'],
    ),
    (RouterMenu.areaTable, '钓鱼掉落'): _TabOverride(keywords: ['区域钓鱼']),
    (RouterMenu.dbcFaction, '阵营模板'): _TabOverride(
      name: '阵营关联模板',
      keywords: ['阵营敌友模板'],
    ),
  };

  final List<_FeatureEntry> _entries;

  FindFoxyFeatureTool(List<FeatureEntity> modules)
    : _entries = _buildEntries(modules);

  @override
  String get description =>
      'Find Foxy desktop menus, module pages and settings by name or table. '
      'Use for where-to-find or how-to-use questions and to guide users from '
      'database results to the GUI. This tool only returns guidance.';

  @override
  Map<String, Object?> get inputSchema => const {
    'type': 'object',
    'properties': {
      'query': {
        'type': 'string',
        'description':
            'A short feature keyword or table name, e.g. NPC 商人, npc_vendor, '
            '天赋, or 导入 DBC. Omit record names and IDs.',
      },
    },
    'required': ['query'],
    'additionalProperties': false,
  };

  @override
  String get name => 'find_foxy_feature';

  @override
  Future<Object?> call(Map<String, Object?> arguments) async {
    final query = arguments['query'];
    if (query is! String || query.trim().isEmpty) {
      return 'Provide a non-empty "query" with a feature keyword or table name.';
    }

    final keywords = query
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .map(_stripDatabasePrefix)
        .toList();
    final exactQuery = keywords.join(' ');
    final exact = _entries.where((entry) => entry.terms.contains(exactQuery));
    final matches = exact.isNotEmpty
        ? exact
        : _entries.where((entry) => keywords.every(entry.searchText.contains));
    return {'features': matches.map((entry) => entry.toJson()).toList()};
  }

  /// Returns all physical tables managed by [tab] under [menu], combining the
  /// generated table with any multi-table override.
  static List<String> tabTables(RouterMenu menu, FoxyFeatureTab tab) {
    final override = _tabOverrides[(menu, _zh(tab.label))];
    final result = <String>[
      if (tab.table != null) tab.table!,
      ...?override?.tables,
    ];
    return result;
  }

  static List<_FeatureEntry> _buildEntries(List<FeatureEntity> modules) {
    return [
      ...RouterMenu.sidebarMenus(const []).map(_sidebarEntry),
      for (final module in modules) ..._moduleEntries(module),
      ...SettingSection.values.map((section) {
        final label = _zh(section.label);
        return _FeatureEntry(
          label,
          [RouterMenu.setting.listTitle(FoxyTexts.chinese), label],
          '在侧栏打开「${RouterMenu.setting.listTitle(FoxyTexts.chinese)}」，选择「$label」。',
        );
      }),
      ...SettingEntry.values.map(_settingEntry),
      ...DirectoryConfigTarget.values.map((target) {
        final title = _zh(target.title);
        return _FeatureEntry(title, [
          RouterMenu.setting.listTitle(FoxyTexts.chinese),
          _zh(SettingSection.environment.label),
          _zh(DirectoryConfigTarget.groupLabel),
          title,
        ], '点击「浏览目录」，选择目录后点击「保存」。');
      }),
      ...DashboardFeature.values.map(_dashboardEntry),
      ...FoxyShortcut.values.map(_shortcutEntry),
    ];
  }

  static _FeatureEntry _dashboardEntry(DashboardFeature feature) {
    final dashboard = RouterMenu.dashboard.listTitle(FoxyTexts.chinese);
    final label = _zh(feature.label);
    final activity = _zh(DashboardFeature.activityLog.label);
    return switch (feature) {
      DashboardFeature.frequentModules => _FeatureEntry(
        label,
        [dashboard, label],
        '在「$dashboard」的「$label」卡片快速进入已收藏模块；在「${RouterMenu.more.listTitle(FoxyTexts.chinese)}」中悬浮卡片点击图标或右键菜单可「钉到侧边栏」或「收藏到首页」。',
        keywords: const ['收藏', '常用模块', '钉到侧边栏', '置顶', '侧栏固定'],
      ),
      DashboardFeature.activityLog => _FeatureEntry(
        label,
        [dashboard, label],
        '在「$dashboard」的「$label」卡片查看最近的操作记录，点击单条动态可展开字段级变更对比（Diff）、导出 SQL 或撤销变更。',
        keywords: const ['activity_log', '操作日志', '最近修改', '变更对比', 'diff'],
      ),
      DashboardFeature.activityLogRollback => _FeatureEntry(
        label,
        [dashboard, activity, label],
        '在「$dashboard」的「$activity」卡片点击目标操作记录打开详情，再点击「$label」并确认，即可将该次修改回滚写回数据库。',
        keywords: const ['回滚', '撤回', '恢复修改', 'rollback'],
      ),
      DashboardFeature.activityLogSqlExport => _FeatureEntry(
        label,
        [dashboard, activity, label],
        '在「$dashboard」的「$activity」卡片点击操作记录打开详情，点击「$label」可生成并复制/保存对应的 MySQL 补丁语句。',
        keywords: const ['导出SQL', 'SQL补丁', '变更SQL', 'patch'],
      ),
      DashboardFeature.versionInfo => _FeatureEntry(
        label,
        [dashboard, label],
        '在「$dashboard」查看核心、数据库和软件版本。',
        keywords: const ['核心版本', '数据库版本', '软件版本'],
      ),
      DashboardFeature.shortcutGuide => _FeatureEntry(
        label,
        [dashboard, label],
        '在「$dashboard」的「$label」卡片查看全部常用键盘快捷键。',
        keywords: const ['快捷键', '键盘快捷键', 'shortcuts'],
      ),
    };
  }

  static String _formatLookup(List<String> filters) {
    if (filters.isEmpty) return '查询目标记录后双击结果。';
    final quoted = filters.map((filter) => '「$filter」').toList();
    if (quoted.length == 1) return '按${quoted.first}查询，双击结果。';
    final head = quoted.sublist(0, quoted.length - 1).join('、');
    return '按$head或${quoted.last}查询，双击结果。';
  }

  static List<_FeatureEntry> _moduleEntries(FeatureEntity module) {
    final menu = module.menu;
    final catalog = menu.catalog;
    final moduleName = module.displayName(FoxyTexts.chinese);
    final moreLabel = RouterMenu.more.listTitle(FoxyTexts.chinese);
    final path = [
      if (!module.isPinned) ...[moreLabel, moduleName],
      menu.listTitle(FoxyTexts.chinese),
    ];
    final open = module.isPinned
        ? '在侧栏打开「$moduleName」。'
        : '在「$moreLabel」搜索并打开「$moduleName」。';
    final lookup = _formatLookup(catalog.filters.map(_zh).toList());
    return [
      _FeatureEntry(
        moduleName,
        path,
        '$open$lookup 打开「${menu.detailTitle(FoxyTexts.chinese)}」。在「基本信息」修改字段后点击「保存」。',
        description: module.displayDescription(FoxyTexts.chinese),
        keywords: [
          menu.name,
          menu.route.routeName,
          menu.detailTitle(FoxyTexts.chinese),
          _stripDatabasePrefix(catalog.primaryTable),
          ...?_moduleKeywords[menu],
        ],
      ),
      if (catalog.localeTable case final localeTable?)
        _FeatureEntry(
          '$moduleName本地化',
          [...path, menu.detailTitle(FoxyTexts.chinese), '本地化'],
          '$open$lookup 打开「${menu.detailTitle(FoxyTexts.chinese)}」，点击文本字段旁的本地化按钮编辑并保存。',
          keywords: [
            _stripDatabasePrefix(localeTable),
            '${_zh(menu.title)}本地化',
            '$moduleName翻译',
          ],
        ),
      ...catalog.tabs.expand(
        (tab) => _tabEntries(menu, path, open, lookup, tab),
      ),
    ];
  }

  static _FeatureEntry _settingEntry(SettingEntry entry) {
    final title = _zh(entry.title);
    final actionLabel = _zh(entry.actionLabel);
    final sectionLabel = _zh(entry.section.label);
    final envLabel = _zh(SettingSection.environment.label);
    final groupLabel = _zh(DirectoryConfigTarget.groupLabel);
    final serverDirTitle = _zh(DirectoryConfigTarget.serverDir.title);
    final steps = switch (entry) {
      SettingEntry.combinedExport =>
        '设置「DBC 输出目录」「MPQ 输出目录」和「MPQ 文件名」，选中要导出的表，再点击「导出」。',
      SettingEntry.dbcImport =>
        '导入会整表替换与本次导入文件对应的已有 `foxy.dbc_*` 表。'
            '先在「${RouterMenu.setting.listTitle(FoxyTexts.chinese)} → $envLabel → '
            '$groupLabel → $serverDirTitle」核对服务端目录。'
            '已配置 DBC 目录时，点击「$actionLabel」会弹出确认弹窗，点击「开始导入」后开始导入。',
      SettingEntry.dbcExport => '在弹窗设置「输出目录」，选中要导出的表，再点击「导出」。',
      SettingEntry.mpqExport => '在弹窗设置「输出目录」和「MPQ 文件名」，选中要打包的表，再点击「导出」。',
      SettingEntry.databaseConnection =>
        '查看当前数据库连接摘要；点击「$actionLabel」可关闭当前连接并返回连接页面以切换其他数据库。',
      SettingEntry.iconExtract =>
        '点击「$actionLabel」，在确认弹窗中点击「开始提取」，'
            '从已配置的客户端 MPQ 归档提取游戏图标。',
      SettingEntry.localeTables => '打开「$title」开关，优先显示本地化表中的文本。检测到本地化表时可以使用。',
      SettingEntry.autoUpdateCheck =>
        '打开「$title」开关后，应用启动时会在后台静默检查新版本（每 24 小时最多一次）；关闭后仍可在「关于 Foxy」手动检查更新。',
      SettingEntry.feedback =>
        '在「$title」点击「$actionLabel」，选择反馈类型并填写标题与描述；系统会自动采集环境诊断信息与脱敏后的错误日志，支持前往 GitHub 提交或一键复制内容。',
      SettingEntry.dbcReminder =>
        '打开「$title」开关后，启动时如检测到尚未导入的 DBC 表会弹出提醒；关闭后不再提醒。',
      SettingEntry.themeMode => '在「$title」选择「跟随系统」「浅色」或「深色」切换界面外观。',
      SettingEntry.themePreset =>
        '在「$title」选择内置艾泽拉斯配色主题（如狐橙暖石、暴风城、奥格瑞玛、翡翠梦境或达拉然），点击后立即生效。',
      SettingEntry.fontFamily => '在「$title」搜索并选择本机已安装字体，或恢复系统默认字体。',
      SettingEntry.interfaceLanguage =>
        '在「$title」选择「跟随系统」「简体中文」或「English」切换界面语言。',
      SettingEntry.aiModel =>
        '在「$title」点击「$actionLabel」，填写服务商的 Base URL、模型名称和 API Key。',
      SettingEntry.appUpdates => '点击「$actionLabel」查看 Foxy 是否有新版本。',
      SettingEntry.updateChannel =>
        '选择稳定版或 Nightly 并确认后，仅在本地保存渠道。下次检查更新时使用所选渠道，下载并重启后才会切换程序和 Foxy 数据库。',
      SettingEntry.changelog =>
        '在「$title」点击「$actionLabel」，前往 GitHub Releases 查看各版本的发布说明与变更记录。',
      SettingEntry.projectPage =>
        '在「$title」点击「$actionLabel」，前往 GitHub 查看项目文档、源码和问题反馈。',
    };
    final keywords = switch (entry) {
      SettingEntry.combinedExport => const ['同时导出', '联合导出'],
      SettingEntry.dbcImport => const ['导入DBC', 'import dbc'],
      SettingEntry.dbcExport => const ['导出DBC', 'export dbc'],
      SettingEntry.mpqExport => const ['导出MPQ', 'export mpq', '客户端补丁'],
      SettingEntry.databaseConnection => const [
        '断开连接',
        '切换数据库',
        '切换连接',
        '重新连接',
        'MySQL',
      ],
      SettingEntry.iconExtract => const ['游戏图标', '图标提取'],
      SettingEntry.localeTables => const ['本地化表', '翻译', '中文显示'],
      SettingEntry.autoUpdateCheck => const ['自动更新', '启动检查更新', '更新检查'],
      SettingEntry.dbcReminder => const ['DBC 导入提醒', 'DBC 缺失', 'DBC 提醒'],
      SettingEntry.themeMode => const [
        '外观主题',
        '深色模式',
        '浅色模式',
        '跟随系统',
        '主题',
        '暗色模式',
      ],
      SettingEntry.themePreset => const [
        '配色',
        '配色方案',
        '主题色',
        '换肤',
        '切换主题',
        '狐橙暖石',
        '暴风城',
        '奥格瑞玛',
        '翡翠梦境',
        '达拉然',
      ],
      SettingEntry.fontFamily => const ['字体', '切换字体', '系统字体', '默认字体', 'font'],
      SettingEntry.interfaceLanguage => const [
        '语言',
        '界面语言',
        '切换语言',
        '中文',
        '英文',
        'English',
        'language',
      ],
      SettingEntry.aiModel => const ['配置模型', '模型服务商', 'API Key'],
      SettingEntry.appUpdates => const ['应用更新'],
      SettingEntry.updateChannel => const ['稳定版', '每日测试版', 'Stable', 'Nightly'],
      SettingEntry.changelog => const [
        '更新记录',
        '版本记录',
        '发布说明',
        'Release',
        'Releases',
        'changelog',
      ],
      SettingEntry.feedback => const [
        '反馈',
        '提交 Bug',
        '缺陷报告',
        '功能建议',
        '错误日志',
        '报错反馈',
      ],
      SettingEntry.projectPage => const ['GitHub', '源码', '项目主页'],
    };
    return _FeatureEntry(
      title,
      [
        RouterMenu.setting.listTitle(FoxyTexts.chinese),
        sectionLabel,
        if (entry.title != entry.actionLabel &&
            (entry.section != SettingSection.data ||
                entry == SettingEntry.iconExtract))
          title,
        actionLabel,
      ],
      steps,
      keywords: keywords,
    );
  }

  static _FeatureEntry _shortcutEntry(FoxyShortcut shortcut) {
    final label = _zh(shortcut.label);
    final guide = _zh(DashboardFeature.shortcutGuide.label);
    final mac = shortcut.displayLabel(isMac: true);
    final other = shortcut.displayLabel(isMac: false);
    final combo = 'macOS 按 $mac，Windows/Linux 按 $other';
    final (steps, keywords) = switch (shortcut) {
      FoxyShortcut.quickJump => (
        '$combo，打开快速跳转对话框，按模块名称或英文标识搜索并直达页面。',
        const ['快速跳转', '命令面板', 'Ctrl+K', 'Cmd+K', '搜索模块'],
      ),
      FoxyShortcut.toggleSidebar => (
        '$combo，展开或收起左侧导航栏。',
        const ['侧边栏', '折叠侧栏', 'Ctrl+B', 'Cmd+B'],
      ),
      FoxyShortcut.filterList => (
        '$combo，在列表页打开筛选条件。',
        const ['筛选', '查询条件', 'Ctrl+F', 'Cmd+F'],
      ),
      FoxyShortcut.saveForm => (
        '$combo，保存当前详情页表单。',
        const ['保存表单', 'Ctrl+S', 'Cmd+S'],
      ),
      FoxyShortcut.whereUsed => (
        '在已保存记录的详情页中，点击顶栏右上角「$label」图标按钮（存在入边引用时显示），或$combo，打开引用查询抽屉查看引用当前记录的其他数据表与记录位置。',
        const ['引用查询', '反向引用', 'Where Used', 'Ctrl+U', 'Cmd+U'],
      ),
      FoxyShortcut.askAgent => (
        '在已保存记录的详情页中，点击顶栏右上角「$label」图标按钮，或$combo，携带当前记录上下文新建「${RouterMenu.agent.listTitle(FoxyTexts.chinese)}」空白会话发起提问。',
        const ['问博学者', '询问博学者', '记录上下文', 'Ctrl+L', 'Cmd+L'],
      ),
      FoxyShortcut.combinedExport => (
        '$combo，在任意页面打开「一键导出 DBC 与 MPQ」对话框。',
        const ['一键导出快捷键', 'Ctrl+Shift+E', 'Cmd+Shift+E'],
      ),
      FoxyShortcut.openSettings => (
        '$combo，打开「${RouterMenu.setting.listTitle(FoxyTexts.chinese)}」页面。',
        const ['设置快捷键', 'Ctrl+,', 'Cmd+,'],
      ),
      FoxyShortcut.newAgentSession => (
        '在「${RouterMenu.agent.listTitle(FoxyTexts.chinese)}」页面中，$combo，新建一个空白对话会话。',
        const ['新建会话', '新对话', 'Ctrl+N', 'Cmd+N'],
      ),
      FoxyShortcut.exitApp => (
        '$combo，退出 Foxy 应用。',
        const ['退出', '关闭应用', 'Ctrl+Q', 'Cmd+Q'],
      ),
    };
    return _FeatureEntry(
      label,
      [RouterMenu.dashboard.listTitle(FoxyTexts.chinese), guide, label],
      steps,
      keywords: [mac, other, ...keywords],
    );
  }

  static _FeatureEntry _sidebarEntry(RouterMenu menu) => _FeatureEntry(
    menu.listTitle(FoxyTexts.chinese),
    [menu.listTitle(FoxyTexts.chinese)],
    menu == RouterMenu.more
        ? '在侧栏打开「${menu.listTitle(FoxyTexts.chinese)}」，使用「搜索模块名称或说明」或按「全部 / 世界库 / DBC」筛选查找功能卡片；悬浮卡片可钉到侧边栏或收藏到首页。'
        : '在侧栏打开「${menu.listTitle(FoxyTexts.chinese)}」。',
    keywords: [menu.name, menu.route.routeName],
  );

  static String _stripDatabasePrefix(String value) =>
      value.replaceFirst(_databasePrefix, '');

  static List<_FeatureEntry> _tabEntries(
    RouterMenu menu,
    List<String> path,
    String open,
    String lookup,
    FoxyFeatureTab tab,
  ) {
    final label = _zh(tab.label);
    final menuTitle = _zh(menu.title);
    final override = _tabOverrides[(menu, label)];
    final name =
        override?.name ??
        (label.startsWith(menuTitle) ? label : '$menuTitle$label');
    final baseSteps = switch (tab.kind) {
      FoxyFeatureTabKind.table =>
        '$open$lookup 打开「$label」后，点击「新增」添加记录，或双击现有行编辑并点击「更新」。',
      FoxyFeatureTabKind.form =>
        '$open$lookup 打开「${menu.detailTitle(FoxyTexts.chinese)}」后切换至「$label」编辑并保存。',
    };
    final precondition = override?.precondition;
    final steps = precondition == null ? baseSteps : '$baseSteps$precondition';
    final tabPath = [...path, menu.detailTitle(FoxyTexts.chinese), label];
    final tables = tabTables(menu, tab);
    return [
      _FeatureEntry(
        name,
        tabPath,
        steps,
        keywords: [
          ...tables.map(_stripDatabasePrefix),
          label,
          ...?override?.keywords,
        ],
      ),
      if (tab.localeTable case final localeTable?)
        _FeatureEntry(
          '$name本地化',
          [...tabPath, '本地化'],
          '$open$lookup 打开「${menu.detailTitle(FoxyTexts.chinese)}」后切换至「$label」，'
              '点击文本字段旁的本地化按钮编辑并保存。',
          keywords: [_stripDatabasePrefix(localeTable), '$name本地化'],
        ),
    ];
  }

  static String _zh(FoxyMessage message) => FoxyTexts.chinese.resolve(message);
}

final class _FeatureEntry {
  final String name;
  final List<String> path;
  final String steps;
  final String description;
  final List<String> terms;
  late final String searchText = [
    ...terms,
    ...path,
    description,
  ].join(' ').toLowerCase();

  _FeatureEntry(
    this.name,
    this.path,
    this.steps, {
    List<String> keywords = const [],
    this.description = '',
  }) : terms = [
         name,
         path.last,
         ...keywords,
       ].map((term) => term.toLowerCase()).toList();

  Map<String, Object?> toJson() => {'name': name, 'path': path, 'steps': steps};
}

final class _TabOverride {
  final String? name;
  final List<String> tables;
  final List<String> keywords;
  final String? precondition;

  const _TabOverride({
    this.name,
    this.tables = const [],
    this.keywords = const [],
    this.precondition,
  });
}
