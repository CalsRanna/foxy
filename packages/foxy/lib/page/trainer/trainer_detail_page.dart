import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/trainer/trainer_spell_view.dart';
import 'package:foxy/page/trainer/trainer_view.dart';
import 'package:foxy/view_model/trainer_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class TrainerDetailPage extends StatefulWidget {
  final int? trainerKey;

  const TrainerDetailPage({super.key, this.trainerKey});

  @override
  State<TrainerDetailPage> createState() => _TrainerDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _TrainerDetailPageState extends State<TrainerDetailPage> {
  final viewModel = GetIt.instance.get<TrainerDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    const tabs = [Text('训练师'), Text('教授技能')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final trainerId = key ?? 0;
        return FoxyDetailPageLayout(
          title: '训练师详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.greeting,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              TrainerView(key: ValueKey('main-$key'), viewModel: viewModel),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: TrainerSpellView(
                  key: ValueKey('spell-$trainerId'),
                  trainerId: trainerId,
                ),
              ),
            ],
            disabledIndexes: TrainerDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.trainerKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
