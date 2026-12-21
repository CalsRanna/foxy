import 'package:foxy_agent/foxy_agent.dart';
import 'package:http/http.dart' as http;

/// Wires one provider configuration and the read-only toolset into a
/// [Agent] for a single conversation run.
///
/// The caller owns the returned event stream and must [close] the use case
/// when the run ends or the page is disposed.
class AgentChatUseCase {
  static const _entityLinkInstructions = '''

## 可点击直达链接
- 回复中提到已查到的 Foxy 可编辑实体记录或页面入口时，直接输出标准 Markdown 链接让用户一键直达（禁止用反引号包裹整个 Markdown 链接）：
  - 单主键表：[显示名称 #ID](foxy://物理表名/ID)，例如 [雷霆之怒，逐风者的祝福之剑 #19019](foxy://item_template/19019)、[奥妮克希亚 #10184](foxy://creature_template/10184)、[寒冰箭 #116](foxy://foxy.dbc_spell/116)。
  - 复合主键表：[显示名称](foxy://物理表名?列1=值1&列2=值2)，例如 [SmartAI #10184:0](foxy://smart_scripts?entryorguid=10184&source_type=0&id=0&link=0)。
  - 模块列表页：[模块名](foxy://物理表名)，设置分区：[数据工具](foxy://setting/data)（支持 appearance、environment、data、preferences、about）。
- 只为工具真实返回的记录和 Foxy 支持编辑的表生成 foxy:// 链接；不要编造 ID，也不要为 characters.*、auth.* 等无编辑页的表生成跳转链接。''';

  static const _featureInstructions = '''

## Foxy 界面指引
- 用户问在 Foxy 里哪里查看、怎么编辑或如何使用某项功能时，调用 find_foxy_feature。纯界面问题直接查该工具，无需调用数据库工具。
- 查询具体记录后，如果用户需要在 Foxy 中核对或继续操作，调用 find_foxy_feature，并把已查到的名称或 ID 填入操作步骤，同时可附上对应的 `foxy://` 直达链接。纯统计或分析问题按需提供入口。
- 需要引导用户完成 DBC 导入时，调用 find_foxy_feature 搜索「导入 DBC」。先按工具结果说明确认弹窗和整表替换范围，再给出入口和点击步骤。
- 涉及编辑 `foxy.dbc_*` 表并要让修改在游戏中生效时，提醒用户在保存后导出 DBC / MPQ 补丁，并可调用 find_foxy_feature 搜索「一键导出」「导出 DBC」或「导出 MPQ」给出对应入口和步骤。
- 页面名称、标签页和操作以工具返回为准。找不到时，说明工具未查到已确认的入口；不要根据表名猜测菜单。工具仅提供指引，界面中的操作由用户执行。''';

  static const _coverageInstructions = '''
- 用户问 Foxy 覆盖了哪些表、覆盖率、模块/子标签与表的映射，或某库哪些表没有界面入口时，调用 list_foxy_table_coverage；不要通过查 foxy.features 或 foxy.activity_log 推算覆盖范围。''';

  static const _searchEntitiesInstructions = '''
- 按中英文名称或 ID 定位生物模板、物品、任务、游戏对象模板、法术或其他命名实体时，优先调用 search_game_entities 一步拿到准确表名与主键，再视需要用 query_sql 查完整字段；核心 5 类未命中时可传 types=["all"] 扩展到成就、区域、阵营、套装、技能线、附魔、游戏事件和传送点。''';

  static const _activityChangesInstructions = '''
- 查看 Foxy 近期操作记录或字段修改前后值（before/after）时，优先调用 list_activity_changes，不要手动用 JSON 函数解析 foxy.activity_log.details；需要查看已删除记录的完整快照时，可传 logId 或 includeBeforeRow=true。''';

  final Agent _agent;

  AgentChatUseCase({
    required AgentProviderConfig provider,
    required TableCatalog catalog,
    required ReadOnlyDataSource dataSource,
    AgentTool? featureTool,
    AgentTool? coverageTool,
    AgentTool? searchEntitiesTool,
    AgentTool? activityChangesTool,
    http.Client? httpClient,
  }) : _agent = Agent(
         provider: provider,
         instructions: '''$sqlReadOnlyAssistantInstructions

## 其他可用数据
- characters 库：角色、背包、公会等游戏进度数据。
- auth 库：账号、权限、封禁、服务器列表等数据。
- 用 list_tables 查找这两个库中的表，使用工具返回的库名前缀。
- 中文本地化检索：world 库主表文本常为英文，若存在对应的 `*_locale` 表（如 `creature_template_locale`、`item_template_locale`、`quest_template_locale`），按中文名称或文本检索时应联查或同时匹配 `locale = 'zhCN'`；查询 `foxy.dbc_*` 表时优先使用 `*_lang_zhCN` 列，缺失时回退英文列。$_entityLinkInstructions${searchEntitiesTool == null ? '' : '\n$_searchEntitiesInstructions'}${activityChangesTool == null ? '' : '\n$_activityChangesInstructions'}${featureTool == null ? '' : _featureInstructions}${coverageTool == null ? '' : '\n$_coverageInstructions'}''',
         tools: [
           ...createReadOnlyTools(catalog: catalog, dataSource: dataSource),
           ?searchEntitiesTool,
           ?activityChangesTool,
           ?featureTool,
           ?coverageTool,
         ],
         httpClient: httpClient,
       );

  void close() => _agent.close();

  Stream<AgentEvent> run(AgentSession session, String message) =>
      _agent.run(session, message);
}
