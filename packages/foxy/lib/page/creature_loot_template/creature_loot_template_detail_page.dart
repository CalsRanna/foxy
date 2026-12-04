import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_loot_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/model/shared_loot_kind.dart';
import 'package:foxy/page/loot_template/shared_loot_template_detail_view.dart';
import 'package:foxy/view_model/shared_loot_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class CreatureLootTemplateDetailPage extends StatefulWidget {
  final CreatureLootTemplateKey? creatureLootTemplateKey;

  const CreatureLootTemplateDetailPage({
    super.key,
    this.creatureLootTemplateKey,
  });

  @override
  State<CreatureLootTemplateDetailPage> createState() =>
      _CreatureLootTemplateDetailPageState();
}

class _CreatureLootTemplateDetailPageState
    extends State<CreatureLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<SharedLootDetailViewModel>(
    param1: SharedLootKind.creature,
  );

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: SharedLootKind.creature.detailTitle,
          recordKey: viewModel.recordKey,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [SharedLootTemplateDetailView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.creatureLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
