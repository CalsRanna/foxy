import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class WaypointDataDetailPage extends StatefulWidget {
  final WaypointDataPointKey? waypointDataPointKey;

  const WaypointDataDetailPage({super.key, this.waypointDataPointKey});

  @override
  State<WaypointDataDetailPage> createState() => _WaypointDataDetailPageState();
}

class _WaypointDataDetailPageState extends State<WaypointDataDetailPage> {
  final viewModel = GetIt.instance.get<WaypointDataPointDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.waypointData.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.id}:${key.point}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [WaypointDataView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.waypointDataPointKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
