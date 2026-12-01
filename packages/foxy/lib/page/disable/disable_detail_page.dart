import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/disable_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/disable/disable_view.dart';
import 'package:foxy/view_model/disable_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class DisableDetailPage extends StatefulWidget {
  final DisableKey? disableKey;

  const DisableDetailPage({super.key, this.disableKey});

  @override
  State<DisableDetailPage> createState() => _DisableDetailPageState();
}

class _DisableDetailPageState extends State<DisableDetailPage> {
  final viewModel = GetIt.instance.get<DisableDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: '全局禁用详情',
          recordKey: key == null ? null : '#${key.sourceType}:${key.entry}',
          recordName: entity?.comment,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [DisableView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.disableKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
