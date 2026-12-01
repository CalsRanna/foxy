import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/game_tele/game_tele_view.dart';
import 'package:foxy/view_model/game_tele_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GameTeleDetailPage extends StatefulWidget {
  final int? gameTeleKey;

  const GameTeleDetailPage({super.key, this.gameTeleKey});

  @override
  State<GameTeleDetailPage> createState() => _GameTeleDetailPageState();
}

class _GameTeleDetailPageState extends State<GameTeleDetailPage> {
  final viewModel = GetIt.instance.get<GameTeleDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: '传送点详情',
          recordKey: key == null ? null : '#$key',
          recordName: entity?.name,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [GameTeleView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.gameTeleKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
