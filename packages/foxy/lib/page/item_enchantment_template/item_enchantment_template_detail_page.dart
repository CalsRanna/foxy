import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/item_enchantment_template/item_enchantment_template_view.dart';
import 'package:foxy/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ItemEnchantmentTemplateDetailPage extends StatefulWidget {
  final ItemEnchantmentTemplateKey? itemEnchantmentTemplateKey;
  final ItemEnchantmentKind kind;

  const ItemEnchantmentTemplateDetailPage({
    super.key,
    this.itemEnchantmentTemplateKey,
    this.kind = ItemEnchantmentKind.randomProperty,
  });

  @override
  State<ItemEnchantmentTemplateDetailPage> createState() =>
      _ItemEnchantmentTemplateDetailPageState();
}

class _ItemEnchantmentTemplateDetailPageState
    extends State<ItemEnchantmentTemplateDetailPage> {
  final viewModel = GetIt.instance
      .get<ItemEnchantmentTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '随机附魔详情',
          recordKey: key == null ? null : '#${key.entry}:${key.ench}',
          isNew: key == null,
          child: FoxyTab(
            tabs: const [Text('随机附魔')],
            contents: [ItemEnchantmentTemplateView(viewModel: viewModel)],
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
      await viewModel.initWithKind(
        key: widget.itemEnchantmentTemplateKey,
        initialKind: widget.kind,
      );
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
