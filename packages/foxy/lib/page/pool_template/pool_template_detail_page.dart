import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/pool_template/pool_creature_view.dart';
import 'package:foxy/page/pool_template/pool_game_object_view.dart';
import 'package:foxy/page/pool_template/pool_pool_view.dart';
import 'package:foxy/page/pool_template/pool_quest_view.dart';
import 'package:foxy/page/pool_template/pool_template_view.dart';
import 'package:foxy/view_model/pool_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class PoolTemplateDetailPage extends StatefulWidget {
  final int? poolTemplateKey;

  const PoolTemplateDetailPage({super.key, this.poolTemplateKey});

  @override
  State<PoolTemplateDetailPage> createState() => _PoolTemplateDetailPageState();

  static Set<int> disabledTabIndexes(int? entry, int tabCount) {
    if (entry != null && entry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _PoolTemplateDetailPageState extends State<PoolTemplateDetailPage> {
  final viewModel = GetIt.instance.get<PoolTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    const tabs = [
      Text('基础信息'),
      Text('生物成员'),
      Text('物体成员'),
      Text('子池成员'),
      Text('任务成员'),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final poolEntry = key ?? 0;
        return FoxyDetailPageLayout(
          title: '刷新池详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.description,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              PoolTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: PoolCreatureView(
                  key: ValueKey('creature-$poolEntry'),
                  poolEntry: poolEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: PoolGameObjectView(
                  key: ValueKey('gameobject-$poolEntry'),
                  poolEntry: poolEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: PoolPoolView(
                  key: ValueKey('pool-$poolEntry'),
                  motherPool: poolEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: PoolQuestView(
                  key: ValueKey('quest-$poolEntry'),
                  poolEntry: poolEntry,
                ),
              ),
            ],
            disabledIndexes: PoolTemplateDetailPage.disabledTabIndexes(
              key,
              tabs.length,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.poolTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
