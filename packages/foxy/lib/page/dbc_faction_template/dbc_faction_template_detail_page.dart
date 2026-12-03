import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/dbc_faction_template/dbc_faction_template_view.dart';
import 'package:foxy/view_model/dbc_faction_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class DbcFactionTemplateDetailPage extends StatefulWidget {
  final int? dbcFactionTemplateKey;
  final int? initialFaction;

  const DbcFactionTemplateDetailPage({
    super.key,
    this.dbcFactionTemplateKey,
    this.initialFaction,
  });

  @override
  State<DbcFactionTemplateDetailPage> createState() =>
      _DbcFactionTemplateDetailPageState();
}

class _DbcFactionTemplateDetailPageState
    extends State<DbcFactionTemplateDetailPage> {
  final viewModel = GetIt.instance.get<DbcFactionTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null || entity.faction == 0
            ? null
            : '阵营 #${entity.faction}';
        return FoxyDetailPageLayout(
          title: '阵营模板详情',
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [DbcFactionTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.dbcFactionTemplateKey);
      if (widget.dbcFactionTemplateKey == null &&
          widget.initialFaction != null &&
          widget.initialFaction! > 0) {
        viewModel.factionController.init(widget.initialFaction!);
      }
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
