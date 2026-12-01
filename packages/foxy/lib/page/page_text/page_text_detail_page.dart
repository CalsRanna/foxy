import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/page_text/page_text_view.dart';
import 'package:foxy/view_model/page_text_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage(name: 'PageTextDetailRoute')
class PageTextDetailPage extends StatefulWidget {
  final int? pageTextKey;

  const PageTextDetailPage({super.key, this.pageTextKey});

  @override
  State<PageTextDetailPage> createState() => _PageTextDetailPageState();
}

class _PageTextDetailPageState extends State<PageTextDetailPage> {
  final viewModel = GetIt.instance.get<PageTextDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '页面文本详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.text,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [PageTextView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.pageTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
