import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/quest_info/quest_info_view.dart';
import 'package:foxy/view_model/quest_info_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class QuestInfoDetailPage extends StatefulWidget {
  final int? questInfoKey;

  const QuestInfoDetailPage({super.key, this.questInfoKey});

  @override
  State<QuestInfoDetailPage> createState() => _QuestInfoDetailPageState();
}

class _QuestInfoDetailPageState extends State<QuestInfoDetailPage> {
  final viewModel = GetIt.instance.get<QuestInfoDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.infoNameLangZhCN.isNotEmpty
                  ? entity.infoNameLangZhCN
                  : entity.infoNameLangEnUS);
        return FoxyDetailPageLayout(
          title: '任务信息详情',
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [QuestInfoView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.questInfoKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
