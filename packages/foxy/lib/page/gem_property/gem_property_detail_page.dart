import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/gem_property/gem_property_view.dart';
import 'package:foxy/view_model/gem_property_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GemPropertyDetailPage extends StatefulWidget {
  final int? gemPropertyKey;

  const GemPropertyDetailPage({super.key, this.gemPropertyKey});

  @override
  State<GemPropertyDetailPage> createState() => _GemPropertyDetailPageState();
}

class _GemPropertyDetailPageState extends State<GemPropertyDetailPage> {
  final viewModel = GetIt.instance.get<GemPropertyDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '宝石属性详情',
          recordKey: key == null ? null : '#$key',
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [GemPropertyView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.gemPropertyKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
