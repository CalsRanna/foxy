import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/emote_text/emote_text_view.dart';
import 'package:foxy/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class EmoteTextDetailPage extends StatefulWidget {
  final int? emoteTextKey;

  const EmoteTextDetailPage({super.key, this.emoteTextKey});

  @override
  State<EmoteTextDetailPage> createState() => _EmoteTextDetailPageState();
}

class _EmoteTextDetailPageState extends State<EmoteTextDetailPage> {
  final viewModel = GetIt.instance.get<EmoteTextDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '表情文本详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.name,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [EmoteTextView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.emoteTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
