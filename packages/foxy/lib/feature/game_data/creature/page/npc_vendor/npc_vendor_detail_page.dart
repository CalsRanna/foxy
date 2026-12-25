import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/page/npc_vendor/npc_vendor_detail_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class NpcVendorDetailPage extends StatefulWidget {
  final NpcVendorKey? npcVendorKey;

  const NpcVendorDetailPage({super.key, this.npcVendorKey});

  @override
  State<NpcVendorDetailPage> createState() => _NpcVendorDetailPageState();
}

class _NpcVendorDetailPageState extends State<NpcVendorDetailPage> {
  final viewModel = GetIt.instance.get<NpcVendorDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.npcVendor.detailLabel,
          recordKey: key == null
              ? null
              : '#${key.entry}:${key.item}:${key.extendedCost}',
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [NpcVendorDetailView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.npcVendorKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
