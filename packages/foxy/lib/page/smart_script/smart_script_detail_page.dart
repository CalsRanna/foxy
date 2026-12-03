import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/smart_script_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/smart_script/smart_script_view.dart';
import 'package:foxy/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class SmartScriptDetailPage extends StatefulWidget {
  final SmartScriptKey? scriptKey;
  final int? initialEntryOrGuid;
  final int? initialSourceType;

  const SmartScriptDetailPage({
    super.key,
    this.scriptKey,
    this.initialEntryOrGuid,
    this.initialSourceType,
  });

  @override
  State<SmartScriptDetailPage> createState() => _SmartScriptDetailPageState();
}

class _SmartScriptDetailPageState extends State<SmartScriptDetailPage> {
  final viewModel = GetIt.instance.get<SmartScriptDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '内建脚本详情',
          recordKey: key == null ? null : '#${key.entryOrGuid}:${key.id}',
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [SmartScriptView(viewModel: viewModel)],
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
      await viewModel.initSignals(
        key: widget.scriptKey,
        initialEntryOrGuid: widget.initialEntryOrGuid ?? 0,
        initialSourceType: widget.initialSourceType ?? 0,
      );
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
