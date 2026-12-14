import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy_ui/foxy_ui.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Text(
      'Foxy 是一款面向 AzerothCore（WoW 3.3.5）的可视化数据编辑工具，'
      '覆盖生物、物品、任务、法术、掉落、SmartAI 与 DBC 等百余张核心表。\n\n'
      '除了数据与本地化编辑，Foxy 还内置 DBC 同步、MPQ 补丁导出、'
      '变更回滚与 SQL 导出，以及 AI 助手「博学者」，让游戏内容制作更高效直观。\n\n'
      '希望新的 Foxy 能继续实现最初的愿景——做最好的魔兽世界编辑器。',
      style: TextStyle(
        fontSize: FoxyTheme.fontSizeBody,
        height: FoxyTheme.lineHeightBody,
      ),
    );
    return DashboardCard(
      title: const Text('介绍'),
      child: Padding(
        padding: const EdgeInsets.all(FoxyTheme.spacingLg),
        child: text,
      ),
    );
  }
}
