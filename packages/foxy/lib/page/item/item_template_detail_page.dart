import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/entity/item_enchantment_template_link_key.dart';
import 'package:foxy/entity/item_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/item/disenchant_loot_template_view.dart';
import 'package:foxy/page/item/item_enchantment_template_view.dart';
import 'package:foxy/page/item/item_loot_template_view.dart';
import 'package:foxy/page/item/item_template_view.dart';
import 'package:foxy/page/item/milling_loot_template_view.dart';
import 'package:foxy/page/item/prospecting_loot_template_view.dart';
import 'package:foxy/view_model/item_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ItemTemplateDetailPage extends StatefulWidget {
  final int? itemTemplateKey;

  const ItemTemplateDetailPage({super.key, this.itemTemplateKey});

  @override
  State<ItemTemplateDetailPage> createState() => _ItemTemplateDetailPageState();

  static Set<int> disabledTabIndexes(
    int? entry,
    int tabCount, {
    ItemTemplateEntity? template,
  }) {
    if (entry == null || entry <= 0) {
      return {for (var index = 1; index < tabCount; index++) index};
    }
    final hasEnchantment =
        template != null &&
        (template.randomProperty != 0 || template.randomSuffix != 0);
    return {if (!hasEnchantment) 1, if ((template?.disenchantId ?? 0) <= 0) 3};
  }
}

class _ItemTemplateDetailPageState extends State<ItemTemplateDetailPage> {
  final viewModel = GetIt.instance.get<ItemTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final template = viewModel.entity.value;
        final entry = key ?? 0;
        final enchantmentParentKey = template == null
            ? null
            : template.randomProperty != 0
            ? ItemEnchantmentTemplateLinkKey(
                entry: template.randomProperty,
                kind: ItemEnchantmentKind.randomProperty,
              )
            : template.randomSuffix != 0
            ? ItemEnchantmentTemplateLinkKey(
                entry: template.randomSuffix,
                kind: ItemEnchantmentKind.randomSuffix,
              )
            : null;
        return FoxyDetailPageLayout(
          title: '物品详情',
          recordKey: key == null ? null : '#$key',
          recordName: template?.name,
          isNew: key == null,
          child: FoxyTab(
            tabs: const [
              Text('物品模板'),
              Text('随机附魔组'),
              Text('物品掉落'),
              Text('分解掉落'),
              Text('选矿掉落'),
              Text('研磨掉落'),
            ],
            contents: [
              ItemTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              _scrollable(
                ItemEnchantmentTemplateView(
                  key: ValueKey('enchantment-$enchantmentParentKey'),
                  linkKey: enchantmentParentKey,
                ),
              ),
              _scrollable(
                ItemLootTemplateView(
                  key: ValueKey('loot-$entry'),
                  linkKey: entry,
                ),
              ),
              _scrollable(
                DisenchantLootTemplateView(
                  key: ValueKey('disenchant-${template?.disenchantId ?? 0}'),
                  linkKey: template?.disenchantId ?? 0,
                ),
              ),
              _scrollable(
                ProspectingLootTemplateView(
                  key: ValueKey('prospecting-$entry'),
                  linkKey: entry,
                ),
              ),
              _scrollable(
                MillingLootTemplateView(
                  key: ValueKey('milling-$entry'),
                  linkKey: entry,
                ),
              ),
            ],
            disabledIndexes: ItemTemplateDetailPage.disabledTabIndexes(
              key,
              6,
              template: template,
            ),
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
      await viewModel.initSignals(key: widget.itemTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Widget _scrollable(Widget child) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: child,
    );
  }
}
