import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/page/loot_template/shared_loot_template_detail_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class SkinningLootTemplateDetailPage extends StatefulWidget {
  final SkinningLootTemplateKey? skinningLootTemplateKey;

  const SkinningLootTemplateDetailPage({
    super.key,
    this.skinningLootTemplateKey,
  });

  @override
  State<SkinningLootTemplateDetailPage> createState() =>
      _SkinningLootTemplateDetailPageState();
}

class _SkinningLootTemplateDetailPageState
    extends State<SkinningLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<SharedLootDetailViewModel>(
    param1: SharedLootKind.skinning,
  );

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.skinningLootTemplate.detailLabel,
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
      await viewModel.initSignals(key: widget.skinningLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
