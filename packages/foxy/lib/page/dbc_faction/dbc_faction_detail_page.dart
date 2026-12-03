import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/dbc_faction/dbc_faction_template_sub_view.dart';
import 'package:foxy/page/dbc_faction/dbc_faction_view.dart';
import 'package:foxy/view_model/dbc_faction_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class DbcFactionDetailPage extends StatefulWidget {
  final int? dbcFactionKey;

  const DbcFactionDetailPage({super.key, this.dbcFactionKey});

  @override
  State<DbcFactionDetailPage> createState() => _DbcFactionDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _DbcFactionDetailPageState extends State<DbcFactionDetailPage> {
  final viewModel = GetIt.instance.get<DbcFactionDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    const tabs = [Text('基本信息'), Text('阵营模板')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.nameLangZhCN.isNotEmpty
                  ? entity.nameLangZhCN
                  : entity.nameLangEnUS);
        return FoxyDetailPageLayout(
          title: '阵营详情',
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              DbcFactionView(viewModel: viewModel),
              DbcFactionTemplateSubView(factionId: key ?? 0),
            ],
            disabledIndexes: DbcFactionDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.dbcFactionKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
