import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/emote_text_data/emote_text_data_view.dart';
import 'package:foxy/view_model/emote_text_data_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class EmoteTextDataDetailPage extends StatefulWidget {
  final int? emoteTextDataKey;

  const EmoteTextDataDetailPage({super.key, this.emoteTextDataKey});

  @override
  State<EmoteTextDataDetailPage> createState() =>
      _EmoteTextDataDetailPageState();
}

class _EmoteTextDataDetailPageState extends State<EmoteTextDataDetailPage> {
  final viewModel = GetIt.instance.get<EmoteTextDataDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.textLangZhCN.isNotEmpty
                  ? entity.textLangZhCN
                  : entity.textLangEnUS);
        return FoxyDetailPageLayout(
          title: '表情文本数据详情',
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [EmoteTextDataView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.emoteTextDataKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
