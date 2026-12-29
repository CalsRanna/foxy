import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/entity_smart_script_view.dart';
import 'package:foxy/feature/game_data/world/page/game_object/game_object_addon_view.dart';
import 'package:foxy/feature/game_data/world/page/game_object/game_object_view.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GameObjectDetailPage extends StatefulWidget {
  final int? gameObjectKey;

  const GameObjectDetailPage({super.key, this.gameObjectKey});

  @override
  State<GameObjectDetailPage> createState() => _GameObjectDetailPageState();
}

class _GameObjectDetailPageState extends State<GameObjectDetailPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameObjectDetailViewModel>();
  final addon = GetIt.instance.get<GameObjectAddonLinkedDetailViewModel>();
  late final VoidCallback _unsubscribeKey;

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => addon.refreshError;

  @override
  FoxyMessage? get dialogFailure => addon.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.addon),
      Text(context.t.tabs.smartaiScripts),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final templateId = viewModel.entity.value?.id;
        return FoxyDetailPageLayout(
          title: RouterMenu.gameObject.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: key == null || templateId == null
              ? null
              : context.t.modules.gameObject.template('$templateId'),
          child: FoxyTab(
            tabs: tabs,
            contents: [
              GameObjectView(key: ValueKey('main-$key'), viewModel: viewModel),
              GameObjectAddonView(
                key: ValueKey('addon-$key'),
                viewModel: addon,
              ),
              EntitySmartScriptView(entryOrGuid: -(key ?? 0), sourceType: 1),
            ],
            disabledIndexes: key == null || key <= 0 ? {1, 2} : {},
            disabledTooltip: context.t.common.saveFirst,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _unsubscribeKey();
    addon.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _unsubscribeKey = viewModel.persistedKey.subscribe((key) {
      if (key != null && key > 0) addon.setLinkKey(key);
    });
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.gameObjectKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
