import 'package:flutter/material.dart';
import 'package:foxy/page/dashboard/component/foxy_card.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final text = Text(
      'Foxy 是一款基于 Flutter 开发的 AzerothCore 数据库可视化管理工具，'
      '覆盖生物、物品、任务、法术、游戏对象、对话、内建脚本等 130+ 张核心表。\n\n'
      '从列表检索、详情编辑到关联子表维护，Foxy 为内容制作提供更简单的方式，'
      '让游戏数据的制作高效而直观。\n\n'
      '希望新的 Foxy 能继续实现最初的愿景——做最好的魔兽世界编辑器。',
      style: TextStyle(
        color: colors.mutedForeground,
        fontSize: 13,
        height: 1.65,
      ),
    );
    return FoxyCard(
      title: const Text('介绍'),
      child: Padding(padding: const EdgeInsets.all(16), child: text),
    );
  }
}
