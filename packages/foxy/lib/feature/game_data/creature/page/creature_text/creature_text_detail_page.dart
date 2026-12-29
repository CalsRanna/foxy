import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_text/creature_text_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class CreatureTextDetailPage extends StatefulWidget {
  final CreatureTextKey? creatureTextKey;

  const CreatureTextDetailPage({super.key, this.creatureTextKey});

  @override
  State<CreatureTextDetailPage> createState() => _CreatureTextDetailPageState();
}

class _CreatureTextDetailPageState extends State<CreatureTextDetailPage> {
  final viewModel = GetIt.instance.get<CreatureTextDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.comment.isNotEmpty ? entity.comment : entity.text);
        return FoxyDetailPageLayout(
          title: RouterMenu.creatureText.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null
              ? null
              : '#${key.creatureId}:${key.groupId}:${key.id}',
          recordName: recordName,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [CreatureTextView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.creatureTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
