import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/item_random_properties/item_random_properties_view.dart';
import 'package:foxy/view_model/item_random_properties_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
          title: '随机属性详情',
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('随机属性')],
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
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
