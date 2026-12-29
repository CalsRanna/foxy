import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/page/item_random_properties/item_random_properties_view.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_properties_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ItemRandomPropertiesDetailPage extends StatefulWidget {
  final int? itemRandomPropertiesKey;

  const ItemRandomPropertiesDetailPage({
    super.key,
    this.itemRandomPropertiesKey,
  });

  @override
  State<ItemRandomPropertiesDetailPage> createState() =>
      _ItemRandomPropertiesDetailPageState();
}

class _ItemRandomPropertiesDetailPageState
    extends State<ItemRandomPropertiesDetailPage> {
  final viewModel = GetIt.instance.get<ItemRandomPropertiesDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.nameLangZhCN.isNotEmpty
                  ? entity.nameLangZhCN
                  : entity.name);
        return FoxyDetailPageLayout(
          title: RouterMenu.itemRandomProperties.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [ItemRandomPropertiesView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.itemRandomPropertiesKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
