import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612220003 implements Migration {
  @override
  String get name => 'migration_202612220003';

  @override
  Future<void> migrate(Laconic laconic) async {
    // Match each old default independently to preserve customized text.
    for (final (menu, previous, updated) in const [
      ('questSort', '任务排序', '任务分类'),
      ('questInfo', '任务信息', '任务类型'),
      ('scalingStatDistribution', '属性缩放分布', '装备属性分配'),
      ('scalingStatValue', '缩放属性值', '装备成长数值'),
      ('skillLine', '专业技能', '技能线'),
      ('smartScript', '内建脚本', 'SmartAI 脚本'),
      ('gossipMenu', '对话', '对话菜单'),
      ('itemExtendedCost', '扩展价格', '扩展购买条件'),
      ('referenceLootTemplate', '关联掉落', '引用掉落模板'),
      ('spellItemEnchantment', '法术附魔', '物品附魔'),
    ]) {
      await laconic
          .table('foxy.features')
          .where('router_menu', menu)
          .where('name', previous)
          .update({'name': updated});
    }

    for (final (menu, previous, updated) in const [
      (
        'questSort',
        '管理任务日志界面中的分类排序规则，定义各品质分类的显示名称。',
        '维护任务日志中职业、专业、节日等分类的多语言名称。',
      ),
      (
        'questInfo',
        '定义任务详情信息的描述文本，包括任务标题、目标摘要和完成日志提示等。',
        '维护小队、地下城、团队等任务类型的多语言名称。标题、目标和完成日志在“任务”里编辑。',
      ),
      (
        'scalingStatDistribution',
        '定义生物属性随等级动态缩放的分布规则，配置不同等级下各属性的增长比例。',
        '配置随等级成长的装备使用哪些属性、各属性的分配系数和等级上限。',
      ),
      (
        'scalingStatValue',
        '定义等级缩放系统的数值表，配置各等级下的装备预算、护甲值和武器DPS等参数。',
        '维护各等级的装备属性预算、护甲和武器 DPS。',
      ),
      (
        'skillLine',
        '管理专业技能的定义，配置技能名称、描述与图标的多语言文本，并维护专业技能关联的职业法术能力列表。',
        '维护技能线的名称、描述、图标、关联法术及种族和职业限制。',
      ),
      (
        'creature',
        '按 GUID、模板、地图或区域查找生物刷新点，编辑坐标、刷新时间与附加属性。',
        '按 GUID 或模板名称查找生物刷新点，编辑坐标、刷新间隔、路径点与编队。',
      ),
      (
        'gameObject',
        '按游戏对象模板 ID 查找刷新点，编辑坐标、旋转、刷新时间与附加属性。',
        '按 GUID 或模板名称查找游戏对象刷新点，编辑位置、旋转、刷新间隔与附加属性。',
      ),
      (
        'smartScript',
        '基于条件与动作的脚本系统，驱动生物和物体的智能行为逻辑。',
        '为生物、游戏对象、区域触发器和定时动作列表配置事件、动作与目标。',
      ),
      (
        'gossipMenu',
        'NPC 菜单系统的编辑，配置对话面板文本与选项交互逻辑。',
        '为对话菜单指定 NPC 文本并维护菜单选项。要改台词正文请到“NPC 文本”。',
      ),
      (
        'itemExtendedCost',
        '定义物品的扩展购买成本，支持荣誉点数、竞技场点数、竞技场等级等非金币货币价格。',
        '配置购买所需的荣誉点、竞技场点数、兑换物品和评级要求。',
      ),
      (
        'referenceLootTemplate',
        '定义参考掉落模板，用于配置生物或物体的掉落列表，包括掉落物品、几率、数量范围和任务要求。',
        '维护可被其他掉落表通过 Reference 重复引用的物品组、数量和概率。',
      ),
      (
        'spellItemEnchantment',
        '管理物品附魔效果的定义，控制附魔的外观特效、属性加成和触发效果。',
        '配置施加到物品上的属性、抗性、法术效果和触发规则。',
      ),
      (
        'gameEvent',
        '管理 game_event 及其生物、物体、任务、节日商人、刷新池、季节任务与前置事件等核心子表。',
        '管理世界事件及其生物、物体、任务、事件商品、刷新池、季节任务与前置事件。',
      ),
      (
        'npcVendor',
        '按生物、物品或扩展价格全局检索与维护 npc_vendor 售卖列表，并可直达所属生物。',
        '按生物、物品或购买条件 ID 检索并维护 NPC 商人的商品列表，可直达所属生物。',
      ),
    ]) {
      await laconic
          .table('foxy.features')
          .where('router_menu', menu)
          .where('description', previous)
          .update({'description': updated});
    }
  }
}
