import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/reference_loot_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/reference_loot_template/reference_loot_template_view.dart';
import 'package:foxy/view_model/reference_loot_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ReferenceLootTemplateDetailPage extends StatefulWidget {
  final ReferenceLootTemplateKey? referenceLootTemplateKey;

  const ReferenceLootTemplateDetailPage({
    super.key,
    this.referenceLootTemplateKey,
  });

  @override
  State<ReferenceLootTemplateDetailPage> createState() =>
      _ReferenceLootTemplateDetailPageState();
}

class _ReferenceLootTemplateDetailPageState
    extends State<ReferenceLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<ReferenceLootTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '关联掉落详情',
          recordKey: key == null ? null : '#${key.entry}:${key.item}',
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('关联掉落')],
            contents: [ReferenceLootTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.referenceLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
